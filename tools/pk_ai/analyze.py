"""Read a $pkai dump profile and report configuration-defined combo candidates."""
import argparse
import json
from pathlib import Path


def analyze(profile):
    skills = {s["id"]: s for s in profile["skills"]}
    edges = set()
    unknown = set()

    def edge(source, destination):
        if not isinstance(source, (int, float)) or source <= 0 or not isinstance(destination, (int, float)) or destination <= 0:
            return
        destination = int(destination)
        if source in skills and destination in skills:
            edges.add((source, destination))
        else:
            unknown.add((source, destination))

    for sid, skill in skills.items():
        for nxt in skill.get("nextSkill") or []:
            edge(sid, nxt)
        for previous in skill.get("prevSkill") or []:
            edge(previous, sid)
        # Second value is a condition/timing parameter, never a skill ID.
        combo = skill.get("nextComboSkill") or []
        if combo:
            edge(sid, combo[0])
        combo = skill.get("comboPrevSkill") or []
        if combo:
            edge(combo[0], sid)

    paths = []

    def walk(path):
        if len(paths) >= 100:
            return
        children = sorted(b for a, b in edges if a == path[-1] and b not in path)
        if len(path) >= 5 or not children:
            if len(path) > 1:
                paths.append(path)
            return
        for child in children:
            walk(path + [child])

    for sid in sorted(skills):
        walk([sid])
        if len(paths) >= 100:
            break
    lines = ["# %s：配置连招分析" % profile.get("name", profile["soul"]), "",
             "这些是配置定义的候选衔接，需实测命中、控制时间、取消窗口及对手脱离能力后才能认定为标准真连。", "",
             "## 技能概览", "",
             "| 技能 / ID | 按键码 | CD | 释放时间 | 命中延迟 | 控制动作 / 时间 | 范围 X/Y/Z |",
             "|---|---:|---:|---:|---:|---|---|"]
    for sid, skill in sorted(skills.items()):
        lines.append("| %s / %s | %s | %s | %s | %s | %s / %s | %s / %s / %s |" % (
            str(skill.get("name", "")).replace("|", "/"), sid, skill.get("key"), skill.get("cool"),
            skill.get("releaseTime"), skill.get("hitDelay"), skill.get("hurtAction"),
            skill.get("hurtActionTime"), skill.get("rangeX"), skill.get("rangeY"), skill.get("rangeZ")))
    lines += ["", "## 候选衔接（最多展示 100 条、每条 5 段）", ""]
    for path in paths[:100]:
        lines.append("- " + " → ".join("%s(%s)" % (skills[s].get("name", ""), s) for s in path))
    if not paths:
        lines.append("未找到已导出技能间的显式衔接；这不代表不存在普通攻击硬直衔接或未导出的自动派生技能。")
    if unknown:
        lines += ["", "## 未导出的关联技能", "",
                  "下列关系包含未绑定在当前攻击键中的技能，不能在缺少配置时推断：", ""]
        lines += ["- %s → %s" % pair for pair in sorted(unknown)]
    lines += ["", "## 必须结合实战确认", "",
              "- 前置动作、Buff、消耗类型、按键组合是否满足；不能仅看技能 ID 相邻。",
              "- 命中位置、浮空高度、击退距离是否允许下一段命中。",
              "- 对手在衔接间隙是否能受身、闪避或使用霸体。",
              "- 配置时间数值按原字段展示，未统一换算为帧或秒。",
              "- 当前训练器学习普通攻击槽的单键和时长，组合方向键及特殊姿态切换尚未作为动作加入。"]
    return "\n".join(lines) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("profile", type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    text = analyze(json.loads(args.profile.read_text(encoding="utf-8-sig")))
    if args.output:
        args.output.write_text(text, encoding="utf-8")
    else:
        print(text)


if __name__ == "__main__":
    main()
