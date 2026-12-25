"""Run in a fresh Blender 5.2 process. Renders two independent motion studies from Bruma."""
import bpy,sys,math,random
from pathlib import Path
from mathutils import Vector
from math import sin,cos,pi,exp
args=sys.argv[sys.argv.index('--')+1:]
out=Path(args[0]).resolve()
out.mkdir(exist_ok=True,parents=True)
mode=args[1]
assert mode in ('jump','trot')
base=Path(__file__).resolve().parents[3]/'blender-engineering/assets/Bruma/model/Bruma.blend'
bpy.ops.wm.open_mainfile(filepath=str(base))
scene=bpy.context.scene
rig=bpy.data.objects['BrumaRig']
obj=bpy.data.objects['Cerca']
rig.animation_data_clear()
scene.render.engine='CYCLES'
scene.cycles.samples=4
scene.cycles.use_denoising=True
scene.render.resolution_percentage=100
scene.render.resolution_x=864
scene.render.resolution_y=540
scene.render.fps=24
scene.world=bpy.data.worlds.new('Sky')
scene.world.use_nodes=True
scene.world.node_tree.nodes.get('Background').inputs['Color'].default_value=(.21,.32,.56,1)
scene.view_settings.view_transform='AgX'
scene.view_settings.look='AgX - Medium High Contrast'
def material(c,glow=0):
 m=bpy.data.materials.new('Stage')
 m.use_nodes=True
 bs=m.node_tree.nodes.get('Principled BSDF')
 bs.inputs['Base Color'].default_value=(*c,1)
 bs.inputs['Emission Color'].default_value=(*c,1)
 bs.inputs['Emission Strength'].default_value=glow
 return m
dark=material((.025,.065,.117))
teal=material((.035,.21,.26))
gold=material((1,.46,.056),1.8)
ivory=material((1,.89,.42),2)
aqua=material((.095,.9,.77),1.2)
def look(o,target):
 o.rotation_euler=(Vector(target)-o.location).to_track_quat('-Z','Y').to_euler()
def paint(m):
 o=bpy.context.object;o.data.materials.append(m);return o
bpy.ops.mesh.primitive_plane_add(size=200,location=(0,0,-.17))
paint(dark)
bpy.ops.mesh.primitive_cylinder_add(vertices=64,radius=2.17,depth=.17,location=(0,0,-.086))
paint(teal)
def ring(r,m):
 bpy.ops.mesh.primitive_torus_add(major_radius=r,minor_radius=.018,major_segments=64,minor_segments=6,location=(0,0,.008))
 return paint(m)
ring(2.05,aqua)
ring(1.97,dark)
for loc,power,col in [((-3,-4,6),600,(1,.84,.65)),((4,-2,2.7),300,(.68,.83,1)),((1,3,4.6),780,(.53,.92,1))]:
 bpy.ops.object.light_add(type='AREA',location=loc)
 lamp=bpy.context.object
 lamp.data.energy=power;lamp.data.color=col;lamp.data.size=3.8
 look(lamp,(0,0,1))
bpy.ops.object.camera_add()
cam=bpy.context.object;scene.camera=cam;cam.data.type='ORTHO'
cam.data.ortho_scale=6.18 if mode=='jump' else 5.6
def pose(head,tail,t):
 for i,key in enumerate(['Head','TailA','TailB','TailC']):
  b=rig.pose.bones[key];b.rotation_mode='XYZ'
  if i==0:b.rotation_euler=(head,.12*sin(t),-.07*sin(t))
  else:b.rotation_euler=(.055*sin(t-.36*i),0,tail*sin(t-.44*i))
