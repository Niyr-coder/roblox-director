"""Build the same primitive scene for Rojo and the Blender contact renders."""
from pathlib import Path
import json,sys,math
from collections import deque
base=Path(__file__).resolve().parent
colors=dict(stone='34586b',sand='f4d596',foam='fff2ce',red='ed5942',gold='ffb438',ink='16354d',ocean='258ba1',mint='70d4bc',leaf='218577',wood='b26944',tile='2786a1',light='ffec89',rose='ed8875')
nodes={'Muelle':(0,52),'Faro':(0,0),'Jardin':(-52,0),'Taller':(52,0),'Arco':(0,-52),'Oeste':(-52,52),'Este':(52,52),'Nube':(-52,-52),'Sal':(52,-52)}
edges=[('Muelle','Faro'),('Faro','Arco'),('Faro','Jardin'),('Faro','Taller'),('Muelle','Oeste'),('Oeste','Jardin'),('Muelle','Este'),('Este','Taller'),('Arco','Nube'),('Nube','Jardin'),('Arco','Sal'),('Sal','Taller')]
targets=['Jardin','Arco','Taller','Muelle']
objects=[]
def block(name,x,y,z,w,h,d,color,solid=False,kind='Part'):
 objects.append(dict(name=name,pos=[x,y,z],size=[w,h,d],color=color,solid=solid,kind=kind))
def box(*args,**kwargs):block('P'+str(len(objects)),*args,**kwargs)
def tree(x,z,k=1):
 box(x,3*k,z,1.5*k,6*k,1.5*k,'wood')
 for y,w,c in [(6,7,'leaf'),(9,5,'mint'),(11,3,'leaf')]:box(x,y*k,z,w*k,3*k,w*k,c)
