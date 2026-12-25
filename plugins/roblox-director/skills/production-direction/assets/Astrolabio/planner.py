"""Planificación pura con una frontera de trabajo. No llama herramientas."""
import json
import sys
from pathlib import Path

def label(x):
    if not isinstance(x,str) or not x.strip() or x != x.strip():
        raise ValueError("Identificador vacío o ambiguo")
    return x

def resource(s):
    s = label(s).casefold()
    if "\\" in s or ":" in s or any(x in ("",".","..") for x in s.split("/")):
        raise ValueError("Usa recursos lógicos relativos separados por /")
    return s

def overlaps(x,y):
    return x==y or x.startswith(y+"/") or y.startswith(x+"/")

def plan(doc):
    project = label(doc["project"])
    rev = doc["revision"]
    slots = doc["slots"]
    if type(rev) is not int or rev<0 or type(slots) is not int or slots<1:
        raise ValueError("Revisión o capacidad")
    tasks = {}
    for t in doc["tasks"]:
        key = label(t["id"])
        if key in tasks: raise ValueError("ID repetido")
        if t["kind"] not in ("author","test","studio","release","external"):
            raise ValueError("Tipo desconocido")
        if type(t["hours"]) is not int or t["hours"]<=0: raise ValueError("Duración inválida")
        if t["state"] not in ("pending","accepted","blocked"): raise ValueError("Estado")
        if t["state"]=="accepted": label(t["evidence"])
        if not isinstance(t["after"],list) or not isinstance(t["writes"],list) or not t["writes"]:
            raise ValueError("Entradas y recursos explícitos")
        label(t["role"])
        tasks[key] = dict(t,after=set(map(label,t["after"])),writes=list(map(resource,t["writes"])))
    if not tasks or any(t["after"]-tasks.keys() for t in tasks.values()):
        raise ValueError("Dependencias desconocidas o plan vacío")
    accepted={k for k,t in tasks.items() if t["state"]=="accepted"}
    if any(tasks[k]["after"]-accepted for k in accepted): raise ValueError("Aceptación incoherente")
    todo=set(tasks)
    finish={}
    path={}
    while todo:
        batch=sorted(k for k in todo if tasks[k]["after"]<=finish.keys())
        if not batch: raise ValueError("Ciclo de dependencias")
        for k in batch:
            t=tasks[k]
            parent=max(t["after"],key=lambda x:(finish[x],x),default=None)
            finish[k]=finish.get(parent,0)+t["hours"]
            path[k]=path.get(parent,[])+[k]
            todo.remove(k)
    peak=max(finish,key=lambda k:(finish[k],k))
    selected=[]
    roles=set()
    resources=[]
    waiting={}
    for k,t in tasks.items():
        if k in accepted: continue
        reasons=[]
        if t["state"]=="blocked": reasons.append("bloqueada")
        if t["kind"]!="author": reasons.append("fuera de autoría: "+t["kind"])
        if t["after"]-accepted: reasons.append("faltan: "+",".join(sorted(t["after"]-accepted)))
        if t["role"].casefold() in roles: reasons.append("responsable ocupado")
        if any(overlaps(x,y) for x in resources for y in t["writes"]): reasons.append("recurso compartido")
        if len(selected)>=slots: reasons.append("sin capacidad")
        if reasons:
            waiting[k]=reasons
        else:
            selected.append(k)
            roles.add(t["role"].casefold())
            resources.extend(t["writes"])
    return dict(project=project,revision=rev,proposed=selected,waiting=waiting,
                total_path=path[peak],lower_bound_hours=finish[peak],executes=False)

if __name__=="__main__":
    data=json.loads(Path(sys.argv[1]).read_text(encoding="utf-8-sig"))
    print(json.dumps(plan(data),ensure_ascii=False,indent=2))
