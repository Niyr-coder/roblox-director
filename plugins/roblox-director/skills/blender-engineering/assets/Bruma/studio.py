# Studio lighting for inspection only. Executed by build.py after export.
scene.render.engine='CYCLES'
scene.cycles.samples=6
scene.cycles.use_denoising=True
scene.render.resolution_x=640
scene.render.resolution_y=580
scene.render.resolution_percentage=100
scene.world=bpy.data.worlds.new('Sky')
scene.world.use_nodes=True
scene.world.node_tree.nodes.get('Background').inputs['Color'].default_value=(.43,.56,.76,1)
scene.view_settings.view_transform='AgX'
scene.view_settings.look='AgX - Medium High Contrast'
def look(o,target):
 o.rotation_euler=(Vector(target)-o.location).to_track_quat('-Z','Y').to_euler()
bpy.ops.mesh.primitive_plane_add(size=200,location=(0,0,-.003))
floor=bpy.data.materials.new('Backdrop')
floor.use_nodes=True
floor.node_tree.nodes.get('Principled BSDF').inputs['Base Color'].default_value=(.038,.1,.15,1)
bpy.context.object.data.materials.append(floor)
for loc,power,col in [((-3,-4,6),510,(1,.86,.72)),((4,-2,2.7),270,(.68,.83,1)),((1,3,4.6),650,(.53,.92,1))]:
 bpy.ops.object.light_add(type='AREA',location=loc)
 lamp=bpy.context.object
 lamp.data.energy=power;lamp.data.color=col;lamp.data.size=3.8
 look(lamp,(0,0,1))
bpy.ops.object.camera_add()
cam=bpy.context.object;scene.camera=cam;cam.data.type='ORTHO';cam.data.ortho_scale=3.88
for name,xyz,frame in [('Bruma',(5,-7,3.25),1),('Frente',(0,-8,1.35),1),('Perfil',(8,0,1.35),1),('Dorso',(-4,7,3),1),('GiroA',(5,-7,3.25),13),('GiroB',(5,-7,3.25),37),('LOD',(5,-7,3.25),1)]:
 if name=='LOD':
  obj.hide_render=True
  design(True)
  meshobj('Far')
 scene.frame_set(frame)
 cam.location=xyz;look(cam,(.06,.14,1.24))
 scene.render.filepath=str(out/(name+'.png'))
 bpy.ops.render.render(write_still=True)
