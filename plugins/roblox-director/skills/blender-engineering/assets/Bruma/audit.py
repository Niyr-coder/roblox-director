"""Offline contract for the two generated GLB files, independent of Blender."""
from pathlib import Path
import struct,json,math,unittest
base=Path(__file__).resolve().parent/'model'
def decode(f):
 b=f.read_bytes()
 assert struct.unpack_from('<4sII',b)==(b'glTF',2,len(b))
 size,kind=struct.unpack_from('<I4s',b,12)
 assert kind==b'JSON'
 total,kind=struct.unpack_from('<I4s',b,20+size)
 data=b[28+size:]
 assert kind==b'BIN\0' and total==len(data)
 return json.loads(b[20:20+size]),data
def verify(d,data,limit):
 def values(i):
  a=d['accessors'][i]
  v=d['bufferViews'][a['bufferView']]
  assert 'sparse' not in a and 'byteStride' not in v
  off=v.get('byteOffset',0)+a.get('byteOffset',0)
  fmt='<'+{'SCALAR':'1','VEC4':'4','VEC3':'3','VEC2':'2'}[a['type']]+{5126:'f',5121:'B',5123:'H',5125:'I'}[a['componentType']]
  size=struct.calcsize(fmt)*a['count']
  assert a.get('byteOffset',0)+size<=v['byteLength'] and off+size<=len(data)
  return list(struct.iter_unpack(fmt,data[off:off+size]))
 mesh,=d['meshes']
 prim,=mesh['primitives']
 skin,=d['skins']
 anim,=d['animations']
 assert len(d['materials'])==len(d['images'])==1
 assert prim.get('mode',4)==4
 a=prim['attributes']
 assert 'JOINTS_1' not in a
 bones=[d['nodes'][ix]['name'] for ix in skin['joints']]
 assert len(bones)==6 and set(bones)=={'Root','Torso','Head','TailA','TailB','TailC'}
 count=len(values(a['POSITION']))
 for attr in ('NORMAL','TEXCOORD_0','POSITION','JOINTS_0','WEIGHTS_0'):
  rows=values(a[attr])
  assert len(rows)==count and all(math.isfinite(v) for r in rows for v in r)
 for joints,weights in zip(values(a['JOINTS_0']),values(a['WEIGHTS_0'])):
  assert min(weights)>=0 and abs(sum(weights)-1)<1e-4
  assert all(i<len(bones) and bones[i]!='Root' for i,w in zip(joints,weights) if w>0)
 ids=values(prim['indices'])
 assert 0<len(ids)<=3*limit and len(ids)%3==0 and all(i<count for i, in ids)
 moving=set()
 for ch in anim['channels']:
  target=ch['target']
  if target['path']!='rotation':continue
  sampler=anim['samplers'][ch['sampler']]
  times=values(sampler['input'])
  quats=values(sampler['output'])
  assert len(times)==len(quats) and abs(times[-1][0]-times[0][0]-2)<.001
  def gap(q):return 1-abs(sum(x*y for x,y in zip(quats[0],q)))
  assert abs(gap(quats[-1]))<1e-5
  if max(map(gap,quats))>.0001:moving.add(d['nodes'][target['node']]['name'])
 assert moving=={'Head','TailA','TailB','TailC'}
 return len(ids)//3
class Bruma(unittest.TestCase):
 def test_both(self):
  t=[verify(*decode(base/f),n) for f,n in [('Cerca.glb',1200),('Lejos.glb',600)]]
  self.assertEqual(t,[1176,568])
  self.assertLessEqual(4*t[0]+8*t[1],9600)
 def test_budget(self):
  with self.assertRaises(AssertionError):verify(*decode(base/'Cerca.glb'),600)
 def test_bad_skin(self):
  d,data=decode(base/'Cerca.glb')
  d['skins'][0]['joints'].reverse()
  with self.assertRaises(AssertionError):verify(d,data,1200)
 def test_no_motion(self):
  d,data=decode(base/'Lejos.glb')
  d['animations'][0]['channels']=[]
  with self.assertRaises(AssertionError):verify(d,data,600)
if __name__=='__main__':
 if not __debug__:raise SystemExit('Do not use -O')
 unittest.main()
