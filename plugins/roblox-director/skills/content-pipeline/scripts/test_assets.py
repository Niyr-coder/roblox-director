from assets import validate,ROOT,read_json,shape
from copy import deepcopy
def reject(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid case accepted")
data=read_json(ROOT/"catalog.json")
for key,value in [("file","../scripts/model.py"),("id","model.master"),("deps",["unknown"]),("deps",["model.fbx"]),("rights",""),("sha256","bad"),("version",-1),("maxBytes",1)]:
    candidate=deepcopy(data)
    candidate["assets"][0][key]=value
    reject(lambda:validate(manifest=candidate))
for i,x in [(4,0),(5,float("nan")),(7,"missing"),(0,"eyeR")]:
    recipe=read_json(ROOT/"lumen.json")
    recipe["parts"][0][i]=x
    reject(lambda:shape(recipe))
print("12 negative cases for manifest, graph and geometry OK")
