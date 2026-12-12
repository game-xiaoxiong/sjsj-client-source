"""Local online Q-learning service for the game's normal-input PK adapter."""
from __future__ import annotations

import argparse
import hashlib
import json
import math
import random
import threading
import time
import uuid
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

VERSION = 1


def profile_id(profile):
    # Skill parameters, equipment context supplied by the player, and key mapping
    # belong to a profile. Opponent soul belongs to the observed state instead.
    encoded = json.dumps(profile, sort_keys=True, ensure_ascii=False).encode()
    return hashlib.sha256(encoded).hexdigest()[:20]


def validate(obs):
    for key in ("hp", "enemyHP", "mp", "dx", "dy", "height", "enemyHeight"):
        value = obs.get(key)
        if isinstance(value, bool) or not isinstance(value, (int, float)) or not math.isfinite(value):
            raise ValueError("invalid observation: " + key)
    if not all(0 <= obs[k] <= 1 for k in ("hp", "enemyHP", "mp")):
        raise ValueError("health/resource fractions must be in [0, 1]")
    if not isinstance(obs.get("ready"), list):
        raise ValueError("ready must be a list of key codes")


def state_key(obs):
    distance = abs(obs["dx"])
    return json.dumps([
        obs.get("enemySoul"), 0 if distance < 80 else 1 if distance < 180 else 2 if distance < 350 else 3,
        0 if abs(obs["dy"]) < 25 else 1, obs["dx"] >= 0,
        min(2, int(obs["hp"] * 3)), min(2, int(obs["enemyHP"] * 3)),
        min(2, int(obs["mp"] * 3)), int(obs["height"] > 10), int(obs["enemyHeight"] > 10),
        obs.get("act"), obs.get("enemyAct"), obs.get("skill"), obs.get("enemySkill"),
        obs.get("buffs", []), obs.get("enemyBuffs", []), sorted(set(obs["ready"]))
    ], separators=(",", ":"))


def actions(obs):
    result = ["wait", "approach", "retreat", "align", "jump"]
    for key in sorted(set(obs["ready"])):
        # The model learns not only the key, but short/long hold and recovery.
        for hold, wait in ((60, 120), (60, 260), (180, 180)):
            result.append("key:%d:%d:%d" % (key, hold, wait))
    return result


def instruction(action, obs, profile):
    movement = profile["movement"]
    horizontal = movement["right"] if obs["dx"] >= 0 else movement["left"]
    if action.startswith("key:"):
        _, key, hold, wait = action.split(":")
        return {"action": action, "keys": [int(key)], "holdMs": int(hold), "waitMs": int(wait)}
    keys = []
    if action == "approach":
        keys = [horizontal]
    elif action == "retreat":
        keys = [movement["left"] if obs["dx"] >= 0 else movement["right"]]
    elif action == "align" and abs(obs["dy"]) >= 10:
        keys = [movement["down"] if obs["dy"] > 0 else movement["up"]]
    elif action == "jump":
        keys = [movement["jump"]]
    return {"action": action, "keys": keys, "holdMs": 120 if keys else 0, "waitMs": 130}


