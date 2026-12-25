"""Versioned project journal. Local files only, no network or command execution."""
import argparse
import datetime
import json
import os
from pathlib import Path
import re
import sys
import tempfile

def require(ok, msg):
    if not ok:
        raise ValueError(msg)

def fields(e, *names):
    for name in names:
        require(isinstance(e.get(name),str) and e[name].strip(), "missing text: "+name)

def exact(e, allowed):
    require(isinstance(e,dict) and set(e) <= set(allowed.split()),"unknown fields or invalid record")

def token(x):
    require(isinstance(x,str) and re.fullmatch(r"[a-zA-Z0-9_.:-]{1,100}",x),"invalid identifier")
    return x

def check_revision(value):
    require(type(value) is int and value >= 0,"invalid revision")

def snapshot(doc):
    exact(doc,"schema project history")
    require(doc["schema"]==1 and isinstance(doc["history"],list),"unsupported schema")
    s=dict(project=token(doc["project"]),rev=0,rules={},tasks={},issues={},notes={})
    for batch in doc["history"]:
        exact(batch,"at actor events")
        fields(batch,"at","actor")
        require(isinstance(batch["events"],list) and batch["events"],"empty change")
        for index,e in enumerate(batch["events"]):
            stamp=(s["rev"]+1,index)
            require(isinstance(e,dict),"bad event")
            action=e["op"]
            key=token(e["id"])
            rules,tasks,issues=s["rules"],s["tasks"],s["issues"]
            if action=="rule":
                exact(e,"op id area value source replaces reason")
                fields(e,"area","value","source","reason")
                if key in rules:
                    require(e.get("replaces")==rules[key]["value"],"conflicting rule: "+key)
                else:
                    require("replaces" not in e,"cannot replace missing rule")
                rules[key]=dict(e,rev=stamp)
            elif action=="note":
                exact(e,"op id area text source status build")
                fields(e,"area","text","source","status","build")
                require(e["status"] in ("observed","proposed","retired"),"note status")
                s["notes"][key]=e
            elif action=="issue":
                exact(e,"op id area build symptom repro expected severity")
                fields(e,"area","build","symptom","repro","expected","severity")
                require(e["severity"] in ("critical","major","minor"),"severity")
                require(key not in issues,"duplicate issue")
                issues[key]=dict(e,status="open")
            elif action=="verify":
                exact(e,"op id build cause fix before after adjacent test")
                fields(e,"build","cause","fix","before","after","adjacent","test")
                require(issues[key]["status"]=="open","issue already verified")
                require(e["before"]!=e["after"],"before and after must differ")
                issues[key].update(status="verified",verification=e,checked=stamp)
            elif action=="reopen":
                exact(e,"op id build evidence")
                fields(e,"build","evidence")
                require(issues[key]["status"]=="verified","not verified")
                issues[key].update(status="open",recurrence=e)
            elif action=="task":
                exact(e,"op id area goal acceptance priority mode deps rules issues")
                fields(e,"area","goal","acceptance","mode")
                require(key not in tasks and type(e["priority"]) is int and e["priority"] in range(1,6),"duplicate task or bad priority")
                require(e["mode"] in ("local","external"),"task mode")
                for label,pool in (("deps",tasks),("rules",rules),("issues",issues)):
                    require(isinstance(e[label],list) and all(token(x) in pool for x in e[label]),"missing dependency: "+label)
                tasks[key]=dict(e,status="waiting")
            elif action in ("block","resume","done"):
                t=tasks[key]
                refresh(s)
                if action=="block":
                    exact(e,"op id reason")
                    fields(e,"reason")
                    require(t["status"]!="done","task already complete")
                    t["block"]=e["reason"]
                elif action=="resume":
                    exact(e,"op id")
                    require("block" in t,"not blocked")
                    del t["block"]
                else:
                    exact(e,"op id evidence build")
                    fields(e,"evidence","build")
                    require(t["status"] in ("ready","manual","review"),"task unavailable: "+key)
                    require(t["mode"]=="local" or not s["openCritical"],"resolve critical incidents before external milestone")
                    t["completion"]=dict(e,rev=stamp)
            else:
                raise ValueError("unknown event")
            refresh(s)
        s["rev"]+=1
    refresh(s)
    return s

def refresh(s):
    # A task can depend only on an earlier task, so insertion order is topological.
    for t in s["tasks"].values():
        deps=[s["tasks"][x] for x in t["deps"]]
        limits=[s["issues"][x] for x in t["issues"]]
        closed=t.get("completion")
        if t.get("block"):
            state="blocked"
        elif any(d["status"]!="done" for d in deps) or any(i["status"]=="open" for i in limits):
            state="waiting"
        elif closed:
            stamps=[s["rules"][x]["rev"] for x in t["rules"]]+[d["completion"]["rev"] for d in deps]+[i["checked"] for i in limits]
            state="review" if any(r>closed["rev"] for r in stamps) else "done"
        else:
            state="ready" if t["mode"]=="local" else "manual"
        t["status"]=state
    s["nextLocal"]=sorted([k for k,t in s["tasks"].items() if t["mode"]=="local" and t["status"] in ("ready","review")],key=lambda k:(s["tasks"][k]["priority"],k))
    s["openCritical"]=[k for k,i in s["issues"].items() if i["status"]=="open" and i["severity"]=="critical"]

