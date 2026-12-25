import unittest,tempfile,json
from pathlib import Path
from release import packet,sha,CHECKS,assess
class Release(unittest.TestCase):
 def setUp(self):
    tmp=tempfile.TemporaryDirectory()
    self.addCleanup(tmp.cleanup)
    self.f=Path(tmp.name)/'test.rbxl'
    self.f.write_bytes(b'fixture')
    self.r=Path(tmp.name)/'qa.json'
    self.data=dict(candidate_sha256=sha(self.f),project='PrismaPulse',tests=[dict(name=k,ok=True) for k in CHECKS],pending=['studio'],release='blocked',local='passed')
 def build(self):
    self.r.write_text(json.dumps(self.data))
    return packet(self.f,self.r,'v2','v1')
 def test_changed(self):
    self.assertEqual(self.build()['decision'],'BLOCKED')
    self.f.write_bytes(b'changed')
    with self.assertRaises(ValueError):self.build()
 def test_missing(self):
    self.data['tests'].pop()
    with self.assertRaises(ValueError):self.build()
 def test_failed(self):
    self.data['tests'][1]['ok']=False
    with self.assertRaises(ValueError):self.build()
 def test_fake_approval(self):
    self.data['release']='passed'
    with self.assertRaises(ValueError):self.build()
 def test_rollout(self):
    self.assertEqual(assess([(i,x,500,5,0,150) for i,x in enumerate([1,5,25,100])]),'REVIEW')
    for row,expected in [([0,1,2,0,1,0],'CONTAIN'),([0,1,30,0,0,18],'HOLD'),([0,1,500,6,0,330],'PAUSE'),([0,1,500,1,0,149],'PAUSE')]:
        self.assertEqual(assess([row]),expected)
    with self.assertRaises(ValueError):assess([[1,1,500,0,0,200],[1,5,500,0,0,200]])
    with self.assertRaises(ValueError):assess([[1,25,500,0,0,200]])
if __name__=='__main__':unittest.main()
