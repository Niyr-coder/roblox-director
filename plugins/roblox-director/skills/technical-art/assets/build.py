import bpy,sys,json,struct
from pathlib import Path
out=Path(__file__).resolve().parent
src=(out/'model.py').read_text(encoding='utf8')
d=json.loads((out/'lumen.json').read_text(encoding='utf8'))
original=d['parts']
def quality(n):
 if tier=='Original':return (20,12) if big else (12,8)
 if tier=='Far':
  if n=='shell':return 10,5
  if n in ('mask','chin','brow'):return 10,5
  if n=='beacon':return 8,4
  return 6,3
 if n in ('shell','mask'):return 12,6
 if big:return 12,6
 if n.startswith(('eye','socket','beacon')):return 8,4
 if n.startswith(('tail','fin')):return 6,4
 return 5,3
def validate(path):
 raw=path.read_bytes()
 j=json.loads(raw[20:20+struct.unpack_from('<I',raw,12)[0]])
 assert len(j['meshes'])==len(j['materials'])==len(j['images'])==1
 ps=j['meshes'][0]['primitives']
 assert len(ps)==1 and 'TEXCOORD_0' in ps[0]['attributes']
 return j['accessors'][ps[0]['indices']]['count']//3
import math
from mathutils import Vector
results={}
for tier in ('Original','Near','Far'):
 d['parts']=[p for p in original if tier!='Far' or p[-1] or p[0].startswith(('lure','tail','shine','brow'))]
 code=src[src.index('bpy.ops.wm.read_factory'):src.index("bpy.ops.object.select_all(action='SELECT')")]
 exec(code.replace('segments=20 if big else 12,ring_count=12 if big else 8','segments=quality(name)[0],ring_count=quality(name)[1]'))
 if tier!='Original':
  img=bpy.data.images.new('Palette',128,128,alpha=False)
  colors=[tuple(int(v[i:i+2],16)/255 for i in (0,2,4))+(1,) for v in d['materials'].values()]
  img.pixels=[v for y in range(128) for x in range(128) for v in colors[min(8,y//32*4+x//32)]]
  img.filepath_raw=str(out/'Palette.png')
  img.file_format='PNG'
  img.save()
  img.pack()
  mat=bpy.data.materials.new('LumenPalette')
  mat.use_nodes=True
  mat.use_backface_culling=True
  nt=mat.node_tree
  tex=nt.nodes.new('ShaderNodeTexImage')
  tex.image=img
  nt.links.new(tex.outputs['Color'],nt.nodes.get('Principled BSDF').inputs['Base Color'])
  bpy.ops.object.select_all(action='DESELECT')
  for o in list(root.children):
   i=list(mats).index(o.data.materials[0].name)
   for uv in o.data.uv_layers.active.data:
    uv.uv=((i%4+.3+.4*uv.uv.x)/4,(i//4+.3+.4*uv.uv.y)/4)
   o.data.materials[0]=mat
   o.select_set(True)
  bpy.context.view_layer.objects.active=bpy.data.objects['shell']
  bpy.ops.object.join()
  bpy.context.object.name='Lumen'+tier
  path=out/(tier+'.glb')
  bpy.ops.export_scene.gltf(filepath=str(path),export_format='GLB',use_selection=True,export_animations=False)
  results[tier]=validate(path)
 else:results[tier]=sum(len(o.data.loop_triangles) for o in root.children)
 exec(src[src.index('scene=bpy.context.scene'):src.index("scene.render.filepath=")])
 scene.render.resolution_x=216
 scene.render.resolution_y=182
 scene.render.filepath=str(out/(tier+'.png'))
 bpy.ops.render.render(write_still=True)
for tier in ('Near','Far'):
 bpy.ops.wm.read_factory_settings(use_empty=True)
 bpy.ops.import_scene.gltf(filepath=str(out/(tier+'.glb')))
 meshes=[o for o in bpy.context.scene.objects if o.type=='MESH']
 assert len(meshes)==1 and len(meshes[0].data.loop_triangles)==results[tier]
 assert meshes[0].data.uv_layers and len(meshes[0].data.materials)==1
print('VERIFIED',results)
(out/'counts.json').write_text(json.dumps(results))



