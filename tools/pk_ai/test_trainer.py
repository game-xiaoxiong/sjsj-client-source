import copy
import json
import tempfile
import threading
import unittest
from http.server import ThreadingHTTPServer
from urllib.request import Request, urlopen

from trainer import Trainer, actions, handler_for, instruction, state_key


PROFILE = {"soul": 123, "name": "test fixture, not real Sun Ce data", "context": "test",
           "movement": {"left": 65, "right": 68, "up": 87, "down": 83, "jump": 75},
           "skills": [{"key": 74, "id": 1}, {"key": 76, "id": 2}]}


def observation(**changes):
    obs = {"hp": 1.0, "enemyHP": 1.0, "mp": 1.0, "dx": 50, "dy": 0,
           "height": 0, "enemyHeight": 0, "act": 1, "enemyAct": 1,
           "skill": 0, "enemySkill": 0, "enemySoul": 456,
           "buffs": [], "enemyBuffs": [], "ready": [74, 76]}
    obs.update(changes)
    return obs


class TrainerTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.trainer = Trainer(self.temp.name, seed=7)

    def start(self, mode="train"):
        return self.trainer.start(PROFILE, mode)["session"]

    def test_learning_on_synthetic_opponent_and_reload(self):
        # This simulated opponent defeats every action except key 76.
        # It verifies credit assignment, not actual game performance.
        initial = self.trainer.step(self.start("eval"), observation())
        self.assertNotEqual(initial["keys"], [76])
        for _ in range(300):
            token = self.start()
            decision = self.trainer.step(token, observation())
            won = decision["keys"] == [76]
            end = observation(enemyHP=0 if won else 1, hp=1 if won else 0)
            self.trainer.finish(token, end, "win" if won else "loss")
        token = self.start("eval")
        self.assertEqual(self.trainer.step(token, observation())["keys"], [76])
        restored = Trainer(self.temp.name, seed=42)
        token = restored.start(PROFILE, "eval")["session"]
        self.assertEqual(restored.step(token, observation())["keys"], [76])
        self.assertEqual(next(iter(restored.models.values()))["episodes"], 300)

    def test_eval_never_changes_q_visits_or_training_counts(self):
        token = self.start("eval")
        model = next(iter(self.trainer.models.values()))
        before = copy.deepcopy(model)
        self.trainer.step(token, observation())
        self.trainer.step(token, observation(enemyHP=0.5))
        self.trainer.finish(token, observation(enemyHP=0), "win")
        for key in ("q", "visits", "episodes", "steps"):
            self.assertEqual(before[key], model[key])

    def test_abort_does_not_assign_terminal_loss(self):
        token = self.start()
        self.trainer.step(token, observation())
        self.trainer.finish(token, observation(hp=0), "abort")
        model = next(iter(self.trainer.models.values()))
        self.assertEqual(model["q"], {})
        self.assertEqual(model["episodes"], 0)
        self.assertNotIn(token, self.trainer.sessions)

    def test_unexecuted_http_decision_gets_no_terminal_credit(self):
        token = self.start()
        self.trainer.step(token, observation())
        self.trainer.finish(token, observation(enemyHP=0), "win", action_executed=False)
        self.assertEqual(next(iter(self.trainer.models.values()))["q"], {})

    def test_cooldown_mask_excludes_previously_best_skill(self):
        token = self.start("eval")
        obs = observation(ready=[74])
        model = next(iter(self.trainer.models.values()))
        model["q"][state_key(obs)] = {"key:76:60:120": 100, "key:74:60:120": 1}
        self.assertEqual(self.trainer.step(token, obs)["keys"], [74])
        self.assertFalse(any(a.startswith("key:") for a in actions(observation(ready=[]))))

    def test_terminal_update_does_not_bootstrap(self):
        token = self.start("eval")
        self.trainer.step(token, observation())
        session = self.trainer.sessions[token]
        session["mode"] = "train"
        end = observation(enemyHP=0)
        model = next(iter(self.trainer.models.values()))
        model["q"][state_key(end)] = {a: 10000 for a in actions(end)}
        state, action, _, _ = session["previous"]
        self.trainer.finish(token, end, "win")
        self.assertGreater(model["q"][state][action], 0)
        self.assertLess(model["q"][state][action], 2)

    def test_configuration_isolation_and_direction(self):
        self.start()
        other = copy.deepcopy(PROFILE)
        other["context"] = "different equipment"
        self.trainer.start(other, "train")
        self.assertEqual(len(self.trainer.models), 2)
        self.assertEqual(instruction("approach", observation(dx=-50), PROFILE)["keys"], [65])
        self.assertEqual(instruction("retreat", observation(dx=-50), PROFILE)["keys"], [68])
        self.assertEqual(instruction("align", observation(dy=50), PROFILE)["keys"], [83])

    def test_unknown_keys_and_nonfinite_observations_rejected(self):
        token = self.start()
        for obs in (observation(ready=[13]), observation(hp=float("nan")), observation(mp=2)):
            with self.assertRaises(ValueError):
                self.trainer.step(token, obs)

    def test_hook_telemetry_preserves_raw_client_samples(self):
        token = self.start()
        frames = [observation(clientTime=100, self={"HP": 1200}),
                  observation(clientTime=150, self={"HP": 1000}, hp=0.8)]
        self.trainer.record_samples(token, frames)
        files = list(self.trainer.directory.glob("*.telemetry.jsonl"))
        saved = json.loads(files[0].read_text(encoding="utf-8"))
        self.assertEqual(saved["session"], token)
        self.assertEqual(saved["samples"], frames)
        with self.assertRaises(ValueError):
            self.trainer.record_samples(token, frames * 61)

    def test_http_adapter_protocol(self):
        server = ThreadingHTTPServer(("127.0.0.1", 0), handler_for(self.trainer))
        worker = threading.Thread(target=server.serve_forever, daemon=True)
        worker.start()
        base = "http://127.0.0.1:%d" % server.server_port
        try:
            def post(path, body):
                request = Request(base + path, json.dumps(body).encode(),
                                  {"Content-Type": "application/json"})
                with urlopen(request, timeout=3) as response:
                    return json.load(response)
            with urlopen(base + "/crossdomain.xml", timeout=3) as response:
                self.assertIn(b"cross-domain-policy", response.read())
            token = post("/start", {"profile": PROFILE, "mode": "train", "samples": [observation()]})["session"]
            decision = post("/step", {"session": token, "observation": observation(), "samples": [observation()]})
            self.assertIn("holdMs", decision)
            result = post("/finish", {"session": token, "observation": observation(), "result": "draw"})
            self.assertEqual(result["result"], "draw")
            with urlopen(base + "/status", timeout=3) as response:
                self.assertEqual(next(iter(json.load(response).values()))["episodes"], 1)
        finally:
            server.shutdown()
            server.server_close()
            worker.join(timeout=3)


if __name__ == "__main__":
    unittest.main()
