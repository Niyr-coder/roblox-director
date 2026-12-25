from pathlib import Path
import json
from html import escape
import os
import tempfile

STAGES = [
    ("vision","Visión y público","Definir quién juega y qué acción quiere repetir.","brief.md"),
    ("concepto","Oportunidad y concepto","Elegir una propuesta y registrar la alternativa descartada.","decisiones.md"),
    ("diseno","Diseño y dirección visual","Acordar el bucle, la silueta y el alcance del primer recorrido.","diseno.md"),
    ("arquitectura","Arquitectura y contratos","Asignar escritores, consumidores y recuperación del primer sistema.","integracion.md"),
    ("produccion","Corte jugable y producción","Vincular la implementación del recorrido con sus artefactos y límites.","roadmap.md"),
    ("calidad","Calidad y preparación de salida","Decidir qué evidencia hace falta y documentar riesgos abiertos.","pruebas.md"),
    ("lanzamiento","Lanzamiento","Registrar versión, destino y decisión real de salida.","roadmap.md"),
    ("operacion","Operación y actualización","Documentar soporte, retirada y el próximo ciclo de contenido.","actualizacion.md"),
]
LABELS={"idea":"Idea","audience":"Público","device":"Dispositivo","loop":"Bucle","scope":"Alcance","style":"Estilo","team":"Equipo","name":"Nombre"}
def collect(root,tool,helpers):
    present=helpers["present"]
    folder=root/"DirectorPlan"
    memory=root/".roblox-director"
    present(folder,True)
    present(memory,True)
    doc,expected=helpers["manifest"](folder)
    state=helpers["journal_state"](tool,root) or {}
    alerts=[]
    def flag(level,topic,detail):
        alerts.append(dict(level=level,topic=topic,detail=detail))
    if not doc:flag("Bloqueo","Plan ausente","Localizar el manifiesto o recuperar el inicio.")
    if not state:flag("Bloqueo","Diario ausente","Recuperar el historial correspondiente a esta raíz.")
    mismatch=bool(doc and state and doc.get("project") and doc["project"]!=state["project"])
    if mismatch:
        flag("Bloqueo","Identidades distintas","Resolver qué plan y diario corresponden al juego.")
        state={}
    elif doc and not doc.get("project"):
        flag("Revisión","Plan anterior","Confirmar manualmente la asociación del plan y el diario.")
    doc=doc or {}
    if doc.get("journalRevision") is not None and state and doc["journalRevision"]!=state["rev"]:
        flag("Revisión","El diario avanzó","Reconciliar los campos del brief que cambiaron desde su revisión de origen.")
    for name in sorted(expected):
        f=folder/name
        if not present(f) or not f.stat().st_size:flag("Falta","Documento pendiente",name)
    for n in ["initializing.lock","writing.lock"]:
        if present(memory/n):flag("Bloqueo","Escritura pendiente",n)
    if present(memory/"initial-plan",True):flag("Revisión","Borrador de inicio","Revisar recuperación antes de promover archivos.")
    for key in state.get("openCritical",[]):flag("Bloqueo","Incidencia crítica",key)
    stages=[]
    for slug,title,next_step,file in STAGES:
        key="journey."+slug
        task=state.get("tasks",{}).get(key,{})
        status=task.get("status","pending")
        proof=task.get("completion",{}).get("evidence","")
        if status in ("blocked","review","waiting"):
            flag("Atención",title,task.get("block") or "Revisar dependencias, reglas o incidencias de "+key)
        if status=="done" and not proof:
            status="review"
            flag("Falta",title,"Falta evidencia de cierre.")
        stages.append(dict(id=key,title=title,status=status,next=task.get("goal",next_step),file=file,evidence=proof))
    current=next((i for i,s in enumerate(stages) if s["status"]!="done"),None)
    for i,s in enumerate(stages):
        if current is not None and i>current and s["status"]=="done":flag("Revisión","Hito posterior cerrado",s["title"]+" · revisar el orden acordado.")
    brief=doc.get("brief",{})
    decisions=[(v,str(brief[k])) for k,v in LABELS.items() if brief.get(k)]
    decisions.extend((k,r["value"]) for k,r in state.get("rules",{}).items())
    from runpy import run_path
    module=run_path(str(Path(__file__).with_name("mejoras.py")))
    improvements=module["plan"](root,state)
    return dict(areaProgress=module["progress"](improvements,state),improvements=improvements,project=state.get("project") or doc.get("project") or "Sin vincular",name=brief.get("name") or "Proyecto Roblox",revision=state.get("rev"),decisions=decisions,stages=stages,current=current,alerts=alerts,questions=doc.get("questions",[]))