class Trainer:
    def __init__(self, directory, seed=None):
        self.directory = Path(directory)
        self.directory.mkdir(parents=True, exist_ok=True)
        self.rng = random.Random(seed)
        self.models = {}
        self.sessions = {}
        self.lock = threading.RLock()

    def model(self, profile):
        name = profile_id(profile)
        if name not in self.models:
            path = self.directory / (name + ".json")
            if path.exists():
                model = json.loads(path.read_text(encoding="utf-8"))
                if model["version"] != VERSION or model["profile"] != profile:
                    raise ValueError("model version/profile mismatch")
            else:
                model = {"version": VERSION, "profile": profile, "q": {},
                         "visits": {}, "episodes": 0, "steps": 0, "history": []}
            self.models[name] = model
        return name, self.models[name]

    def save(self, name):
        path = self.directory / (name + ".json")
        temporary = path.with_suffix(".tmp")
        temporary.write_text(json.dumps(self.models[name], ensure_ascii=False), encoding="utf-8")
        temporary.replace(path)

    def start(self, profile, mode):
        if mode not in ("train", "eval"):
            raise ValueError("mode must be train or eval")
        if not isinstance(profile, dict) or "soul" not in profile or "movement" not in profile:
            raise ValueError("missing profile")
        movement = profile["movement"]
        if not all(isinstance(movement.get(k), int) and 0 < movement[k] < 256
                   for k in ("left", "right", "up", "down", "jump")):
            raise ValueError("invalid movement key mapping")
        name, model = self.model(profile)
        token = uuid.uuid4().hex
        self.sessions[token] = {"model": name, "mode": mode, "previous": None,
                                "reward": 0.0, "steps": 0, "time": time.monotonic()}
        self.save(name)
        return {"session": token, "model": name, "episodes": model["episodes"]}

    def record_samples(self, token, samples):
        if not isinstance(samples, list) or len(samples) > 120:
            raise ValueError("invalid telemetry sample batch")
        for obs in samples:
            validate(obs)
        if not samples:
            return
        session = self.sessions[token]
        with (self.directory / (session["model"] + ".telemetry.jsonl")).open("a", encoding="utf-8") as log:
            log.write(json.dumps({"session": token, "mode": session["mode"], "at": time.time(),
                                  "samples": samples}, ensure_ascii=False) + "\n")

    def learn(self, session, obs, terminal=False, bonus=0.0):
        previous = session["previous"]
        if previous is None:
            return
        state, action, old, timestamp = previous
        elapsed = max(0.05, time.monotonic() - timestamp)
        # Healing is not damage; use bounded fractions, not raw gear-dependent HP.
        dealt = max(0.0, old["enemyHP"] - obs["enemyHP"])
        taken = max(0.0, old["hp"] - obs["hp"])
        reward = 4 * dealt - 4 * taken - 0.002 * min(elapsed, 5) + bonus
        session["reward"] += reward
        with (self.directory / (session["model"] + ".jsonl")).open("a", encoding="utf-8") as log:
            log.write(json.dumps({"at": time.time(), "mode": session["mode"],
                                  "observation": old, "action": action, "next": obs,
                                  "reward": reward, "terminal": terminal}, ensure_ascii=False) + "\n")
        if session["mode"] == "eval":
            return
        model = self.models[session["model"]]
        row = model["q"].setdefault(state, {})
        next_row = model["q"].get(state_key(obs), {})
        future = 0 if terminal else max(next_row.get(a, 0.0) for a in actions(obs))
        visits = model["visits"].setdefault(state, {})
        visits[action] = visits.get(action, 0) + 1
        alpha = max(0.05, 0.3 / math.sqrt(visits[action]))
        old_q = row.get(action, 0.0)
        row[action] = old_q + alpha * (reward + 0.97 ** (elapsed / 0.25) * future - old_q)
        model["steps"] += 1
        if model["steps"] % 100 == 0:
            self.save(session["model"])

    def step(self, token, obs):
        validate(obs)
        session = self.sessions[token]
        model = self.models[session["model"]]
        allowed_keys = {s["key"] for s in model["profile"].get("skills", [])}
        if any(not isinstance(k, int) or k not in allowed_keys for k in obs["ready"]):
            raise ValueError("unknown ready key")
        self.learn(session, obs)
        candidates = actions(obs)
        state = state_key(obs)
        row = model["q"].get(state, {})
        epsilon = max(0.05, 0.35 / math.sqrt(1 + model["episodes"] / 10))
        if session["mode"] == "train" and self.rng.random() < epsilon:
            action = self.rng.choice(candidates)
        else:
            best = max(row.get(a, 0.0) for a in candidates)
            ties = [a for a in candidates if row.get(a, 0.0) == best]
            # Useful cold start, not a claim about Sun Ce's unverified skills.
            preferred = "align" if abs(obs["dy"]) > 25 else "approach" if abs(obs["dx"]) > 180 else None
            if preferred in ties:
                action = preferred
            else:
                attacks = [a for a in ties if a.startswith("key:")]
                action = (attacks or ties)[0] if session["mode"] == "eval" else self.rng.choice(attacks or ties)
        session["previous"] = (state, action, dict(obs), time.monotonic())
        session["steps"] += 1
        session["time"] = time.monotonic()
        return instruction(action, obs, model["profile"])

    def finish(self, token, obs, result, action_executed=True):
        if result not in ("win", "loss", "draw", "abort"):
            raise ValueError("invalid result")
        validate(obs)
        session = self.sessions[token]
        if not action_executed:
            # The game ended while the HTTP decision was in flight. That proposed
            # action was never applied, so it must not receive terminal credit.
            session["previous"] = None
        # Disconnects, scene changes and manual stops are truncated, not losses.
        if result != "abort":
            self.learn(session, obs, terminal=True, bonus={"win": 2, "loss": -2, "draw": 0}[result])
        model = self.models[session["model"]]
        summary = {"mode": session["mode"], "result": result, "reward": round(session["reward"], 4),
                   "steps": session["steps"], "at": int(time.time())}
        model["history"].append(summary)
        model["history"] = model["history"][-500:]
        if session["mode"] == "train" and result != "abort":
            model["episodes"] += 1
        self.save(session["model"])
        del self.sessions[token]
        return summary

    def status(self):
        return {name: {"episodes": m["episodes"], "steps": m["steps"], "states": len(m["q"]),
                       "recent": m["history"][-20:]} for name, m in self.models.items()}


