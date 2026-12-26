"""Vista compartida de las mejoras. Solo lectura de hallazgos y del diario."""
import hashlib
import json
import re
from pathlib import Path
from html import escape

STAGE={"Diseño":"Diseño","Arte":"Diseño","Código":"Arquitectura","UI":"Producción","Rendimiento":"Calidad","Monetización":"Arquitectura"}
SECTIONS=("Por corregir","Corregido · por verificar","Verificado")

def plan(root,state=None):
    p=root/"audit-game.review.json"
    if p.is_symlink():raise ValueError("La revisión debe ser un archivo local.")
    if not p.exists():return []
    if not p.is_file() or p.stat().st_size>512000:raise ValueError("Revisión fuera de alcance.")
    rows=json.loads(p.read_text(encoding="utf-8-sig"))
    if not isinstance(rows,list):raise ValueError("Revisión inválida.")
    result=[]
    ids=set()
    for r in rows:
        if not isinstance(r,dict):raise ValueError("Hallazgo inválido.")
        if r.get("status") not in ("Arreglar","Falta"):continue
        if r.get("area") not in STAGE or r.get("priority") not in ("P0","P1","P2","P3"):raise ValueError("Área o prioridad inválida.")
        if any(not isinstance(r.get(k),str) or not r[k].strip() for k in ("title","source","action")):raise ValueError("Falta evidencia o acción.")
        key=r.get("id",hashlib.sha256((r["area"]+"\n"+r["title"]).encode()).hexdigest()[:20])
        if not isinstance(key,str) or not re.fullmatch(r"[A-Za-z0-9_-]{1,64}",key) or key in ids:raise ValueError("Asignar IDs únicos y estables a los hallazgos.")
        ids.add(key)
        fix=r.get("fix")
        verification=r.get("verification")
        for record,fields in ((fix,("build","evidence")),(verification,("build","evidence","result"))):
            if record is not None and (not isinstance(record,dict) or any(not isinstance(record.get(k),str) or not record[k].strip() for k in fields)):
                raise ValueError("Registro incompleto en "+key)
        if verification and verification["result"] not in ("conforme","discrepancia","inconcluso"):raise ValueError("Resultado desconocido.")
        task=(state or {}).get("tasks",{}).get("audit."+key,{})
        if not fix and task.get("status")=="done":
            c=task["completion"]
            fix={"build":c["build"],"evidence":c["evidence"]}
        if verification and not fix:raise ValueError("Registrar primero la corrección de "+key)
        status=SECTIONS[1] if fix else SECTIONS[0]
        if fix and verification and verification["build"]==fix["build"]:
            status={"conforme":SECTIONS[2],"discrepancia":SECTIONS[0],"inconcluso":SECTIONS[1]}[verification["result"]]
        if task.get("status") in ("blocked","waiting","review"):status=SECTIONS[0]
        checkpoint=r.get("handoff")
        if checkpoint is not None:
            if not isinstance(checkpoint,dict) or type(checkpoint.get("step")) is not int or not 0<=checkpoint["step"]<=3 or not isinstance(checkpoint.get("notes"),list) or len(checkpoint["notes"])>4 or not all(isinstance(v,str) or v is None for v in checkpoint["notes"]):
                raise ValueError("Relevo inválido en "+key)
        deps=r.get("dependsOn",[])
        if not isinstance(deps,list) or any(not isinstance(d,str) or not re.fullmatch(r"[A-Za-z0-9_-]{1,64}",d) for d in deps):
            raise ValueError("dependsOn requiere IDs de mejoras.")
        tasks=(state or {}).get("tasks",{})
        unfinished=[d for d in task.get("deps",[]) if tasks.get(d,{}).get("status")!="done"]
        journal_deps=[d[6:] for d in unfinished if d.startswith("audit.")]
        other=bool(task.get("block") or any(not d.startswith("audit.") for d in unfinished)
                   or any((state or {}).get("issues",{}).get(k,{}).get("status")=="open" for k in task.get("issues",[])))
        result.append(dict(dependsOn=sorted(set(deps)),journalLinks=[d[6:] for d in task.get("deps",[]) if d.startswith("audit.")],journalOpen=journal_deps,otherBlock=other,fixHistory=r.get("fixHistory") or [],verificationHistory=r.get("verificationHistory") or [],handoff=checkpoint,reviewFix=r.get("fix"),id=key,title=r["title"],area=r["area"],priority=r["priority"],stage=STAGE[r["area"]],status=status,action=r["action"],source=r["source"],fix=fix,verification=verification,taskState=task.get("status"),criterion=r.get("criterion") or "Revisar la condición descrita en el hallazgo sobre la revisión corregida."))
    return annotate(sorted(result,key=lambda x:x["priority"]))

