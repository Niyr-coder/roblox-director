"""Read-only PNG atlas inspection. Coordinates in source pixels from top left."""
import json
import sys
from PIL import Image

def inspect(im, cfg):
    for key in ("width","height","columns","rows","margin","gap","frames"):
        v = cfg[key]
        if type(v) is not int or v < (0 if key in ("margin","gap") else 1):
            raise ValueError(key)
    w,h,c,r,m,g,n = (cfg[k] for k in ("width","height","columns","rows","margin","gap","frames"))
    if n > c*r or n > 16384:
        raise ValueError("frames outside capacity or inspection limit")
    px,py = cfg["pivot"]
    if not (type(px) is type(py) is int and 0 <= px < w and 0 <= py < h):
        raise ValueError("pivot outside cell")
    expected = (2*m+c*w+(c-1)*g, 2*m+r*h+(r-1)*g)
    if im.size != expected:
        raise ValueError(f"expected {expected}, got {im.size}")
    if getattr(im,"n_frames",1) != 1:
        raise ValueError("expected static atlas")
    alpha = im.convert("RGBA").getchannel("A")
    warnings, errors, cells = [],[],[]
    if alpha.getextrema()[0] == 255:
        warnings.append("fully opaque, verify intended background")
    for i in range(n):
        x,y=m+i%c*(w+g),m+i//c*(h+g)
        box=alpha.crop((x,y,x+w,y+h)).getbbox()
        cells.append(dict(frame=i+1,x=x,y=y,localBounds=box))
        if not box:
            errors.append(f"empty frame {i+1}")
        elif box[0]==0 or box[1]==0 or box[2]==w or box[3]==h:
            warnings.append(f"frame {i+1} touches edge, inspect clipping")
    return dict(errors=errors,warnings=warnings,cells=cells)

if __name__ == "__main__":
    try:
        if len(sys.argv)!=3:
            raise ValueError("usage: check_atlas.py sheet.png grid.json")
        with open(sys.argv[2],encoding="utf8") as f:
            cfg=json.load(f)
        with Image.open(sys.argv[1],formats=["PNG"]) as im:
            report=inspect(im,cfg)
        print(json.dumps(report,indent=2))
        sys.exit(1 if report["errors"] else 0)
    except (ValueError,TypeError,OSError,KeyError,Image.DecompressionBombError) as exc:
        print(json.dumps({"error":str(exc)}))
        sys.exit(2)
