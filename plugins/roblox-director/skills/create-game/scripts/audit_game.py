"""Auditoría local de fuentes. Orden de prioridad estable, sin cargar scripts del juego."""
import json
import os
import re
import stat
import tempfile
from html import escape
from pathlib import Path

AREAS = {
    "Diseño": ("Primera elección y repetición", "Documentar qué elige el jugador, qué cambia y qué invita a repetir."),
    "Código": ("Autoridad y persistencia", "Seguir una intención desde el cliente hasta su validación y escritura en servidor."),
    "Arte": ("Silueta y legibilidad", "Inspeccionar una vista a tamaño de juego y rastrear la referencia del activo."),
    "UI": ("Navegación y recuperación", "Seguir apertura, espera, rechazo, cierre y devolución de foco por dispositivo."),
    "Rendimiento": ("Carga por escena", "Identificar dispositivo, escena de mayor concurrencia y mediciones existentes con su revisión."),
    "Monetización": ("Oferta y entrega", "Relacionar cada producto con su beneficio, persistencia y política de repetición. Confirmar si el juego es gratuito."),
}
RULES = [
    ("Diseño", "Ciclo descrito", r"(?i)\b(bucle principal|core loop|gameplay loop)\b.{0,12}[:·—-]\s*[^_\s].{15,}", "Existe una descripción local del ciclo. Revisar si coincide con el recorrido implementado.", "Documental"),
    ("Código", "Tipos estrictos", r"^\s*--!strict\s*$", "Este módulo declara el modo estricto de Luau.", "Documental"),
    ("Arte", "Procedencia de activos", r'(?i)"(rights|license|licencia)"\s*:\s*"[^"_]{4,}"', "El catálogo declara procedencia o derechos para al menos un recurso. Revisar la cobertura del resto.", "Documental"),
    ("UI", "Activación de interfaz", r"\.Activated\s*:\s*Connect\s*\(", "Existe una conexión de activación. Revisar además selección, retorno y estado durante la espera.", "Documental"),
    ("Rendimiento", "Trabajo en cada fotograma", r"(RenderStepped|PreRender|Heartbeat)\s*:\s*Connect\s*\(", "Inspeccionar coste, número de suscriptores y liberación al destruir la vista. El coste requiere evidencia del dispositivo.", "P2"),
    ("Monetización", "Recepción de compras", r"\.ProcessReceipt\s*=\s*[^=]", "Hay una asignación de ProcessReceipt. Seguir el flujo hasta la confirmación duradera y el tratamiento de duplicados.", "P1"),
]
MARK="<!-- roblox-director-audit-game-1 -->"
SKIP={".git",".agents",".claude",".codex",".roblox-director","node_modules","packages","serverpackages","__pycache__","directorplan"}
def redirected(path):
    info=path.lstat()
    return stat.S_ISLNK(info.st_mode) or bool(getattr(info,"st_file_attributes",0)&1024)

def collect(root, reviewed=None):
    if not root.is_dir():raise ValueError("Selecciona la carpeta del juego.")
    items=[]
    def add(area,title,source,action,priority,status):
        items.append(dict(area=area,title=title,source=source,action=action,priority=priority,status=status))
    hits=set()
    files=0
    binary=[]
    omitted=0
    def error(_):
        nonlocal omitted
        omitted+=1
    for base,dirs,names in os.walk(root,onerror=error):
        dirs[:]=sorted(n for n in dirs if n.lower() not in SKIP and not n.startswith(".") and not redirected(Path(base)/n))
        for n in sorted(names):
            p=Path(base)/n
            if n.startswith(".") or n in ("AuditoriaJuego.html","audit-game.review.json") or redirected(p):continue
            ext=p.suffix.lower()
            rel=p.relative_to(root).as_posix()
            if ext in (".rbxl",".rbxm",".rbxlx",".rbxmx",".blend",".fbx",".png",".jpg",".glb"):
                binary.append(rel)
                continue
            if ext not in (".lua",".luau",".md",".json"):continue
            if files>=2500 or p.stat().st_size>512000:
                omitted+=1
                continue
            try:lines=p.read_text(encoding="utf-8-sig").splitlines()
            except (UnicodeError,OSError):
                omitted+=1
                continue
            files+=1
            for area,title,pattern,action,priority in RULES:
                if title in hits:continue
                if (area in ("Código","UI","Rendimiento","Monetización"))!=(ext in (".luau",".lua")):continue
                for i,line in enumerate(lines,1):
                    if line.lstrip().startswith("--") and area!="Código":continue
                    if re.search(pattern,line):
                        hits.add(title)
                        add(area,title,f"{rel}:{i}",action,priority,"Señal para revisar" if priority.startswith("P") else "A favor")
                        break
    if reviewed is not None:
        if redirected(reviewed) or not reviewed.is_file() or reviewed.stat().st_size>512000:raise ValueError("Ficha de revisión inválida.")
        data=json.loads(reviewed.read_text(encoding="utf-8-sig"))
        if not isinstance(data,list):raise ValueError("La revisión requiere una lista.")
        for row in data:
            if not isinstance(row,dict) or row.get("area") not in AREAS or row.get("status") not in ("A favor","Falta","Arreglar","No aplica") or row.get("priority") not in ("P0","P1","P2","P3","Documental"):raise ValueError("Clasificación de revisión inválida.")
            if any(not isinstance(row.get(k),str) or not row[k].strip() for k in ("title","source","action")):raise ValueError("Falta evidencia o acción del hallazgo.")
            if row["status"] in ("Falta","Arreglar") and row["priority"]=="Documental":raise ValueError("Indicar prioridad del pendiente.")
            add(**{k:row[k] for k in ("area","title","source","action","priority","status")})
    for area,(title,action) in AREAS.items():
        if not any(i["area"]==area and i["title"]==title and i["status"]!="Señal para revisar" for i in items) and not any(i["area"]==area and i["status"]=="No aplica" for i in items):
            add(area,title,"Cobertura cualitativa pendiente",action,"Documental","Por inspeccionar")
    return dict(project=root.name,files=files,omitted=omitted,assets=binary[:40],assetCount=len(binary),items=items)