OWNERS = {'Diseño': ['game-mechanics', 'Identifica el verbo, la regla y el resultado que debe poder reconocer el jugador.'], 'Arte': ['art-direction', 'Conserva los rasgos aprobados y relaciona la corrección con una referencia y su escala de juego.'], 'Código': ['advanced-luau', 'Identifica el escritor del estado, sus consumidores y el punto de recuperación.'], 'UI': ['interface-systems', 'Traza entrada, espera, cancelación y destino del foco por dispositivo.'], 'Rendimiento': ['performance-engineering', 'Acota el trabajo por escena, frecuencia y dispositivo. Documenta el presupuesto vigente.'], 'Monetización': ['monetization', 'Relaciona la promesa comercial con el derecho, la identidad de operación y su confirmación.']}

def annotate(items):
    by_id={item["id"]:item for item in items}
    for item in items:
        item["pendingDependencies"]=[key for key in item["dependsOn"] if key not in by_id or by_id[key]["status"]!=SECTIONS[2]]
        item["pendingDependencies"]=sorted(set(item["pendingDependencies"])|set(item["journalOpen"]))
        item["unlocks"]=[]
    for child in items:
        blockers=child["pendingDependencies"]
        if len(blockers)==1 and blockers[0] in by_id and blockers[0] not in child["journalOpen"] and child["status"]!=SECTIONS[2] and child["taskState"] not in ("blocked","waiting") and not child["otherBlock"]:
            by_id[blockers[0]]["unlocks"].append(child["id"])
    return items

def progress(items, state=None):
    rows=[]
    mapping={"Diseño":{"game-mechanics","design","game-psychology","game-loops","game-progression","game-balance","reward-systems","player-retention","roblox-ftue"},
             "Código":{"advanced-luau","data-persistence","network-replication","systems-integration","inventory-equipment","security-admin"},
             "Arte":{"art-direction","character-design","sprite-engineering","roblox-pixel","blender-engineering","block-forge","advanced-animation","effects-audio"},
             "UI":{"interface-systems","ui","ui-architecture","global-access"},
             "Rendimiento":{"performance-engineering","performance","technical-art"},
             "Monetización":{"monetization","economy","trade-integrity"}}
    for area,slugs in mapping.items():
        group=[i for i in items if i["area"]==area]
        tasks=[v for k,v in (state or {}).get("tasks",{}).items() if not k.startswith("audit.") and (v["area"] in slugs or v["area"]==area)]
        rows.append(dict(area=area,counts=[sum(i["status"]==s for i in group) for s in SECTIONS],total=len(group),
                         tasks=len(tasks),done=sum(t["status"]=="done" for t in tasks)))
    return rows

def history_html(item):
    entries=[("Hallazgo",item["source"])]
    records=[]
    for group,label in (("fixHistory","Corrección anterior"),("verificationHistory","Decisión anterior")):
        for r in item[group]:
            if isinstance(r,dict):records.append((label,r))
    if item.get("fix"):records.append(("Corrección vigente",item["fix"]))
    if item.get("verification"):records.append(("Última decisión",item["verification"]))
    def detail(r):
        return " · ".join(str(r[k]) for k in ("at","build","result","evidence","pending") if r.get(k))
    for label,r in sorted((pair for pair in records if pair[1].get("at")),key=lambda pair:str(pair[1]["at"])):
        entries.append((label,detail(r)))
    for label,r in records:
        if not r.get("at"):entries.append((label+" · sin fecha registrada",detail(r)))
    if item.get("handoff"):
        hand=item["handoff"]
        entries.append(("Relevo guardado",str(hand.get("savedAt",""))+" · paso "+str(hand["step"]+1)))
    return "<details><summary>Historial de esta mejora</summary><ul>"+"".join("<li><b>"+escape(label)+"</b> · "+escape(value)+"</li>" for label,value in entries)+"</ul></details>"

def overview(items,areas):
    out=['<h3>Progreso del juego por área</h3><p>Tareas aceptadas sobre tareas registradas y mejoras verificadas sobre hallazgos revisados. Cada columna conserva su denominador.</p><div style="overflow:auto"><table><thead><tr><th>Área</th><th>Tareas aceptadas</th><th>Por corregir</th><th>Por verificar</th><th>Verificadas</th></tr></thead><tbody>']
    for row in areas:
        a,b,c=row["counts"]
        tasks=str(row["done"])+"/"+str(row["tasks"]) if row["tasks"] else "Sin tareas registradas"
        verified=str(c)+"/"+str(row["total"]) if row["total"] else "Sin hallazgos revisados"
        out.append("<tr>"+"".join("<td>"+escape(str(v))+"</td>" for v in (row["area"],tasks,a,b,verified))+"</tr>")
    out.append("</tbody></table></div><h3>Siguiente mejora recomendada</h3>")
    candidates=[i for i in items if i["status"]!=SECTIONS[2] and (i["status"]!=SECTIONS[1] or i["reviewFix"]) and not i["pendingDependencies"] and i["taskState"] not in ("blocked","waiting")]
    candidates.sort(key=lambda i:(i["priority"],-len(i["unlocks"]),i["id"]))
    if candidates:
        top=candidates[0]
        names={i["id"]:i["title"] for i in items}
        action="Verificar" if top["status"]==SECTIONS[1] else "Corregir"
        out.append("<p><a href='#imp-"+escape(top["id"])+"'>"+action+" · "+escape(top["title"])+"</a> · "+escape(top["priority"])+"</p>")
        button_class="manual-open" if action=="Verificar" else "choose-fix"
        out.append('<button type="button" class="'+button_class+'" data-id="'+escape(top["id"])+'">'+action+' la recomendada</button>')
        out.append("<p>Al completarla y satisfacer las dependencias del diario, puede habilitar: "+escape(", ".join(names[k] for k in top["unlocks"]) or "ninguna mejora directa declarada")+".</p>")
    elif items:out.append("<p>Sin mejora elegible. Consulta los estados y dependencias de cada hallazgo.</p>")
    else:out.append("<p>Pendiente de hallazgos revisados.</p>")
    return "".join(out)


