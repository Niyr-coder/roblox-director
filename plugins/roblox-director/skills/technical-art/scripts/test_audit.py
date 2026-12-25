import unittest, tempfile, shutil, json
from pathlib import Path
from audit import audit, BASE

class Tests(unittest.TestCase):
    def setUp(self):
        folder=tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.plan=Path(folder.name)/'budget.json'
        self.cfg=json.loads((BASE/'budget.json').read_text())
        for name in ('Near.glb','Far.glb'):
            shutil.copyfile(BASE/name,self.plan.parent/name)
    def check(self):
        self.plan.write_text(json.dumps(self.cfg))
        return audit(self.plan)
    def test_ok(self):
        r=self.check()
        self.assertEqual(r['violations'],[])
        self.assertEqual(r['studio'],'pending')
        self.assertEqual(r['sceneTriangles']['plaza'],4*r['models']['near']['triangles']+8*r['models']['far']['triangles'])
    def test_limits(self):
        for key in ('triangles','materials','pixels','instances','primitives','bytes'):
            with self.subTest(key=key):
                self.cfg['models']['near'][key]=0
                self.assertIn('near.'+key,self.check()['violations'])
    def test_scene(self):
        self.cfg['scenes']['plaza']['copies']['near']=12
        self.assertEqual(self.check()['violations'],['plaza.total'])
    def test_missing(self):
        del self.cfg['scenes']['plaza']['copies']['far']
        with self.assertRaises(ValueError):self.check()
    def test_negative(self):
        self.cfg['scenes']['plaza']['copies']['near']=-1
        with self.assertRaises(ValueError):self.check()
    def test_outside(self):
        self.cfg['models']['near']['file']='../Near.glb'
        with self.assertRaises(ValueError):self.check()
    def test_truncated(self):
        f=self.plan.parent/'Near.glb'
        f.write_bytes(f.read_bytes()[:-4])
        with self.assertRaises(ValueError):self.check()
    def test_indices(self):
        f=self.plan.parent/'Near.glb'
        b=bytearray(f.read_bytes())
        n=int.from_bytes(b[12:16],'little')
        doc=json.loads(b[20:20+n])
        acc=doc['accessors'][doc['meshes'][0]['primitives'][0]['indices']]
        off=28+n+doc['bufferViews'][acc['bufferView']].get('byteOffset',0)+acc.get('byteOffset',0)
        b[off:off+4]=bytes([255])*4
        f.write_bytes(b)
        with self.assertRaisesRegex(ValueError,'outside mesh'):self.check()
if __name__=='__main__':unittest.main()
