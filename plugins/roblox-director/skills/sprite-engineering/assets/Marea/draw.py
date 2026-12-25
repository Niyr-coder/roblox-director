"""Original discrete sprite animation. Run with Python 3 and Pillow. No external artwork."""
from PIL import Image,ImageDraw
from pathlib import Path
import json,math
here=Path(__file__).resolve().parent
pal=['17223e','25416b','32659b','498ece','86c8ef','d6eff6','fff7de','ed684e','ffac76','ffda65','874558','97f5de','ffffff','50999f']
C=['#'+v for v in pal]
clips={'idle':[6,2,2,4,5,1,1,3],'trot':[2]*8,'jump':[3,2,2,3,2,2,2,4]}
def index(name,tick):
 steps=clips[name]
 tick%=sum(steps)
 for i,n in enumerate(steps):
  if tick<n:return i
  tick-=n
def sprite(name,i):
 im=Image.new('RGBA',(48,48))
 d=ImageDraw.Draw(im)
 def poly(c,*vs):d.polygon(vs,fill=C[c])
 def box(c,x,y,w,h):d.rectangle((x,y,x+w-1,y+h-1),fill=C[c])
 def line(c,*vs):d.line(vs,fill=C[c])
 run=name=='trot'
 jump=name=='jump'
 y=([0,-1,-2,-1,0,-1,-2,-1] if run else [1,3,-1,-4,-4,-1,3,0] if jump else [0,0,-1,-1,0,0,0,0])[i]
 t=[0,1,2,2,1,0,-1,-1][i]
 # One ink contour around the combined silhouette. No horizontal seams at joints.
 y-=2
 def oval(c,x,z,rx,ry):
  d.ellipse((x-rx,z-ry,x+rx,z+ry),fill=C[c])
 def limb(c,x0,z0,r0,x1,z1,r1):
  steps=max(abs(x1-x0),abs(z1-z0),1)
  for j in range(steps+1):
   f=j/steps
   r=round(r0+f*(r1-r0))
   oval(c,round(x0+(x1-x0)*f),round(z0+(z1-z0)*f),r,r)
 # The tail tapers at the rump and turns upward as a single volume.
 t=y+round(t/2)
 poly(2,17,31+y,13,29+t,10,24+t,6,22+t,2,17+t,2,26+t,4,31+t,9,35+t,15,35+y)
 poly(3,14,31+y,10,25+t,5,22+t,3,20+t,4,27+t,8,31+t)
 poly(4,9,25+t,6,23+t,4,21+t,5,25+t)
 poly(6,2,17+t,6,22+t,8,23+t,6,24+t,7,26+t,4,25+t,3,27+t,2,25+t)
 def leg(x,phase,near,hind):
  stride=[4,2,0,-2,-4,-3,0,3]
  flex=[0,0,0,0,1,3,4,2]
  dx=stride[phase] if run else ([0,-1,-4,-3,1,2,0,0] if hind else [0,1,3,4,3,1,1,0])[i] if jump else 0
  lift=flex[phase] if run else ([0,0,0,5,6,3,0,0] if hind else [0,0,3,6,5,0,0,0])[i] if jump else 0
  a=x+dx
  sole=(41 if near else 40)-lift
  # Knees point forward, hocks fold back. Front elbows fold toward the ribs.
  upper=x+(1 if hind else -1)+round(dx*.25)
  ankle=a-(1 if hind else 0)
  base=2 if near else 1
  limb(base,x,33+y,3,upper,35+y,2)
  limb(base,upper,35+y,2,ankle,sole-3,2)
  if near:
   limb(3,x,32+y,3,upper,34+y,2)
   line(3,upper+1,35+y,ankle+1,sole-3)
   if hind:
    line(4,x-2,31+y,x-1,30+y,x+1,30+y)
  # A rounded toe extends beyond the ankle. Keep the heel in shadow.
  heel=5 if near else 2
  toe=6 if near else 4
  oval(heel,a,sole-1,2,1)
  box(heel,a-2,sole-2,4,2)
  box(toe,a,sole-2,2,3)
  box(toe,a+2,sole-1,1,2)
  box(heel,a-1,sole,1,1)
  if near:box(5,a+2,sole,1,1)
 leg(21,(i+4)%8,False,True)
 leg(34,i,False,False)
 # Barrel, belly shadow and breast share the same colour ramp as the limbs.
 oval(1,24,32+y,11,5)
 oval(2,23,31+y,11,5)
 oval(3,22,30+y,10,5)
 oval(3,29,32+y,5,4)
 poly(5,29,32+y,35,32+y,34,35+y,32,37+y,29,36+y)
 leg(16,i,True,True)
 leg(29,(i+4)%8,True,False)
 if not jump or i!=1:line(4,26,33+y,26,35+y)
 # Grow ink outward only. The interior is left untouched.
 solid={(u,v) for v in range(48) for u in range(48) if im.getpixel((u,v))[3]}
 for u,v in solid:
  for q in ((u-1,v),(u+1,v),(u,v-1),(u,v+1)):
   if q not in solid:d.point(q,fill=C[0])
 # Curved collar and pendant
 poly(10,21,28+y,36,28+y,35,32+y,32,34+y,26,33+y,22,31+y)
 poly(7,21,28+y,36,28+y,35,31+y,32,33+y,26,32+y,22,30+y)
 line(8,26,31+y,31,32+y,34,31+y)
 oval(10,32,34+y,2,2);oval(9,32,34+y,1,2);box(6,32,33+y,1,1)
 # Head, ears and asymmetric cheek tufts
 h=y+(1 if jump and i==1 else 0)
 def P(c,*v):poly(c,*[a+(h if j%2 else 0) for j,a in enumerate(v)])
 def B(c,x,y,w,l):box(c,x,y+h,w,l)
 P(0,16,22,19,16,18,6,21,6,28,12,34,12,39,6,41,7,41,17,44,22,43,27,39,30,33,31,25,31,20,29,16,27,18,26,15,25)
 P(3,17,22,20,16,19,7,21,8,27,13,35,13,40,8,40,18,43,22,42,26,38,29,24,29,18,26,20,25,16,24)
 P(10,21,10,26,14,21,16);P(8,21,11,24,14,22,15)
 P(10,37,14,39,11,39,16);P(8,38,14,39,12,39,15)
 P(4,22,18,26,14,35,14,38,17,31,16,28,18)
 P(2,17,22,20,19,22,22,20,24,17,24)
 P(5,19,25,25,23,31,25,35,22,38,24,42,23,42,26,38,29,32,30,25,29)
 P(6,22,26,26,24,31,26,35,23,39,25,42,24,40,27,36,29,30,29)
 for x in [27,38]:
  if name=='idle' and i==5:B(0,x,22,4,1)
  else:
   B(0,x,20,3,5);B(0,x+1,19,2,1);B(12,x,20,1,2);B(1,x+1,23,1,1)
  B(8,x-2,25,3,1)
 B(0,33,24,4,2);B(0,34,26,2,1);B(1,35,24,1,1)
 B(5,29,16,3,1);B(5,34,17,2,1)
 return im
if __name__=='__main__':
 atlas=Image.new('RGBA',(400,150))
 table={}
 for row,(name,durations) in enumerate(clips.items()):
  table[name]=[]
  for i,duration in enumerate(durations):
   frame=sprite(name,i)
   x,y=1+50*i,1+50*row
   atlas.paste(frame,(x,y))
   table[name].append([x,y,duration])
 atlas.save(here/'Bruma.png')
 (here/'atlas.json').write_text(json.dumps(dict(hz=24,cell=[48,48],pitch=50,pivot=[24,43],palette=pal,frames=table),indent=1))
 frames=[]
 for name in clips:
  for i,n in enumerate(clips[name]):
   z=Image.new('RGB',(80,64),'#13263c')
   q=ImageDraw.Draw(z);q.ellipse((23,49,55,54),'#0b182f')
   z.paste(sprite(name,i),(16,9),sprite(name,i))
   frames.append(z.resize((400,320),Image.Resampling.NEAREST))
 times=[round(100*sum(sum(clips.values(),[])[:j])/24) for j in range(25)]
 frames[0].save(here/'Bruma.gif',save_all=True,append_images=frames[1:],duration=[10*(b-a) for a,b in zip(times,times[1:])],loop=0,disposal=2)