def load(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))

def handoff(doc, state, area=None):
    """Vista derivada. Conserva dependencias y avisos críticos sin escribir otra memoria."""
    if area is not None:
        token(area)
    def included(item):
        return area is None or item["area"] in ("global",area)
    tasks=state["tasks"]
    targets={key for key,t in tasks.items() if included(t)}
    wanted=set(targets)
    frontier=list(targets)
    while frontier:
        for parent in tasks[frontier.pop()]["deps"]:
            if parent not in wanted:
                wanted.add(parent)
                frontier.append(parent)
    required_rules={r for k in wanted for r in tasks[k]["rules"]}
    required_issues={i for k in wanted for i in tasks[k]["issues"]} | set(state["openCritical"])
    selected_rules={k:r for k,r in state["rules"].items() if included(r) or k in required_rules}
    selected_issues={k:i for k,i in state["issues"].items() if included(i) or k in required_issues}
    versions={}
    for rev,batch in enumerate(doc["history"],1):
        for pos,event in enumerate(batch["events"]):
            if event["op"]=="note":
                versions[event["id"]]=[rev,pos]
    notes={k:dict(n,atRevision=versions[k]) for k,n in state["notes"].items()
           if included(n) and n["status"]!="retired"}
    candidates=[k for k in state["nextLocal"] if k in wanted]
    needs={}
    for k in sorted(wanted):
        t=tasks[k]
        flags=[]
        if "block" in t:flags.append({"blocked":t["block"]})
        flags.extend({"dependency":d,"state":tasks[d]["status"]} for d in t["deps"] if tasks[d]["status"]!="done")
        flags.extend({"issue":i} for i in t["issues"] if state["issues"][i]["status"]=="open")
        if "completion" in t:
            stamp=t["completion"]["rev"]
            flags.extend({"changedRule":r} for r in t["rules"] if state["rules"][r]["rev"]>stamp)
            flags.extend({"laterCompletion":d} for d in t["deps"] if tasks[d].get("completion",{}).get("rev",(-1,-1))>stamp)
            flags.extend({"laterVerification":i} for i in t["issues"] if state["issues"][i].get("checked",(-1,-1))>stamp)
        if flags:needs[k]=flags
    return dict(view="handoff-1",project=state["project"],rev=state["rev"],area=area,
                tasks={k:t for k,t in tasks.items() if k in wanted},otherAreaPrerequisites=sorted(wanted-targets),
                rules=selected_rules,issues=selected_issues,openCritical=state["openCritical"],notes=notes,
                reasons=needs,localCandidates=candidates,authorization=None,dispatch=False)


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("root",type=Path)
    parser.add_argument("action",choices=["init","status","preview","apply","history","handoff"])
    parser.add_argument("argument",nargs="?")
    args=parser.parse_args()
    base=args.root.resolve(strict=True)
    require(base.is_dir(),"project directory required")
    folder=base/".roblox-director"
    path=folder/"journal.json"
    require(folder.resolve()==folder and path.resolve()==path,"unsafe project path")
    if args.action=="init":
        require(not path.exists(),"already initialized")
        doc={"schema":1,"project":token(args.argument),"history":[]}
    else:
        doc=load(path)
        state=snapshot(doc)
        state["authorization"]=None
        state["dispatch"]=False
        if args.action=="handoff":return handoff(doc,state,args.argument)
        if args.action=="status":
            if args.argument:
                area=token(args.argument)
                for section in ("notes","issues","tasks","rules"):
                    state[section]={k:v for k,v in state[section].items() if v["area"] in (area,"global")}
            return state
        if args.action=="history":return doc
        patch=load(Path(args.argument))
        exact(patch,"project rev actor events")
        check_revision(patch["rev"])
        require(patch["project"]==doc["project"] and patch["rev"]==state["rev"],"wrong project or stale revision")
        doc["history"].append(dict(at=datetime.datetime.now(datetime.timezone.utc).isoformat(),actor=patch["actor"],events=patch["events"]))
    result=snapshot(doc)
    if args.action=="preview":return result
    folder.mkdir(exist_ok=True)
    lock=folder/"writing.lock"
    with lock.open("x",encoding="utf8") as lf:
        lf.write(str(os.getpid()))
    tmp=None
    try:
        if args.action=="init":
            require(not path.exists(),"already initialized")
        else:
            require(load(path)==dict(doc,history=doc["history"][:-1]),"project changed while writing")
        with tempfile.NamedTemporaryFile(mode="w",dir=folder,encoding="utf8",delete=False) as f:
            tmp=Path(f.name)
            json.dump(doc,f,indent=2,ensure_ascii=False)
            f.flush()
            os.fsync(f.fileno())
        os.replace(tmp,path)
    finally:
        if tmp is not None:tmp.unlink(missing_ok=True)
        lock.unlink(missing_ok=True)
    return result

if __name__=="__main__":
    try:
        print(json.dumps(main(),ensure_ascii=True,indent=2))
    except (OSError,TypeError,ValueError,KeyError,AttributeError) as exc:
        print(f"Project error: {exc}",file=sys.stderr)
        sys.exit(2)
