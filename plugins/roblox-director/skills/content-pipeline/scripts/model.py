"""Run with Blender --background --factory-startup --python model.py -- OUTPUT_DIR"""
import bpy, math, json, sys
from pathlib import Path
from mathutils import Vector
out=Path(sys.argv[sys.argv.index('--')+1]).resolve()
out.mkdir(exist_ok=True,parents=True)
d=json.loads((Path(__file__).resolve().parents[1]/'assets/lumen.json').read_text(encoding='utf8'))
bpy.ops.wm.read_factory_settings(use_empty=True)
def rgb(s):
 return tuple(((int(s[i:i+2],16)/255+.055)/1.055)**2.4 for i in [0,2,4])+(1,)
mats={}
for k,v in d['materials'].items():
 m=bpy.data.materials.new(k)
 m.diffuse_color=rgb(v)
 m.use_nodes=True
 bs=m.node_tree.nodes.get("Principled BSDF")
 bs.inputs["Base Color"].default_value=rgb(v)
 bs.inputs["Roughness"].default_value=.35 if k in ('gold','ink') else .56
 if k=='cream':
  bs.inputs['Emission Color'].default_value=rgb('FFCE82')
  bs.inputs['Emission Strength'].default_value=.35
 mats[k]=m
bpy.ops.object.empty_add(type='PLAIN_AXES')
root=bpy.context.object
root.name='Lumen'
for name,x,y,z,w,h,l,c,angle,lod in d["parts"]:
 big=name in ['mask','shell','brow','chin']
 bpy.ops.mesh.primitive_uv_sphere_add(segments=20 if big else 12,ring_count=12 if big else 8,radius=1,location=(x,y,z))
 obj=bpy.context.object
 obj.name=name
 obj.scale=(w/2,h/2,l/2)
 bpy.ops.object.transform_apply(location=False,rotation=False,scale=True)
 obj.rotation_euler.y=math.radians(angle)
 obj.data.materials.append(mats[c])
 for poly in obj.data.polygons:poly.use_smooth=True
 obj.parent=root
bpy.ops.object.select_all(action='SELECT')
bpy.ops.export_scene.gltf(filepath=str(out/'Lumen.glb'),export_format='GLB',use_selection=True,export_animations=False)
bpy.ops.export_scene.fbx(filepath=str(out/'Lumen.fbx'),use_selection=True,add_leaf_bones=False,bake_anim=False,apply_unit_scale=True,axis_forward='-Z',axis_up='Y')
scene=bpy.context.scene
scene.render.engine='CYCLES'
scene.cycles.samples=12
scene.cycles.use_denoising=True
scene.render.resolution_x=900
scene.render.resolution_y=760
scene.render.resolution_percentage=100
scene.view_settings.view_transform='AgX'
scene.view_settings.look='AgX - Medium High Contrast'
scene.world=bpy.data.worlds.new('Aqua')
scene.world.color=(.12,.22,.32)
bpy.ops.mesh.primitive_plane_add(size=200,location=(0,0,-1.13))
floor=bpy.context.object
floor.name='Preview floor'
floor.data.materials.append(mats['deep'])
def aim(o,target):
 o.rotation_euler=(Vector(target)-o.location).to_track_quat('-Z','Y').to_euler()
for loc,power,col,size in [((-3,-4,6),780,(1,.87,.69),4),((3.5,-2,2),420,(.64,.88,1),3),((1,3,4),1150,(.33,1,.93),3)]:
 bpy.ops.object.light_add(type='AREA',location=loc)
 o=bpy.context.object
 o.data.energy=power
 o.data.color=col
 o.data.shape='DISK'
 o.data.size=size
 aim(o,(0,0,0))
bpy.ops.object.camera_add(location=(3.6,-9,2.9))
cam=bpy.context.object
cam.data.type='ORTHO'
cam.data.ortho_scale=4.05
aim(cam,(0,0,.28))
scene.camera=cam
bpy.ops.object.select_all(action='DESELECT')
for o in [root,*root.children]:o.select_set(True)
bpy.context.view_layer.objects.active=root
scene.render.filepath='//Lumen.png'
bpy.ops.wm.save_as_mainfile(filepath=str(out/'Lumen.blend'))
bpy.ops.render.render(write_still=True)
