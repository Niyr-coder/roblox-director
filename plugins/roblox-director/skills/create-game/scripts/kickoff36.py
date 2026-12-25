"""Inicio preparado y recuperación explícita. Solo almacenamiento local."""
import json
import re
import stat
import subprocess
import sys
from pathlib import Path
from contextlib import contextmanager

OPTIONS = {
    "quests":["misiones.md"], "procedural":["mundo.md"], "audio":["mezcla.md"],
    "access":["acceso.md"], "safety":["proteccion.md"], "growth":["crecimiento.md","mercado.md"],
    "production":["produccion.md"], "tooling":["herramientas.md"], "sessions":["sesion.md"],
    "factory":["fabrica.md"], "trading":["propiedad.md"], "building":["vivienda.md"],
    "vehicles":["movilidad.md"]
}
CORE={"brief.md","arquitectura.md","roadmap.md","pruebas.md","direccion.json","integracion.md","control.md"}
ALL=CORE.union(*OPTIONS.values(), {"diseno.md","decisiones.md","arte.md","actualizacion.md"})

def require(ok,message):
    if not ok:
        raise ValueError(message)

def present(p,directory=False):
    try:
        mode=p.lstat()
    except FileNotFoundError:
        return False
    require(not stat.S_ISLNK(mode.st_mode) and not getattr(mode,"st_file_attributes",0)&1024,
            "Enlace o redirección en "+p.name)
    require((stat.S_ISDIR if directory else stat.S_ISREG)(mode.st_mode),"Tipo inesperado en "+p.name)
    return True

def manifest(folder):
    path=folder/"direccion.json"
    if not present(path):
        return None,CORE.copy()
    obj=json.loads(path.read_text(encoding="utf-8-sig"))
    require(isinstance(obj,dict) and obj.get("format")==1,"Manifiesto desconocido. Conservar sin modificar.")
    names=obj.get("planningFiles")
    require(isinstance(names,list) and all(isinstance(n,str) and re.fullmatch(r"[a-zA-Z0-9_-]+\.md",n) for n in names),
            "Lista de fichas no admitida. Revisar manualmente.")
    required=CORE.copy()
    versions=["0.36.0","0.37.0","0.38.0","0.39.0","0.40.0","0.41.0","0.42.0","0.43.0","1.0.0-rc.1"]
    producer=obj.get("preparedBy")
    if producer in versions:
        generation=versions.index(producer)
        if generation>=1: required.update(("diseno.md","decisiones.md"))
        if generation>=4: required.add("arte.md")
        if generation>=6: required.add("actualizacion.md")
    require(len(names)==len(set(n.casefold() for n in names)), "Fichas duplicadas en el manifiesto.")
    return obj,required.union(names)

def journal_state(tool,root):
    if not present(root/".roblox-director"/"journal.json"):
        return None
    proc=subprocess.run([sys.executable,str(tool),str(root),"status"],check=True,capture_output=True)
    return json.loads(proc.stdout)

