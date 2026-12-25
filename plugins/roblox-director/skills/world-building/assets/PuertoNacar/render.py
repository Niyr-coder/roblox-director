"""Blender 5.2, run --background --factory-startup --python render.py -- OUT"""
import bpy,sys,math,runpy
from pathlib import Path
from mathutils import Vector
source=runpy.run_path(str(Path(__file__).with_name('map.py')))
out=Path(sys.argv[sys.argv.index('--')+1]).resolve()
out.mkdir(parents=True,exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)
scene=bpy.context.scene
scene.render.engine='CYCLES'
scene.cycles.samples=5
scene.cycles.use_denoising=True
scene.render.resolution_percentage=100
scene.render.resolution_x=1152
scene.render.resolution_y=760
scene.view_settings.view_transform='AgX'
scene.view_settings.look='AgX - Medium High Contrast'
scene.world=bpy.data.worlds.new('Sky')
scene.world.use_nodes=True
scene.world.node_tree.nodes.get("Background").inputs["Color"].default_value=(.53,.77,.97,1)
scene.world.node_tree.nodes.get("Background").inputs["Strength"].default_value=.68
mats={}
for name,hexcode in source['colors'].items():
 m=bpy.data.materials.new(name)
 m.diffuse_color=tuple((int(hexcode[i:i+2],16)/255)**2.2 for i in [0,2,4])+(1,)
 m.use_nodes=True
 bs=m.node_tree.nodes.get('Principled BSDF')
 bs.inputs['Base Color'].default_value=m.diffuse_color
 bs.inputs['Roughness'].default_value=.32 if name=='ocean' else .65
 if name=='light':
  bs.inputs['Emission Color'].default_value=m.diffuse_color
  bs.inputs['Emission Strength'].default_value=1.2
 mats[name]=m
bpy.ops.mesh.primitive_cube_add(size=1)
cube=bpy.context.object
for data in source['build']():
 x,y,z=data['pos'];w,h,d=data['size']
 obj=bpy.data.objects.new(data['name'],cube.data.copy())
 scene.collection.objects.link(obj)
 obj.location=(x,-z,y)
 obj.scale=(w,d,h)
 obj.data.materials.clear();obj.data.materials.append(mats[data['color']])
bpy.data.objects.remove(cube,do_unlink=True)
bpy.ops.object.light_add(type='SUN',location=(0,0,80))
sun=bpy.context.object
sun.rotation_euler=(.55,-.55,-.15)
sun.data.energy=3
sun.data.angle=.13
sun.data.color=(1,.89,.72)
bpy.ops.object.camera_add()
cam=bpy.context.object
scene.camera=cam
for name,pos,aim,scale in [('Puerto',(84,-195,143),(0,0,3),190),('Muelle',(0,-66,9),(0,0,10),0),('Jardin',(-58,-30,8),(-37,0,6),0)]:
 cam.location=pos
 cam.rotation_euler=(Vector(aim)-cam.location).to_track_quat('-Z','Y').to_euler()
 cam.data.clip_end=1000
 cam.data.type='ORTHO' if scale else 'PERSP'
 cam.data.ortho_scale=scale or 10
 cam.data.lens=27
 scene.render.filepath=str(out/(name+'.png'))
 bpy.ops.render.render(write_still=True)