def jump(f):
 t=f/24
 u=max(0,min(1,(f-14)/20))
 air=4*u*(1-u)
 push=sin(pi*(f-5)/9)**2 if 5<=f<=14 else 0
 settle=sin((f-34)*.55)*exp(-.19*(f-34)) if f>=34 else 0
 z=1-.17*push+.065*air-.225*settle
 rig.scale=(1/math.sqrt(z),1/math.sqrt(z),z)
 rig.location.z=.83*air
 angle=.58+.29*sin(2*pi*f/96)
 cam.location=(8*sin(angle),-8*cos(angle),3.5)
 look(cam,(.03,.15,1.32+.31*air))
 pose(-.16*push+.14*air-.23*settle,.18,pi*t-.65*air)
 for j,o in enumerate(waves):
  v=(f-34-j*3)/15
  o.hide_render=not 0<=v<1
  o.scale=(.32+1.95*max(v,0)**.65,)*2+(max(.01,1-v)*2,)
 for o,a,r,vz,delay,size in sparks:
  dt=(f-34-delay)/24
  h=.08+vz*dt-5.4*dt**2
  o.hide_render=dt<0 or h<.06
  o.location=((.58+r*dt)*cos(a),(.58+r*dt)*sin(a),h)
  s=size*min(1,max(.001,h*2))
  o.scale=(s,s,s*2.25)
  o.rotation_euler=(dt*5,a+dt*3,dt*4)
 for i,star in enumerate(stars):
  dt=(f-42-4*i)/24
  star.hide_render=not 0<=dt<1.36
  star.location=(-1.22+1.18*i,-.45,2.1+.83*(1-exp(-6*max(0,dt)))+.2*(i==1)+.06*sin(dt*6))
  size=.175*max(.001,min(1,dt*8,(1.36-dt)*6))
  star.scale=(size,size,size*1.45)
  star.rotation_euler.z=dt*4
def trot(f):
 # The second through fifth connected shells are the four feet of Bruma.
 t=2*pi*f/24
 cam.location=(8,-2.8,2.7);look(cam,(0,.14,1.13))
 lift=.045*(1+cos(2*t))
 rig.location.z=lift
 pose(.07*cos(2*t-.7),.14,t)
 for foot,points in enumerate(legs):
  u=(f/24+(.5 if foot in (1,2) else 0))%1
  q=max(0,2*u-1)
  stride=-.18+.72*u if u<=.5 else .18*cos(pi*q)
  height=.19*sin(pi*q)**2
  for v,co in points:
   factor=min(1,max(0,(.54-co.z)/.37))
   v.co=co+Vector((0,stride*factor,(height-lift)*factor))
 obj.data.update()
 for i,tile in enumerate(tiles):tile.location.y=((i*.72+.03*f+2.16)%4.32)-2.16
if mode=='jump':
 waves=[ring(1,ivory),ring(1,aqua)]
 rng=random.Random(22);sparks=[];stars=[]
 for i in range(28):
  bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=1,radius=1)
  sparks.append((paint([gold,aqua,ivory][i%3]),2*pi*i/28,rng.uniform(1.3,2.6),rng.uniform(3.2,6.2),rng.randrange(4),rng.uniform(.032,.075)))
 for i in range(3):
  bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=1,radius=1)
  stars.append(paint(gold))
else:
 legs=[];tiles=[]
 for i in range(4):
  pts=[(v,v.co.copy()) for v in list(obj.data.vertices)[48+24*i:72+24*i]]
  assert len(pts)==24 and max(co.z for v,co in pts)<.56 and min(co.z for v,co in pts)==0
  legs.append(pts)
 for i in range(6):
  bpy.ops.mesh.primitive_cube_add(size=1,location=(1.1,0,.015))
  tile=paint(ivory);tile.scale=(.16,.035,.025);tiles.append(tile)
for f in range(96 if mode=='jump' else 24):
 fn=out/(mode+'%03d.png'%f)
 if fn.exists():continue
 scene.frame_set(1)
 (jump if mode=='jump' else trot)(f)
 scene.render.filepath=str(fn)
 bpy.ops.render.render(write_still=True)
print('FINISHED',mode)
