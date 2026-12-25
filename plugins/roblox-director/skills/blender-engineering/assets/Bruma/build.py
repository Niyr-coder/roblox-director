"""Bruma, an original skinned courier fox. Blender 5.2.2. Run only in a new process."""
import bpy,bmesh,math,sys,json,struct
from pathlib import Path
from mathutils import Vector
from math import sin,cos,pi
out=Path(sys.argv[sys.argv.index('--')+1]).resolve()
out.mkdir(parents=True,exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.context.preferences.filepaths.save_version=0
scene=bpy.context.scene
scene.render.fps=24
scene.frame_start=1
scene.frame_end=49
palette=['527CAA','FDF3D9','15243D','FF9774','E34F30','FFBE47','FFFFFF','293E66','93CED7','925138','E37A45','67382B']
image=bpy.data.images.new('BrumaPalette',128,128,alpha=False)
colors=[tuple(int(s[i:i+2],16)/255 for i in (0,2,4))+(1,) for s in palette]
image.pixels=[v for y in range(128) for x in range(128) for v in colors[min(11,y//32*4+x//32)]]
image.filepath_raw=str(out/'Palette.png')
image.file_format='PNG'
image.save()
image.pack()
mat=bpy.data.materials.new('Niebla')
mat.use_nodes=True
mat.use_backface_culling=True
nt=mat.node_tree
tex=nt.nodes.new('ShaderNodeTexImage')
tex.image=image
bs=nt.nodes.get('Principled BSDF')
bs.inputs['Roughness'].default_value=.64
nt.links.new(tex.outputs['Color'],bs.inputs['Base Color'])
# Rings along Z or Y. Each shell is closed independently. Shared palette cells.
V=[];F=[];W=[];C=[];counts={}
def shell(tag,rings,n,colors,bone='Torso',axis='Z',smooth=True):
 start=len(V)
 for j,r in enumerate(rings):
  x,y,z,w,d=r[:5]
  for i in range(n):
   t=2*pi*i/n
   V.append((x+w*sin(t),y-d*cos(t),z) if axis=='Z' else (x+w*sin(t),y,z+d*cos(t)))
   W.append(r[5] if len(r)>5 else {bone:1})
 def face(ids,idx):
  if len(ids)>4:
   for k in range(1,len(ids)-1):face([ids[0],ids[k],ids[k+1]],idx)
   return
  F.append(tuple(ids))
  C.append((colors if isinstance(colors,int) else colors[idx],smooth))
 face(range(start+n-1,start-1,-1),0)
 for j in range(len(rings)-1):
  for i in range(n):
   a=start+j*n+i;b=start+j*n+(i+1)%n
   face((a,b,b+n,a+n),j)
 end=len(V)
 face(range(end-n,end),-1)
 counts[tag]=counts.get(tag,0)+2*(end-start)-4
def oval(tag,x,y,z,w,d,h,c,bone='Head',n=8):
 shell(tag,[(x,y,z+h*t,w*r,d*r) for t,r in [(-.91,.48),(0,1),(.91,.48)]],n,c,bone)
def design(far):
 V.clear();F.clear();W.clear();C.clear();counts.clear()
 head='Head'
 n=8 if far else 12
 shell('body',[(0,.13,.25,.37,.49),(0,.15,.54,.56,.72),(0,.12,.88,.5,.67),(0,-.04,1.13,.38,.4)],n,[7,0,0])
 for k in (-1,1):
  for y in (-.32,.55):
   x=k*(.32 if y<0 else .35)
   shell('feet',[(x,y-.05,0,.16,.2),(x,y-.06,.17,.19,.24),(x,y,.34,.16,.17),(x,y,.54,.18,.18)] if not far else [(x,y,0,.15,.19),(x,y,.22,.2,.23),(x,y,.52,.15,.18)],5 if far else 6,[1,7,7])
 shell('ruff',[(0,-.22,.81,.38,.4),(0,-.22,.94,.57,.56),(0,-.21,1.11,.53,.52)],n,4)
 shell('face',[(0,-.29,1.02,.37,.38),(0,-.31,1.2,.73,.59),(0,-.29,1.43,.88,.72),(0,-.22,1.79,.76,.67),(0,-.15,2.03,.55,.43),(0,-.15,2.1,.26,.22)],n,[1,1,0,0,0],head)
 for k in (-1,1):
  shell('ears',[(k*.48,-.15,1.78,.34,.29),(k*.56,-.14,2.08,.27,.2),(k*.69,-.12,2.45,.13,.11),(k*.71,-.11,2.58,.047,.038)],5 if far else 7,[0,0,7],head)
  if not far:
   shell('ears',[(k*.535,-.342,1.98,.175,.06),(k*.605,-.327,2.18,.115,.052),(k*.68,-.245,2.39,.024,.026)],5,3,head)
  oval('eyes',k*.347,-.917,1.549,.102,.078,.145,2,n=5 if far else 8)
  if not far:
   oval('gleam',k*.347-.021,-.985,1.6,.034,.027,.04,6,n=5)
   oval('blush',k*.535,-.806,1.406,.086,.061,.04,3,n=5)
   oval('brow',k*.34,-.802,1.78,.091,.055,.038,1,n=5)
 shell('snout',[(0,-1.225,1.36,.085,.065),(0,-1.04,1.32,.247,.138),(0,-.83,1.3,.386,.204)],6 if far else 8,1,head,'Y')
 oval('nose',0,-1.21,1.397,.11,.077,.077,2,n=6)
 if not far:
  oval('clasp',0,-.79,.934,.118,.06,.118,5,'Torso',6)
  shell('satchel',[(.51,.26,.42,.11,.22),(.52,.26,.53,.15,.285),(.52,.26,.83,.15,.285),(.51,.26,.91,.125,.245)],6,[11,9,10],smooth=False)
  oval('clasp',.68,.26,.714,.032,.052,.06,5,'Torso',5)
 tail=[(0,.61,.59,.16,.15,{'TailA':1}),(.11,.94,.67,.25,.245,{'TailA':.75,'TailB':.25}),(.26,1.17,.89,.326,.285,{'TailA':.25,'TailB':.75}),(.41,1.34,1.18,.34,.291,{'TailB':1}),(.5,1.5,1.46,.29,.24,{'TailB':.45,'TailC':.55}),(.56,1.62,1.68,.20,.18,{'TailC':1}),(.59,1.74,1.94,.037,.04,{'TailC':1})]
 shell('tail',tail,6 if far else 9,[7,0,0,0,1,1],axis='Y')
def meshobj(name):
 me=bpy.data.meshes.new(name)
 me.from_pydata(V,[],F)
 me.update()
 assert not me.validate()
 bm=bmesh.new()
 bm.from_mesh(me)
 bmesh.ops.recalc_face_normals(bm,faces=list(bm.faces))
 assert all(e.is_manifold for e in bm.edges)
 bm.to_mesh(me);bm.free()
 obj=bpy.data.objects.new(name,me)
 scene.collection.objects.link(obj)
 me.materials.append(mat)
 uv=me.uv_layers.new()
 for poly,(c,smooth) in zip(me.polygons,C):
  poly.use_smooth=smooth
  for j,index in enumerate(poly.loop_indices):
   t=2*pi*j/len(poly.loop_indices)
   uv.data[index].uv=((c%4+.5+.22*cos(t))/4,(c//4+.5+.22*sin(t))/4)
 for bone in bones:
  group=obj.vertex_groups.new(name=bone)
  for i,weights in enumerate(W):
   if bone in weights:group.add([i],weights[bone],'REPLACE')
 obj.parent=rig
 obj.modifiers.new('Skin','ARMATURE').object=rig
 return obj
bones={'Root':((0,0,0),(0,0,.15),None),'Torso':((0,0,.15),(0,0,.96),'Root'),'Head':((0,-.17,.99),(0,-.17,1.85),'Torso'),'TailA':((0,.61,.59),(.20,1.08,.78),'Torso'),'TailB':((.20,1.08,.78),(.47,1.45,1.36),'TailA'),'TailC':((.47,1.45,1.36),(.59,1.74,1.94),'TailB')}
arm=bpy.data.armatures.new('BrumaRig')
rig=bpy.data.objects.new('BrumaRig',arm)
scene.collection.objects.link(rig)
bpy.context.view_layer.objects.active=rig
rig.select_set(True)
bpy.ops.object.mode_set(mode='EDIT')
for key,(a,b,parent) in bones.items():
 bone=arm.edit_bones.new(key);bone.head=a;bone.tail=b
 if parent:bone.parent=arm.edit_bones[parent]
bpy.ops.object.mode_set(mode='POSE')
for key,angle in [('TailA',10),('TailB',13),('TailC',11),('Head',6)]:
 pb=rig.pose.bones[key];pb.rotation_mode='XYZ'
 for f in (1,7,13,19,25,31,37,43,49):
  phase=(f-1)*pi/24
  pb.rotation_euler=(0,0,math.radians(angle)*sin(phase)) if key!='Head' else (0,math.radians(angle)*sin(phase),0)
  pb.keyframe_insert('rotation_euler',frame=f)
bpy.ops.object.mode_set(mode='OBJECT')
rig.animation_data.action.name='Bruma_Idle'
def select(obj):
 bpy.ops.object.select_all(action='DESELECT')
 obj.select_set(True);rig.select_set(True)
 bpy.context.view_layer.objects.active=rig
report={}
for far in (True,False):
 scene.frame_set(1)
 name='Lejos' if far else 'Cerca'
 design(far)
 obj=meshobj(name)
 select(obj)
 t=len(obj.data.loop_triangles)
 assert t==sum(counts.values())
 report[name]={'triangles':t,'byGroup':dict(counts)}
 print(name,t,flush=True)
 bpy.ops.export_scene.gltf(filepath=str(out/(name+'.glb')),export_format='GLB',use_selection=True,export_animations=True,export_animation_mode='ACTIVE_ACTIONS',export_force_sampling=True)
 bpy.ops.export_scene.fbx(filepath=str(out/(name+'.fbx')),use_selection=True,add_leaf_bones=False,bake_anim=True,bake_anim_use_all_actions=False,bake_anim_use_nla_strips=False,axis_forward='-Z',axis_up='Y',path_mode='COPY',embed_textures=True)
 if far:bpy.data.objects.remove(obj,do_unlink=True)
scene.frame_set(1)
rig.show_in_front=True
bpy.ops.wm.save_as_mainfile(filepath=str(out/'Bruma.blend'))
(out/'build.json').write_text(json.dumps(report,indent=2))
exec((Path(__file__).with_name('studio.py')).read_text(encoding='utf8'))
