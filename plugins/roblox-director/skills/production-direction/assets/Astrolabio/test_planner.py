import unittest,json
from pathlib import Path
from planner import plan

class Planning(unittest.TestCase):
    def setUp(self):
        self.doc=json.loads(Path(__file__).with_name("plan.json").read_text(encoding="utf8"))
        self.tasks=self.doc["tasks"]
    def test_conflict(self):
        r=plan(self.doc)
        self.assertEqual(r["proposed"],["server","view"])
        self.assertIn("recurso compartido",r["waiting"]["cutscene"])
        self.assertEqual(r["lower_bound_hours"],13)
        self.assertFalse(r["executes"])
    def test_cycle(self):
        self.tasks[1]["after"]=["handoff"]
        with self.assertRaises(ValueError): plan(self.doc)
    def test_missing(self):
        self.tasks[1]["after"]=["unknown"]
        with self.assertRaises(ValueError): plan(self.doc)
    def test_untrusted_kind(self):
        self.tasks[2]["kind"]="shell"
        with self.assertRaises(ValueError): plan(self.doc)
    def test_capacity(self):
        self.doc["slots"]=1
        self.assertEqual(plan(self.doc)["proposed"],["server"])
    def test_acceptance(self):
        self.tasks[0]["evidence"]=""
        with self.assertRaises(ValueError): plan(self.doc)
    def test_no_promotion(self):
        for t in self.tasks:
            if t["kind"]!="author": t["after"]=[]
        r=plan(self.doc)
        for key in ("play","studio","publish"):
            self.assertNotIn(key,r["proposed"])
    def test_role(self):
        self.tasks[2]["role"]="network"
        self.assertIn("responsable ocupado",plan(self.doc)["waiting"]["view"])
