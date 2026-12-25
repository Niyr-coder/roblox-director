"""Validate mesh-only deliverables in a clean Blender process, with no uploads."""
import bpy,sys,json,math
from pathlib import Path
folder=Path(sys.argv[sys.argv.index('--')+1])
source=json.loads((folder/'lumen.json').read_text(encoding='utf8'))
expected={x[0] for x in source['parts']}
results={}
for ext in ['glb','fbx']:
 bpy.ops.wm.read_factory_settings(use_empty=True)
 fn=getattr(bpy.ops.import_scene,'gltf' if ext=='glb' else 'fbx')
 fn(filepath=str(folder/('Lumen.'+ext)))
 meshes=[x for x in bpy.context.scene.objects if x.type=='MESH']
 assert {x.name for x in meshes}==expected
 triangles=0
 for x in meshes:
  x.data.calc_loop_triangles()
  triangles+=len(x.data.loop_triangles)
  assert x.data.uv_layers and x.data.materials
  assert all(math.isfinite(k) for v in x.data.vertices for k in v.co)
 assert not any(x.type in ['CAMERA','LIGHT'] for x in bpy.context.scene.objects)
 results[ext]={'triangles':triangles,'meshes':len(meshes)}
assert results['glb']==results['fbx']
print('LUMEN REIMPORT OK',results)