def handler_for(trainer):
    class Handler(BaseHTTPRequestHandler):
        def reply(self, value, code=200):
            data = json.dumps(value, ensure_ascii=False).encode("utf-8")
            self.send_response(code)
            self.send_header("Content-Type", "application/json; charset=utf-8")
            self.send_header("Content-Length", str(len(data)))
            self.end_headers()
            self.wfile.write(data)

        def do_GET(self):
            if self.path == "/crossdomain.xml":
                data = (b'<?xml version="1.0"?><cross-domain-policy>'
                        b'<allow-access-from domain="*" secure="false"/>'
                        b'<allow-http-request-headers-from domain="*" headers="Content-Type" secure="false"/>'
                        b'</cross-domain-policy>')
                self.send_response(200)
                self.send_header("Content-Type", "text/x-cross-domain-policy")
                self.send_header("Content-Length", str(len(data)))
                self.end_headers()
                self.wfile.write(data)
            elif self.path == "/status":
                with trainer.lock:
                    self.reply(trainer.status())
            else:
                self.reply({"error": "not found"}, 404)

        def do_POST(self):
            try:
                length = int(self.headers.get("Content-Length", "0"))
                if not 0 < length <= 2_000_000:
                    raise ValueError("invalid body length")
                body = json.loads(self.rfile.read(length))
                with trainer.lock:
                    # Drop abandoned sessions, preserving already learned updates.
                    for token, session in list(trainer.sessions.items()):
                        if time.monotonic() - session["time"] > 120:
                            trainer.save(session["model"])
                            del trainer.sessions[token]
                    if self.path == "/start":
                        value = trainer.start(body["profile"], body["mode"])
                        trainer.record_samples(value["session"], body.get("samples", []))
                    elif self.path == "/step":
                        trainer.record_samples(body["session"], body.get("samples", []))
                        value = trainer.step(body["session"], body["observation"])
                    elif self.path == "/finish":
                        trainer.record_samples(body["session"], body.get("samples", []))
                        value = trainer.finish(body["session"], body["observation"], body["result"],
                                               body.get("actionExecuted", True))
                    else:
                        self.reply({"error": "not found"}, 404)
                        return
                    self.reply(value)
            except (ValueError, KeyError, TypeError) as error:
                self.reply({"error": str(error)}, 400)
            except OSError as error:
                self.reply({"error": "model persistence failed: " + str(error)}, 500)

    return Handler


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--port", type=int, default=8765)
    parser.add_argument("--models", type=Path, default=Path(__file__).parent / "models")
    parser.add_argument("--seed", type=int)
    args = parser.parse_args()
    trainer = Trainer(args.models, args.seed)
    server = ThreadingHTTPServer(("127.0.0.1", args.port), handler_for(trainer))
    print("PK trainer: http://127.0.0.1:%d ; models: %s" % (server.server_port, args.models), flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()
        with trainer.lock:
            for name in trainer.models:
                trainer.save(name)


if __name__ == "__main__":
    main()