def render(data):
    h=escape
    def card(i):
        return '<article><small>'+h(i["area"]+" · "+i["status"]+" · "+i["priority"])+'</small><h3>'+h(i["title"])+'</h3><p>'+h(i["action"])+'</p><code>'+h(i["source"])+'</code></article>'
    ranked=sorted([i for i in data["items"] if i["status"] in ("Arreglar","Falta")],key=lambda i:i["priority"])
    sections="".join('<details open><summary>'+h(area)+'</summary>'+''.join(card(i) for i in data["items"] if i["area"]==area)+'</details>' for area in AREAS)
    return MARK+'<!doctype html><html lang="es"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Auditoría del juego</title><style>body{max-width:980px;margin:auto;padding:25px;background:#f5f4ec;color:#173b3d;font:17px/1.5 system-ui}article,details{background:white;padding:15px;margin:10px 0;border-radius:10px}article{border-left:4px solid #397b68}summary,h3{font-weight:700}summary{cursor:pointer}h3,p{margin:5px 0}code{overflow-wrap:anywhere}small{color:#3e615b}</style><main><h1>'+h(data["project"])+' · Auditoría del juego</h1><p>'+str(data["files"])+' archivos de texto leídos · '+str(data["assetCount"])+' recursos de inspección visual o de Studio · '+str(data["omitted"])+' entradas omitidas por límites o lectura.</p><h2>Qué arreglar primero</h2>'+(''.join(card(i) for i in ranked) or '<p>Pendiente de confirmar defectos o carencias. Consulta las señales por área para orientar la revisión.</p>')+'<h2>Estado por área</h2>'+sections+'<h2>Material para inspección</h2><ul>'+''.join('<li>'+h(p)+'</li>' for p in data["assets"])+'</ul></main></html>'

def deliver(root,write,improvements,journey_link):
    review=root/"audit-game.review.json"
    data=collect(root,review if review.exists() else None)
    data["improvements"]=improvements["items"]
    if not write:
        print(json.dumps(data,ensure_ascii=True,indent=2))
        return
    dest=root/"AuditoriaJuego.html"
    if dest.is_symlink() or dest.exists() and (redirected(dest) or not dest.is_file() or not dest.read_text(encoding="utf8").startswith(MARK)):
        raise ValueError("El nombre del panel ya pertenece a otro archivo.")
    with tempfile.NamedTemporaryFile(mode="w",encoding="utf8",dir=root,delete=False) as file:
        temp=Path(file.name)
        page=render(data)
        start=page.index("<h2>Qué arreglar primero</h2>")
        end=page.index("<h2>Estado por área</h2>",start)
        page=page[:start]+improvements["html"]+page[end:]
        if journey_link:
            page=page.replace("</main>",'<p><a href="DirectorPlan/Recorrido.html#mejoras">Abrir el Guided Journey</a></p></main>')
        file.write(page)
    try:os.replace(temp,dest)
    finally:temp.unlink(missing_ok=True)
    print(dest)
