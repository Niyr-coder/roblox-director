"""Reimport both transfer formats. No Studio or network access."""
import bpy,math,json,sys
from pathlib import Path
out=Path(sys.argv[sys.argv.index('--')+1]).resolve()
expected={'Root':None,'Torso':'Root','Head':'Torso','TailA':'Torso','TailB':'TailA','TailC':'TailB'}
result={}
for name in ('Cerca','Lejos'):
 for ext in ('glb','fbx'):
  f=out/(name+'.'+ext)
  bpy.ops.wm.read_factory_settings(use_empty=True)
  reader=bpy.ops.import_scene.gltf if ext=='glb' else bpy.ops.import_scene.fbx
  reader(filepath=str(f),**({'disable_bone_shape':True} if ext=='glb' else {}))
  scene=bpy.context.scene
  print('RESULT',f.name,[(o.name,o.type) for o in scene.objects],flush=True)
  obj,=[o for o in scene.objects if o.type=='MESH']
  rig,=[o for o in scene.objects if o.type=='ARMATURE']
  bones={b.name:b.parent.name if b.parent else None for b in rig.data.bones}
  assert bones==expected,bones
  assert rig.data.bones['Root'].head_local.length<1e-5
  assert len(obj.data.materials)==1 and obj.data.uv_layers
  assert any(mod.type=='ARMATURE' and mod.object==rig for mod in obj.modifiers)
  tri=len(obj.data.loop_triangles)
  assert tri==json.loads((out/'build.json').read_text())[name]['triangles']
  assert tri<=(1200 if name=='Cerca' else 600)
  limit=0
  for v in obj.data.vertices:
   weights={obj.vertex_groups[g.group].name:g.weight for g in v.groups if g.weight>0}
   assert 'Root' not in weights and 0<len(weights)<=4 and abs(sum(weights.values())-1)<.001,weights
   limit=max(limit,len(weights))
  assert rig.animation_data and rig.animation_data.action
  first,last=rig.animation_data.action.frame_range
  assert last>first
  def positions(t):
   scene.frame_set(round(first+(last-first)*t))
   temp=obj.evaluated_get(bpy.context.evaluated_depsgraph_get())
   return [temp.matrix_world@v.co for v in temp.data.vertices]
  def movement(a,b):return max((x-y).length for x,y in zip(a,b))
  a=positions(0);b=positions(.25);c=positions(.75);d=positions(1)
  assert all(math.isfinite(val) for pose in [a,b,c,d] for v in pose for val in v)
  assert movement(b,c)>.1 and movement(a,d)<.005,(movement(b,c),movement(a,d))
  result[f.name]=dict(triangles=tri,bones=len(bones),maxWeights=limit,loopGap=round(movement(a,d),6),swing=round(movement(b,c),4),span=[round(max(v[i] for v in a)-min(v[i] for v in a),4) for i in range(3)])
  print('CHECK',f.name,result[f.name],flush=True)
(out/'inspection.json').write_text(json.dumps(result,indent=2))
print('ALL OK')