def build():
 objects.clear()
 block('Agua',0,-5,0,440,1,440,'ocean')
 for key,(x,z) in nodes.items():
  block(key,x,-1,z,26,2,26,'sand',True)
  box(x,-3.5,z,24,3,24,'stone')
  for a in (-1,1):
   for b in (-1,1):box(x+12*a,.38,z+12*b,1.5,.76,1.5,'foam')
 for a,b in edges:
  x,z=nodes[a];u,v=nodes[b]; X=(x+u)/2;Z=(z+v)/2
  dx=bool(x-u)
  block(a+'_'+b,X,-.5,Z,26 if dx else 10,1,10 if dx else 26,'wood',True)
  for j in (-1,1):
   box(X if dx else X+j*4.6,.13,Z+j*4.6 if dx else Z,26 if dx else .55,.26,.55 if dx else 26,'foam')
   for k in (-10,10):
    box(X+k if dx else X+j*5,.7,Z+j*5 if dx else Z+k,1,2,1,'ink')
    box(X+k if dx else X+j*5,1.85,Z+j*5 if dx else Z+k,1.1,.32,1.1,'gold')
 # Ring around the lighthouse remains walkable. Feet at y=0.
 for i,(y,w,h,c) in enumerate([(1,12,2,'stone'),(6,10,8,'foam'),(13,9,6,'red'),(19,8,6,'foam'),(23,12,2,'ink'),(27,7,6,'light'),(30.5,10,1,'red'),(32,7,2,'red'),(34,4,2,'red'),(36,1,3,'ink')]):
  block('Torre'+str(i),0,y,0,w,h,w,c,i<2)
 for a in (-1,1):
  for b in (-1,1):box(a*3.6,27,b*3.6,.5,6,.5,'ink')
 box(2,37,0,4,2,.25,'gold')
 box(0,4,5.1,3,4,.25,'tile')
 for y in (8,14,19):box(0,y,5.1,1.8,2,.3,'ink')
 # Echo the arch at the junction and keep the corners walkable.
 for side in (-1,1):
  x=side*6
  box(x,2,9,.42,4,.42,'wood')
  box(x,4,9,3.8,1.75,.5,'ink')
  box(x,4,9.32,2,.28,.2,'foam')
  for j in (-1,1):
   box(x+side*.7,4+j*.28,9.32,.45,.3,.2,'foam')
   box(x+j,5.6,9,.4,1.5,.5,'tile')
  box(x,6.5,9,3,.38,.6,'foam')
  box(x,6.85,9,.7,.4,.55,'gold')
 # Garden: a split canopy, arch: paired piers, workshop: repeating pitched steps.
 for x,z,k in [(-61,-8,1.5),(-61,6,1),(-57,9,.68),(-60,56,.85),(-59,-57,1.1),(59,58,.8),(61,-58,.87),(-54,-61,.7)]:tree(x,z,k)
 for x in (-7,7):
  box(x,6,-60,3,12,3,'tile',True)
  box(x,1,-60,4,2,4,'foam')
  box(x,11,-60,4,1,4,'gold')
 box(0,13,-60,19,3,4,'tile')
 box(0,15,-60,22,1,5,'foam')
 box(0,16,-60,4,2,4,'gold')
 for z in (-6,6):
  box(60,3.5,z,7,7,9,'foam',True)
  box(56.4,3,z,1,6,5,'ink')
  for i in range(4):box(60,7.5+i,z,10,1.1,11-i*2,'red' if i%2==0 else 'rose')
 box(62,10,-7,2,10,2,'ink')
 for x,z in [(-60,47),(60,47),(-48,-60),(46,-60),(9,58),(-10,56)]:
  for j in range(3):box(x+2.3*(j%2),1+j//2*2,z,2,2,2,'wood' if j!=1 else 'gold')
 for index,key in enumerate(targets):
  x,z=nodes[key]
  if key=='Muelle':x=6;z=48
  block('Bell'+key,x,1.5,z,2,3,2,'ink')
  box(x,3.2,z,3,.5,3,'gold')
  box(x,4.4,z,2,2,2,'light')
  box(x,5.6,z,2.8,.5,2.8,'red')
  for j in range(index+1):box(x-.65*index+1.3*j,6.6,z,.7,.7,.7,'gold')
 block('Inicio',0,.15,58,6,.3,5,'mint',True,'SpawnLocation')
 return list(objects)
def validate(parts):
 items={x['name']:x for x in parts}
 assert len(items)==len(parts) and len(parts)<=400
 assert all(min(o['size'])>0 and o['color'] in colors for o in parts)
 grid=set()
 for o in parts:
  if not o['solid']:continue
  x,y,z=o['pos'];w,h,d=o['size']
  if y+h/2==0:
   grid.update((u,v) for u in range(math.ceil(x-w/2),math.floor(x+w/2)+1) for v in range(math.ceil(z-d/2),math.floor(z+d/2)+1))
 def clear(x,z):
  if any((x+i,z+j) not in grid for i in (-2,0,2) for j in (-2,0,2)):return False
  for obj in blockers:
   (u,y,v),(w,h,d)=obj['pos'],obj['size']
   if abs(u-x)<w/2+2 and abs(v-z)<d/2+2:return False
  return True
 blockers=[o for o in parts if o['solid'] and o['pos'][1]+o['size'][1]/2>.5 and o['pos'][1]-o['size'][1]/2<6]
 for a,b in edges:
  bridge=items[a+'_'+b]
  assert bridge['solid'] and min(bridge['size'][0::2])>=8
 start=items['Inicio']['pos'][0],items['Inicio']['pos'][2]
 assert clear(*start)
 q=deque([start]);dist={start:0}
 while q:
  x,z=q.popleft()
  for u,v in ((x+1,z),(x-1,z),(x,z+1),(x,z-1)):
   if (u,v) not in dist and clear(u,v):dist[u,v]=dist[x,z]+1;q.append((u,v))
 result={}
 for k in targets:
  x,_,z=items['Bell'+k]['pos']
  result[k]=dist[x,z]
 return result
def export():
 parts=build()
 report=validate(parts)
 world={'$className':'Workspace'}
 for o in parts:
  col=colors[o['color']]
  props=dict(Anchored=True,Size=o['size'],Position=o['pos'],Color=[int(col[i:i+2],16)/255 for i in (0,2,4)],CanCollide=o['solid'],CanTouch=False,CanQuery=o['solid'],Material='Neon' if o['color']=='light' else 'SmoothPlastic')
  if o['kind']=='SpawnLocation':props.update(Neutral=True,Duration=0)
  world[o['name']]={'$className':o['kind'],'$properties':props}
 tree={'$className':'DataModel','Workspace':world,'Lighting':{'$className':'Lighting','$properties':{'ClockTime':15,'Brightness':2,'GlobalShadows':True}},'ServerScriptService':{'Port':{'$path':'Port.server.luau'},'Route':{'$path':'Route.luau'}}}
 (base/'default.project.json').write_text(json.dumps({'name':'PuertoNacar','tree':tree},indent=1),encoding='utf8')
 print(len(parts),'parts. Static grid distances from spawn',report)
if __name__=='__main__':export()