def panel(items,areas=None):
    h=lambda x:escape(str(x))
    parts=['<section id="mejoras"><h2>Plan de mejoras</h2>']
    parts.append(overview(items,areas if areas is not None else progress(items)))
    choices=[]
    review_items=[]
    for status in SECTIONS:
        group=[i for i in items if i["status"]==status]
        parts.append("<h3>"+h(status)+" · "+str(len(group))+"</h3>")
        for i in group:
            parts.append("<article id='imp-"+h(i["id"])+"'><small>"+h(i["priority"]+" · "+i["area"]+" · "+i["stage"])+"</small><h3>"+h(i["title"])+"</h3><p>"+h(i["action"])+"</p><p>Criterio · "+h(i["criterion"])+"</p><small>"+h(i["id"]+" · "+i["source"])+"</small>")
            for k,label in (("fix","Corrección"),("verification","Verificación")):
                if i[k]:parts.append("<p>"+label+" · "+h(i[k]["build"])+" · "+h(i[k].get("result","registrada"))+" · "+h(i[k]["evidence"])+"</p>")
            if i["fix"] and i["fix"].get("pending"):parts.append("<p>Queda por verificar · "+h(i["fix"]["pending"])+"</p>")
            dependents=[j for j in items if i["id"] in (set(j["dependsOn"])|set(j["journalLinks"]))]
            if dependents:
                parts.append("<details><summary>Dependen de esta mejora · "+str(len(dependents))+"</summary><ul>")
                for child in dependents:
                    rest=[k for k in child["pendingDependencies"] if k!=i["id"]]
                    info="Otros requisitos: "+", ".join(rest) if rest else "Sin otros prerrequisitos de mejora pendientes"
                    if child["taskState"] in ("blocked","waiting") or i["id"] in child["journalOpen"]:info+=" · pendiente del diario"
                    parts.append("<li><a href='#imp-"+h(child["id"])+"'>"+h(child["title"])+"</a> · "+h(child["status"])+" · "+h(info)+"</li>")
                parts.append("</ul></details>")
            decision=i["verification"] or {}
            impact=decision.get("impact")
            if isinstance(impact,dict) and decision.get("result")=="conforme":
                parts.append("<p><b>Al verificar esta revisión</b> · Desbloqueadas: "+h(", ".join(impact.get("opened",[])) or "ninguna")+". Sugerencia registrada: "+h(impact.get("next") or "ninguna")+".</p>")
            parts.append(history_html(i))
            if i["pendingDependencies"]:parts.append("<p>Requiere · "+h(", ".join(i["pendingDependencies"]))+"</p>")
            if i["taskState"]:parts.append("<p>Estado del diario · "+h(i["taskState"])+"</p>")
            owner,guidance=OWNERS[i["area"]]
            parts.append("<p>Especialista · <b>"+h(owner)+"</b></p>")
            review_items.append(dict(i,owner=owner))
            if i["reviewFix"] and i["taskState"] not in ("blocked","waiting","review"):
                parts.append('<button type="button" class="manual-open" data-id="'+h(i["id"])+'">Revisar cambio y decidir</button>')
            if status==SECTIONS[0] and not i["pendingDependencies"] and i["taskState"] not in ("blocked","waiting"):
                choices.append(dict(i,owner=owner,guidance=guidance))
                parts.append('<button type="button" class="choose-fix" data-id="'+h(i["id"])+'">Abordar esta mejora</button>')
            parts.append("</article>")
    if not items:parts.append("<p>Los hallazgos revisados con estado Arreglar o Falta aparecen aquí.</p>")
    if choices:
        payload=json.dumps(choices,ensure_ascii=True).replace("<",chr(92)+"u"+"003c").replace(">",chr(92)+"u003e")
        parts.append('<script type="application/json" id="work-data">'+payload+'</script>')
        parts.append(Path(__file__).with_name("workshop.html").read_text(encoding="utf8"))
    if any(item["reviewFix"] for item in review_items):
        payload=json.dumps(review_items,ensure_ascii=True).replace("<",chr(92)+"u003c").replace(">",chr(92)+"u003e")
        parts.append('<script type="application/json" id="review-data">'+payload+'</script>')
        parts.append(Path(__file__).with_name("manual-review.html").read_text(encoding="utf8"))
    return "".join(parts)+"</section>"
