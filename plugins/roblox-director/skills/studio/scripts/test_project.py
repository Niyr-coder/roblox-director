"""Isolated smoke and failure-path tests. No Studio or network required."""
import json, subprocess, sys, tempfile, unittest
from pathlib import Path
SCRIPT=Path(__file__).with_name("project.py")
EXAMPLE=SCRIPT.parent.parent/"assets/example-change.json"

class Journal(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.root=Path(self.tmp.name).resolve()
        self.file=self.root/".roblox-director"/"journal.json"
        self.call("init","refugio-demo")
        self.call("apply",EXAMPLE)

    def call(self,*args,fail=False):
        p=subprocess.run([sys.executable,SCRIPT,self.root,*args],capture_output=True,text=True)
        self.assertEqual(p.returncode,2 if fail else 0,p.stderr)
        return None if fail else json.loads(p.stdout)

    def send(self,*events,fail=False,preview=False):
        f=self.root/"input.json"
        f.write_text(json.dumps(dict(project="refugio-demo",rev=self.call("status")["rev"],actor="qa",events=events)),encoding="utf8")
        return self.call("preview" if preview else "apply",f,fail=fail)

    def done(self,id):
        return dict(op="done",id=id,build="demo-2",evidence="simulated test "+id)

    def issue(self):
        return dict(op="issue",id="E1",area="art",build="demo-1",symptom="lost signal",repro="equip",expected="clear",severity="critical")

    def verify(self):
        return dict(op="verify",id="E1",build="demo-2",cause="brim",fix="slots",before="hidden",after="visible",adjacent="jump OK",test="rotate")

    def test_preview(self):
        before=self.file.read_bytes()
        self.assertEqual(self.send(self.done("T1"),preview=True)["nextLocal"],["T2"])
        self.assertEqual(self.file.read_bytes(),before)

    def test_stale(self):
        self.call("apply",EXAMPLE,fail=True)
        self.assertEqual(self.call("status")["rev"],1)

    def test_isolation(self):
        other=self.root/"other"
        other.mkdir()
        self.root=other
        self.call("init","different")
        self.call("apply",EXAMPLE,fail=True)
        self.assertFalse(self.call("status")["rules"])

    def test_dependency(self):
        self.send(self.done("T2"),fail=True)
        self.assertEqual(self.call("status")["nextLocal"],["T1"])

    def test_block(self):
        self.assertEqual(self.send(dict(op="block",id="T1",reason="no mesh"))["nextLocal"],[])
        self.assertEqual(self.send(dict(op="resume",id="T1"))["nextLocal"],["T1"])

    def test_conflict_atomic(self):
        x=self.call("status")["rules"]["pet.signal"]
        del x["rev"]
        x["value"]="replace"
        self.send(self.done("T1"),x,fail=True)
        self.assertEqual(self.call("status")["nextLocal"],["T1"])

    def test_invalidation(self):
        x=self.call("status")["rules"]["pet.signal"]
        del x["rev"]
        x["replaces"]=x["value"]
        x["value"]="ears and tail"
        out=self.send(self.done("T1"),self.done("T2"),x)
        self.assertEqual(out["tasks"]["T1"]["status"],"review")
        self.assertEqual(out["tasks"]["T2"]["status"],"waiting")
        self.assertEqual(self.send(self.done("T1"))["tasks"]["T2"]["status"],"review")

    def test_external(self):
        out=self.send(self.done("T1"),self.done("T2"),self.issue())
        self.assertEqual(out["nextLocal"],[])
        self.send(self.done("T3"),fail=True)
        self.assertEqual(out["openCritical"],["E1"])

    def test_incident(self):
        self.send(self.issue(),dict(op="task",id="Q",area="qa",goal="test",acceptance="visible",priority=1,mode="local",rules=[],deps=[],issues=["E1"]))
        self.send(self.done("Q"),fail=True)
        v=self.verify()
        del v["before"]
        self.send(v,fail=True)
        self.send(self.verify(),self.done("Q"))
        out=self.send(dict(op="reopen",id="E1",build="demo-3",evidence="failed"))
        self.assertEqual(out["tasks"]["Q"]["status"],"waiting")
        self.assertEqual(self.send(self.verify())["tasks"]["Q"]["status"],"review")

    def test_lock(self):
        self.file.with_name("writing.lock").write_text("other")
        self.send(self.done("T1"),fail=True)
        self.assertEqual(self.call("status")["rev"],1)

    def test_read_only(self):
        self.assertEqual(list(self.call("status","qa")["tasks"]),["T2"])
        self.assertEqual(len(self.call("history")["history"]),1)
        self.call("init","new",fail=True)

    def test_missing_dependency(self):
        self.send(dict(op="task",id="Z",area="qa",goal="test",acceptance="ok",priority=1,mode="local",rules=[],deps=["Z"],issues=[]),fail=True)

if __name__=="__main__":unittest.main()

