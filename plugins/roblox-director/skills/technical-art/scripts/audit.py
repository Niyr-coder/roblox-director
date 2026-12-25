"""Static GLB 2.0 budget checks. Python 3.10+. No external resource loading."""
from pathlib import Path
import struct, json, argparse, sys, hashlib, math
BASE=Path(__file__).resolve().parents[1]/'assets'
def require(test,msg):
    if not test: raise ValueError(msg)
def nat(n):
    require(type(n) is int and 0<=n<=2147483647,'expected nonnegative integer')
    return n
def inspect(path):
    require(path.stat().st_size<=64*1024**2,'file over local audit limit')
    b=path.read_bytes()
    require(struct.unpack_from('<4sII',b)==(b'glTF',2,len(b)),'GLB header')
    size,kind=struct.unpack_from('<I4s',b,12)
    require(kind==b'JSON' and size%4==0 and size<=8*1024**2,'JSON chunk')
    d=json.loads(b[20:20+size])
    length,kind=struct.unpack_from('<I4s',b,20+size)
    data=memoryview(b)[28+size:]
    require(kind==b'BIN\0' and len(data)==length and length%4==0,'binary chunk')
    require(d['asset']['version']=='2.0' and not any(d.get(k) for k in ('extensionsUsed','extensionsRequired','skins','animations')),'static core glTF only')
    buf,=d['buffers']
    end=nat(buf['byteLength'])
    require('uri' not in buf and 0<=length-end<=3,'single internal buffer')
    def view(i):
        v=d['bufferViews'][nat(i)]
        start=nat(v.get('byteOffset',0))
        stop=start+nat(v['byteLength'])
        require(v['buffer']==0 and stop<=end and 'byteStride' not in v,'buffer range or interleaved data')
        return data[start:stop]
    def read(i,form,types):
        a=d['accessors'][nat(i)]
        n=nat(a['count'])
        require(0<n<=2000000 and a['type']==form and a['componentType'] in types and 'sparse' not in a,'accessor format or count')
        fmt='<'+types[a['componentType']]
        off=nat(a.get('byteOffset',0))
        raw=view(a['bufferView'])[off:off+n*struct.calcsize(fmt)]
        require(len(raw)==n*struct.calcsize(fmt),'accessor overflow')
        return n,struct.iter_unpack(fmt,raw)
    pixels=0
    for im in d.get('images',[]):
        raw=view(im['bufferView'])
        require('uri' not in im and im['mimeType']=='image/png' and raw[:8]==b'\x89PNG\r\n\x1a\n' and raw[12:16]==b'IHDR','embedded PNG only')
        w,h=struct.unpack_from('>II',raw,16)
        require(w*h>0,'empty image')
        pixels+=w*h
    meshes=[]
    for mesh in d['meshes']:
        count=0
        for p in mesh['primitives']:
            require(p.get('mode',4)==4 and not p.get('targets'),'static triangle lists only')
            attrs=p['attributes']
            n,positions=read(attrs['POSITION'],'VEC3',{5126:'fff'})
            require(all(math.isfinite(v) for row in positions for v in row),'nonfinite vertex')
            mat=d['materials'][nat(p['material'])]
            tex=mat.get('pbrMetallicRoughness',{}).get('baseColorTexture')
            if tex is not None:
                image=d['textures'][nat(tex['index'])]['source']
                require(nat(image)<len(d['images']),'missing texture')
                uv,coords=read(attrs['TEXCOORD_'+str(nat(tex.get('texCoord',0)))],'VEC2',{5126:'ff'})
                require(uv==n and all(math.isfinite(v) for row in coords for v in row),'UV')
            if 'indices' in p:
                ix,values=read(p['indices'],'SCALAR',{5121:'B',5123:'H',5125:'I'})
                require(all(v<n for v, in values),'index outside mesh')
            else: ix=n
            require(ix%3==0,'incomplete triangles')
            count+=ix//3
        require(count>0,'empty mesh')
        meshes.append((count,len(mesh['primitives'])))
    todo=list(d['scenes'][nat(d.get('scene',0))]['nodes'])
    seen=set()
    tris=instances=prims=0
    while todo:
        i=nat(todo.pop())
        require(i not in seen,'cycle or duplicate node')
        seen.add(i)
        node=d['nodes'][i]
        todo.extend(node.get('children',[]))
        if 'mesh' in node:
            t,p=meshes[nat(node['mesh'])]
            tris+=t
            prims+=p
            instances+=1
    require(instances>0,'no visible mesh')
    return dict(triangles=tris,instances=instances,primitives=prims,materials=len(d['materials']),pixels=pixels,bytes=len(b),sha256=hashlib.sha256(b).hexdigest())
def audit(plan):
    cfg=json.loads(plan.read_text(encoding='utf-8-sig'))
    rows={}
    violations=[]
    for name,budget in cfg['models'].items():
        path=(plan.parent/budget['file']).resolve()
        require(path.is_relative_to(plan.parent.resolve()) and path.suffix.lower()=='.glb','path outside plan or invalid extension')
        row=rows[name]=inspect(path)
        for k in ('triangles','instances','primitives','materials','pixels','bytes'):
            if row[k]>nat(budget[k]): violations.append(name+'.'+k)
    require(rows and cfg['scenes'],'empty plan')
    totals={}
    for label,scene in cfg['scenes'].items():
        require(set(scene['copies'])==set(rows),'declare all variants, including zero copies')
        value=sum(rows[k]['triangles']*nat(n) for k,n in scene['copies'].items())
        require(value>0,'empty scenario')
        totals[label]=value
        if value>nat(scene['maxTriangles']):violations.append(label+'.total')
    return dict(models=rows,sceneTriangles=totals,violations=violations,studio='pending')
if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('plan',type=Path,nargs='?',default=BASE/'budget.json')
    try:
        result=audit(parser.parse_args().plan)
        print(json.dumps(result,indent=2))
        sys.exit(int(bool(result['violations'])))
    except (OSError,ValueError,KeyError,IndexError,TypeError,AttributeError,struct.error,RecursionError) as e:
        print('Invalid or unsupported input:',e,file=sys.stderr)
        sys.exit(2)
