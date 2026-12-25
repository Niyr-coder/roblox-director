"""Read-only PNG screenshot comparison, no generated images. pip install Pillow."""
import argparse,json,math
from PIL import Image
def metrics(a,b,tolerance):
    if len(a)!=len(b) or not a or not 0<=tolerance<=255:raise ValueError("invalid comparison")
    changed=0
    peak=0
    for x,y in zip(a,b):
        d=max(abs(m-n) for m,n in zip(x,y))
        peak=max(peak,d)
        changed+=int(d>tolerance)
    return dict(changed=changed,total=len(a),fraction=changed/len(a),peak=peak)
def read(path):
    with Image.open(path) as img:
        if img.format!="PNG" or img.mode not in ("RGB","RGBA") or img.width*img.height>20000000:raise ValueError("expected PNG RGB/RGBA <=20MP")
        return img.size,img.mode,img.tobytes()
def compare(f,g,tolerance):
    size,mode,a=read(f)
    s,m,b=read(g)
    if size!=s or mode!=m:raise ValueError("dimension or mode mismatch")
    n=len(mode)
    if not 0<=tolerance<=255:raise ValueError("tolerance out of range")
    diffs=[metrics([a[i:i+n] for i in range(start,min(start+4096*n,len(a)),n)],[b[i:i+n] for i in range(start,min(start+4096*n,len(b)),n)],tolerance) for start in range(0,len(a),4096*n)]
    return dict(changed=sum(d["changed"] for d in diffs),total=len(a)//n,peak=max(d["peak"] for d in diffs),fraction=sum(d["changed"] for d in diffs)/(len(a)//n))
if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("files",nargs="*")
    p.add_argument("--tolerance",type=int,default=0)
    p.add_argument("--fraction",type=float,default=0)
    p.add_argument("--test",action="store_true")
    a=p.parse_args()
    if a.test:
        assert metrics([(1,2,3),(5,6,7)],[(1,2,4),(5,6,9)],1)["fraction"]==.5
        assert metrics([(0,0,0,1)],[(0,0,0,255)],0)["peak"]==254
        print("Synthetic channel, alpha and threshold tests OK")
    else:
        if len(a.files)!=2 or not 0<=a.fraction<=1:p.error("base.png candidate.png and fraction in [0,1]")
        result=compare(*a.files,a.tolerance)
        print(json.dumps(result))
        raise SystemExit(int(result["fraction"]>a.fraction))