def render(data):
    h=lambda x:escape(str(x),quote=True)
    stages=data["stages"]
    idx=data["current"]
    current=stages[idx] if idx is not None else None
    blocker=next((a for a in data["alerts"] if a["level"]=="Bloqueo"),None)
    status={"done":"Aceptada","blocked":"Bloqueada","review":"Revisar","waiting":"En espera","ready":"Preparada","manual":"Decisión externa","pending":"Por documentar"}
    nav="".join('<a href="#s%d">%02d · %s</a>'%(i,i+1,h(s["title"])) for i,s in enumerate(stages))
    cards="".join('<details id="s%d" %s><summary>%s <small>%s</small></summary><p>%s</p><p>Ficha · %s<br>Diario · %s<br>Evidencia · %s</p></details>'%(i,"open" if i==idx else "",h(s["title"]),h(status.get(s["status"],s["status"])),h(s["next"]),h(s["file"]),h(s["id"]),h(s["evidence"] or "Pendiente")) for i,s in enumerate(stages))
    decisions="".join('<dt>'+h(k)+'</dt><dd>'+h(v)+'</dd>' for k,v in data["decisions"]) or '<dd>Pendientes de registrar</dd>'
    audit="".join('<li><b>'+h(x["level"])+' · '+h(x["topic"])+'</b> — '+h(x["detail"])+'</li>' for x in data["alerts"]) or '<li>Sin avisos en los criterios documentales consultados.</li>'
    questions="".join('<li>'+h(x)+'</li>' for x in data["questions"]) or '<li>Sin preguntas registradas en el brief inicial.</li>'
    return """<!doctype html><html lang="es"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Recorrido del juego</title><style>*{box-sizing:border-box}body{margin:0;background:#f3f3eb;color:#173c3d;font:16px/1.55 system-ui}main{max-width:1080px;margin:auto;padding:28px}header{background:#12393c;color:white;padding:20px 0}h1{font-size:clamp(32px,6vw,60px);line-height:1.05;margin:14px 0}nav{display:grid;grid-template-columns:repeat(auto-fit,minmax(210px,1fr));gap:8px}a{color:#075c4e}details,article,dl{background:white;padding:16px;border-radius:12px;margin:10px 0}summary{cursor:pointer;font-weight:bold}small{color:#526d68;margin-left:12px}dt{font-weight:bold}dd{margin:0 0 12px}progress{width:min(480px,100%);accent-color:#80bea0}a:focus-visible,summary:focus-visible{outline:3px solid #c36616}</style><header><main>Guided Journey · revisión """+h(data["revision"] if data["revision"] is not None else "pendiente")+"<h1>"+h(data["name"])+"</h1><p>"+h(current["title"] if current else "Ciclo documentado")+"</p><progress max='8' value='"+str(sum(s["status"]=="done" for s in stages))+"'></progress> "+str(sum(s["status"]=="done" for s in stages))+"/8 etapas aceptadas</main></header><main><article><h2>Siguiente paso</h2>"+h(blocker["detail"] if blocker else current["next"] if current else "Definir el alcance del próximo ciclo de actualización.")+"</article><nav>"+nav+"</nav><h2>Etapas y pendientes</h2>"+cards+"<h2>Decisiones registradas</h2><dl>"+decisions+"</dl><h2>Preguntas del brief inicial</h2><ul>"+questions+"</ul><h2>Auditoría documental</h2><ul>"+audit+"</ul><p>Instantánea local · "+h(data["project"])+"</p></main></html>"

def write_panel(folder,data):
    from runpy import run_path
    improvements=run_path(str(Path(__file__).with_name("mejoras.py")))
    target=folder/"Recorrido.html"
    marker="<!-- Roblox Director Guided Journey v1 -->"
    if target.exists() or target.is_symlink():
        if target.is_symlink() or not target.is_file() or not target.read_text(encoding="utf8").startswith(marker):
            raise ValueError("Recorrido.html pertenece a otro archivo. Conservarlo y resolver el nombre.")
    with tempfile.NamedTemporaryFile(mode="w",encoding="utf8",dir=folder,delete=False) as f:
        tmp=Path(f.name)
        page=render(data).replace("<nav>",improvements["panel"](data.get("improvements",[]),data.get("areaProgress"))+"<nav>",1)
        if (folder.parent/"AuditoriaJuego.html").is_file():
            page=page.replace("</main>",'<p><a href="../AuditoriaJuego.html">Auditoría del juego · seis áreas</a></p></main>')
        f.write(marker+page)
    try:os.replace(tmp,target)
    finally:tmp.unlink(missing_ok=True)
    return target
