"""Make wire and weight illustrations in a disposable Blender process."""
import bpy,sys
from pathlib import Path
from mathutils import Vector
out=Path(sys.argv[sys.argv.index('--')+1]).resolve()
bpy.ops.wm.open_mainfile(filepath=str(out/'Bruma.blend'))
scene=bpy.context.scene
obj=bpy.data.objects['Cerca']
scene.render.engine='CYCLES'
scene.cycles.samples=3
scene.cycles.use_denoising=True
scene.render.resolution_x=640
scene.render.resolution_y=580
scene.render.resolution_percentage=100
scene.world=bpy.data.worlds.new('Night')
scene.world.use_nodes=True
scene.world.node_tree.nodes.get('Background').inputs['Color'].default_value=(.015,.03,.06,1)
bpy.ops.object.camera_add(location=(6,-5,3.6))
cam=bpy.context.object;scene.camera=cam;cam.data.type='ORTHO';cam.data.ortho_scale=3.9
def look():
 cam.rotation_euler=(Vector((0,.15,1.25))-cam.location).to_track_quat('-Z','Y').to_euler()
look()
mat=bpy.data.materials.new('Analysis')
mat.use_nodes=True
obj.data.materials[0]=mat
nt=mat.node_tree
wire=nt.nodes.new('ShaderNodeWireframe')
wire.inputs[0].default_value=.006
mix=nt.nodes.new('ShaderNodeMixRGB')
mix.inputs[1].default_value=(.02,.075,.12,1)
mix.inputs[2].default_value=(.36,1,.88,1)
em=nt.nodes.new('ShaderNodeEmission')
nt.links.new(wire.outputs[0],mix.inputs[0])
nt.links.new(mix.outputs[0],em.inputs[0])
nt.links.new(em.outputs[0],nt.nodes.get('Material Output').inputs[0])
scene.render.filepath=str(out/'Malla.png')
bpy.ops.render.render(write_still=True)
cam.location=(8,0,1.35);look()
palette={'Head':(.23,.52,1,1),'Torso':(.13,.24,.41,1),'TailA':(1,.075,.05,1),'TailB':(1,.77,.02,1),'TailC':(.03,1,.5,1)}
attr=obj.data.color_attributes.new(name='Weights',type='FLOAT_COLOR',domain='POINT')
for v in obj.data.vertices:
 attr.data[v.index].color=tuple(sum(g.weight*palette[obj.vertex_groups[g.group].name][i] for g in v.groups if g.weight>0) for i in range(4))
node=nt.nodes.new('ShaderNodeVertexColor')
node.layer_name='Weights'
nt.links.new(node.outputs[0],em.inputs[0])
scene.render.filepath=str(out/'Pesos.png')
bpy.ops.render.render(write_still=True)
