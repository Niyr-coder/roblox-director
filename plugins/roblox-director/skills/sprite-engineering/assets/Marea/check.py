"""Read-only QA with controlled corruptions in memory."""
from pathlib import Path
import json,copy,hashlib
from PIL import Image,ImageSequence
root=Path(__file__).resolve().parent
def validate(im,data):
 assert im.mode=='RGBA' and im.size==(400,150)
 assert data['hz']==24 and data['pivot']==[24,43] and data['cell']==[48,48] and data['pitch']==50
 assert set(data['frames'])=={'idle','trot','jump'}
 colors={tuple(bytes.fromhex(c))+(255,) for c in data['palette']}
 pixels=im.load()
 for j in range(150):
  for i in range(400):
   c=pixels[i,j]
   if i%50 in (0,49) or j%50 in (0,49): assert c[3]==0
   assert c[3]==0 or c in colors
 for row,(name,total) in enumerate([('idle',24),('trot',16),('jump',20)]):
  steps=data['frames'][name]
  assert len(steps)==8 and sum(f[2] for f in steps)==total
  for col,(x,y,n) in enumerate(steps):
   assert x==1+col*50 and y==1+row*50 and type(n)==int and n>0
   assert im.crop((x,y,x+48,y+48)).getbbox() is not None
   # The two near paws must connect to the torso through filled pixels,
   # without crossing the dark outer ink. Check the actual exported asset.
   ink=tuple(bytes.fromhex(data["palette"][0]))+(255,)
   interior={(u,v) for u in range(48) for v in range(48)
             if pixels[x+u,y+v][3] and pixels[x+u,y+v] not in (ink,(37,65,107,255)) and (v<35 or pixels[x+u,y+v]!=(134,200,239,255))}
   connected=set()
   todo=[(17,31)]
   while todo:
    a,b=todo.pop()
    if (a,b) not in interior or (a,b) in connected:continue
    connected.add((a,b))
    todo.extend([(a+1,b),(a-1,b),(a,b-1),(a,b+1)])
   cream=tuple(bytes.fromhex(data["palette"][6]))+(255,)
   for lo,hi in [(8,24),(24,39)]:
    assert any(lo<=u<hi and v>=34 and pixels[x+u,y+v]==cream
               for u,v in connected),(name,col,lo)
im=Image.open(root/'Bruma.png')
data=json.loads((root/'atlas.json').read_text())
validate(im,data)
bad=copy.deepcopy(data)
bad['frames']['idle'][0][0]+=1
damaged=im.copy()
damaged.putpixel((0,0),(255,255,255,255))
seam=im.copy()
for i in range(12,22):seam.putpixel((1+i,1+37),(23,34,62,255))
for a,b in [(damaged,data),(im,bad),(seam,data)]:
 try:validate(a,b)
 except AssertionError:continue
 raise AssertionError('Corruption accepted')
gif=Image.open(root/'Bruma.gif')
assert sum(f.info['duration'] for f in ImageSequence.Iterator(gif))==2500
print('24 cells, 3 negative tests and GIF duration OK',hashlib.sha256((root/'Bruma.png').read_bytes()).hexdigest())




