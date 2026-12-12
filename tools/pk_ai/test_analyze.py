import unittest

from analyze import analyze


class AnalyzeTests(unittest.TestCase):
    def test_combo_condition_is_not_treated_as_skill(self):
        report = analyze({"soul": 1, "name": "fixture", "skills": [
            {"id": 100, "name": "A", "nextComboSkill": [101, 500]},
            {"id": 101, "name": "B", "comboPrevSkill": [100, 500], "nextSkill": [999]},
        ]})
        self.assertIn("A(100) → B(101)", report)
        self.assertIn("101 → 999", report)
        self.assertNotIn("→ 500", report)

    def test_cycles_are_bounded_and_missing_edges_reported(self):
        report = analyze({"soul": 1, "skills": [
            {"id": 100, "nextSkill": [101]}, {"id": 101, "nextSkill": [100]}]})
        self.assertLess(len(report), 2000)
        report = analyze({"soul": 1, "skills": [{"id": 100}]})
        self.assertIn("未找到", report)


if __name__ == "__main__":
    unittest.main()