def report(root,tool,args):
    memory=root/".roblox-director"
    plan=root/"DirectorPlan"
    stage=memory/"initial-plan"
    present(memory,True)
    has=present(plan,True)
    draft=present(stage,True)
    state=journal_state(tool,root)
    request={n for key,files in OPTIONS.items() if getattr(args,key) for n in files}
    if not (has or draft or state):
        raise ValueError("Sin plan o diario reconocible. Conservar restos locales y revisar la raíz.")
    info={"mode":"read-only","journal":None,"draft":draft,"plan":has,"alerts":[]}
    alerts=info["alerts"]
    if state:
        info["journal"]={k:state[k] for k in ("project","rev","openCritical","nextLocal")}
    else:
        alerts.append("Falta diario. No deducir que se puede reinicializar.")
    if draft:alerts.append("Borrador pendiente. No equivale a un plan activo.")
    if not has:alerts.append("No hay DirectorPlan activo.")
    if present(memory/"initializing.lock") or present(memory/"writing.lock"):
        alerts.append("Escritura o bloqueo pendiente. No retirar automáticamente.")
    for folder,exists,key in [(plan,has,"active"),(stage,draft,"staged")]:
        if not exists:continue
        doc,names=manifest(folder)
        seen={p.name for p in folder.iterdir() if p.suffix.lower()==".md" and present(p)}
        missing={f for f in names if not present(folder/f) or (folder/f).stat().st_size==0}
        if missing:alerts.append("Faltantes o vacíos en "+key)
        if not doc or not doc.get("project"):
            alerts.append("Identidad no vinculada en "+key+". Confirmar procedencia.")
        elif state and state["project"]!=doc["project"]:
            alerts.append("Conflicto de proyecto en "+key+". Suspender la mezcla.")
            info["journal"]={"project":state["project"],"rev":state["rev"]}
        source_revision=doc.get("journalRevision") if doc else None
        if source_revision is not None:
            require(type(source_revision) is int and source_revision>=0,"Revisión de plan inválida.")
            if state and source_revision!=state["rev"]:
                alerts.append("Plan y diario de revisiones diferentes. Revisar decisiones antes del relevo.")
        info[key]={"journalRevision":source_revision,"project":doc.get("project") if doc else None,"expected":sorted(names),
                   "missingOrEmpty":sorted(missing),"unlisted":sorted(seen-names),
                   "requestedExtra":sorted(request-names),"requestedAbsent":sorted(request-seen)}
    if alerts and info["journal"]:
        info["journal"].pop("nextLocal",None)
    print(json.dumps(info,ensure_ascii=True,indent=2))

@contextmanager
def locked(memory):
    present(memory,True)
    lock=memory/"initializing.lock"
    with lock.open("x",encoding="utf8") as stream:
        stream.write("Inicio en curso. Conservar ante interrupción.")
    try:
        yield
    finally:
        lock.unlink()

def finish(root,tool,identity):
    memory=root/".roblox-director"
    stage=memory/"initial-plan"
    plan=root/"DirectorPlan"
    require(not present(plan,True) and present(stage,True),"Se requiere borrador sin DirectorPlan existente.")
    require(not present(memory/"writing.lock"),"Diario ocupado.")
    doc,names=manifest(stage)
    require(doc and doc.get("project")==identity and re.fullmatch(r"game-[a-f0-9]{12}",identity)
            and doc.get("preparedBy") in ("0.36.0","0.37.0","0.38.0","0.39.0","0.40.0","0.41.0","0.42.0","0.43.0","1.0.0-rc.1","1.0.0-rc.2","1.0.0-rc.3","1.0.0-rc.4","1.0.0-rc.5","1.0.0-rc.6","1.0.0-rc.7","1.0.0-rc.8","1.0.0-rc.9","1.0.0-rc.10","1.0.0"),"Identidad de borrador incompatible.")
    require(names<=ALL and {p.name for p in stage.iterdir()}==names,"Borrador incompleto o con archivos adicionales.")
    for name in names:
        item=stage/name
        require(present(item) and item.stat().st_size>0,"Archivo ausente o vacío.")
    state=journal_state(tool,root)
    if state is None:
        subprocess.run([sys.executable,str(tool),str(root),"init",identity],check=True,capture_output=True)
    else:
        require(state["project"]==identity and state["rev"]==0,"Diario distinto o con actividad. Conciliar manualmente.")
    require(not present(plan,True),"Destino ocupado. Conservar borrador.")
    stage.rename(plan)

def recover(root,tool,identity):
    memory=root/".roblox-director"
    require(present(memory,True),"Falta carpeta de memoria.")
    with locked(memory):
        finish(root,tool,identity)

def create(root,tool,identity,files):
    memory=root/".roblox-director"
    memory.mkdir(exist_ok=False)
    with locked(memory):
        stage=memory/"initial-plan"
        stage.mkdir()
        for name in sorted(files,key=lambda n:n=="direccion.json"):
            require(name in ALL,"Archivo de inicio no registrado.")
            with (stage/name).open("x",encoding="utf8") as stream:
                stream.write(files[name]+"\n")
        finish(root,tool,identity)
