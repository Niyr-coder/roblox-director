"""Director 0.35, Python 3.10+. Propuesta pura sobre una instantánea. Sin ejecución de tareas."""
from graphlib import TopologicalSorter
from unicodedata import normalize

def require(ok, reason):
    if not ok:
        raise ValueError(reason)

def word(x):
    require(isinstance(x, str) and x and x.strip()==x and x.isprintable(), 'etiqueta inválida')
    return x

def number(x, minimum=0):
    require(type(x) is int and x>=minimum, 'cantidad inválida')
    return x

def names(xs):
    require(isinstance(xs,list), 'se requiere una lista')
    result=[word(x) for x in xs]
    require(len(result)==len(set(result)), 'elemento duplicado')
    return set(result)

def resources(xs):
    result=set()
    for name in names(xs):
        path=normalize("NFKC",name).casefold()
        require(not any(x in path for x in ("\\",":")) and
                all(p not in ("",".","..") and p.strip()==p for p in path.split("/")),
                'recurso lógico inválido')
        result.add(path)
    return result

def overlap(a,b):
    return any(x==y or x.startswith(y+'/') or y.startswith(x+'/') for x in a for y in b)

def propose(doc, registry):
    """No muta doc. El catálogo procede de studio/references/registro.json."""
    require(registry["version"] in ("0.35.0","0.36.0","0.37.0","0.38.0","0.39.0","0.40.0","0.41.0","0.42.0","0.43.0","1.0.0-rc.1","1.0.0-rc.2","1.0.0-rc.3","1.0.0-rc.4","1.0.0-rc.5","1.0.0-rc.6","1.0.0-rc.7","1.0.0-rc.8","1.0.0-rc.9","1.0.0-rc.10","1.0.0") and doc["format"]==1, "formato o catálogo incompatible")
    owners={g["slug"] for g in registry["guides"]}
    project=word(doc["project"])
    rev=number(doc["revision"])
    slots=number(doc["slots"],1)
    room=number(doc["capacity"])-number(doc["reserve"])-number(doc["occupied"])
    require(room>=0, 'contexto agotado')
    changed=names(doc["changed"])
    busyRead=resources(doc["busyRead"])
    busyWrite=resources(doc["busyWrite"])
    busyOwners=names(doc["busyOwners"])
    require(busyOwners<=owners,'titular activo desconocido')
    tasks={}
    deps={}
    inputs={}
    reads={}
    writes={}
    for t in doc["tasks"]:
        k=word(t["id"])
        require(k not in tasks and word(t["owner"]) in owners,'ID repetido o titular desconocido')
        require(t["state"] in ('pending','accepted','blocked','cancelled','uncertain'),'estado inválido')
        require(t["kind"] in ('research','design','author','test','studio','external','release'),'tipo inválido')
        require(number(t["priority"],1)<=5,'prioridad fuera de escala')
        number(t["cost"],1)
        number(t["duration"],1)
        number(t["base"])
        word(t["output"])
        if t["state"]=='accepted':
            word(t["evidence"])
        deps[k]=names(t["after"])
        inputs[k]=names(t["inputs"])
        reads[k]=resources(t["reads"])
        writes[k]=resources(t["writes"])
        require(t["kind"]!='author' or writes[k], 'autoría sin destino')
        tasks[k]=t
    require(tasks and all(xs<=tasks.keys() for xs in deps.values()),'plan vacío o dependencia ausente')
    order=list(TopologicalSorter(deps).static_order())
    accepted=set()
    waiting={}
    review=set()
    eligible=[]
    for k in order:
        t=tasks[k]
        reasons=[]
        if t["base"]!=rev: reasons.append('revisar base')
        if inputs[k]&changed: reasons.append('fuente modificada')
        if deps[k]&review: reasons.append('revisar antecedente')
        if reasons: review.add(k)
        missing=deps[k]-accepted
        if missing: reasons.append('faltan '+','.join(sorted(missing)))
        if t["state"]=='accepted':
            if not reasons:
                accepted.add(k)
                continue
            review.add(k)
            reasons.append('reabrir aceptación')
        elif t["state"]!='pending':
            reasons.append(t["state"])
        if t["kind"] not in ('research','design','author'): reasons.append('fuera de autoría')
        if reasons: waiting[k]=reasons
        else: eligible.append(k)
    # Cota por duración de la cadena local pendiente, sin simular ejecución.
    tail={}
    for k in reversed(order):
        if k in review or tasks[k]["state"]!="pending" or tasks[k]["kind"] not in ("research","design","author"):
            continue
        tail[k]=tasks[k]["duration"]+max((tail[j] for j in tail if k in deps[j]),default=0)
    selected=[]
    for k in sorted(eligible,key=lambda x:(tasks[x]["priority"],-tail[x],x)):
        t=tasks[k]
        why=[]
        if t["owner"] in busyOwners: why.append("titular ocupado")
        if overlap(reads[k],busyWrite): why.append("lectura inestable")
        if overlap(writes[k],busyRead|busyWrite): why.append("escritura en conflicto")
        if t["cost"]>room: why.append("contexto insuficiente")
        if len(selected)>=slots: why.append("cupo de propuestas")
        if why:
            waiting[k]=why
            continue
        selected.append(k)
        room-=t["cost"]
        busyOwners.add(t["owner"])
        busyRead.update(reads[k])
        busyWrite.update(writes[k])
    return dict(project=project,revision=rev,proposed=selected,waiting=waiting,
                review=sorted(review),accepted=sorted(accepted),remaining=room,
                dispatch=False,authorization=None)
