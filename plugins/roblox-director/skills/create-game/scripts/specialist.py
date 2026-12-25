"""Preparar el encargo seleccionado y registrar una edición hecha por el especialista."""
import hashlib
import json
import os
from pathlib import Path
import runpy
import tempfile
from datetime import datetime, timezone

def assignment(root, state):
    review=root/"audit-game.review.json"
    module=runpy.run_path(str(Path(__file__).with_name("mejoras.py")))
    if not review.exists():return {"status":"sin_seleccion"}
    before=review.read_bytes() if not review.is_symlink() else None
    if before is None:raise ValueError("Revisión redirigida")
    items=module["plan"](root,state)
    if before!=review.read_bytes():raise ValueError("La revisión cambió durante la lectura.")
    saved=[i for i in items if i.get("handoff")]
    selected=[i for i in saved if i["handoff"].get("selected") is True]
    if not selected and not any("selected" in i["handoff"] for i in saved):
        selected=saved  # Compatibilidad RC6 solo cuando el relevo es inequívoco.
    if len(selected)!=1:return {"status":"seleccion_ambigua" if selected else "sin_seleccion"}
    item=selected[0]
    hand=item["handoff"]
    if any(hand.get(k)!=item[k] for k in ("source","action","criterion")):
        return {"status":"revisar_alcance","id":item["id"]}
    if item["pendingDependencies"] or item["status"]!="Por corregir" or item["taskState"] in ("blocked","waiting"):
        return {"status":"pendiente_o_bloqueado","id":item["id"]}
    owner=module["OWNERS"][item["area"]][0]
    return {"status":"lista","id":item["id"],"root":str(root),"specialist":owner,
            "revision":hashlib.sha256(before).hexdigest(),"finding":item}

def close(root,state,receipt):
    """Escritura local de revisión. Usar un solo editor del archivo por proyecto."""
    file=root/"audit-game.review.json"
    lock=root/".director-improvement.lock"
    with lock.open("x",encoding="utf8") as stream:stream.write("Registro en curso")
    temp=None
    try:
        active=assignment(root,state)
        if active["status"]!="lista" or any(active[k]!=receipt.get(k) for k in ("root","id","revision")):
            raise ValueError("El encargo cambió. Conciliar selección y cambios ya aplicados.")
        for key in ("build","summary","pending"):
            if not isinstance(receipt.get(key),str) or not receipt[key].strip():raise ValueError("Falta "+key)
        files=receipt.get("files")
        if not isinstance(files,list) or not files:raise ValueError("Indicar archivos del cambio.")
        for name in files:
            if not isinstance(name,str) or Path(name).is_absolute() or ".." in Path(name).parts or not (root/name).resolve().is_relative_to(root):
                raise ValueError("Ruta fuera de la raíz.")
        original=file.read_bytes()
        if hashlib.sha256(original).hexdigest()!=active["revision"]:raise ValueError("La revisión avanzó.")
        rows=json.loads(original.decode("utf-8-sig"))
        row=next(r for r in rows if r.get("id")==active["id"] or (not r.get("id") and r.get("area")==active["finding"]["area"] and r.get("title")==active["finding"]["title"]))
        for key in ("verification","fix"):
            if row.get(key):row.setdefault(key+"History",[]).append(row.pop(key))
        row["repairSteps"]=row.pop("handoff")["notes"]
        row.update(id=active["id"],specialist=active["specialist"],fix=dict(build=receipt["build"],evidence=receipt["summary"]+" · "+", ".join(files),files=files,pending=receipt["pending"],at=datetime.now(timezone.utc).isoformat()))
        with tempfile.NamedTemporaryFile(mode="w",encoding="utf8",dir=root,delete=False) as stream:
            temp=Path(stream.name)
            json.dump(rows,stream,ensure_ascii=False,indent=2)
        if file.read_bytes()!=original:raise ValueError("Otro editor modificó la revisión.")
        os.replace(temp,file)
        return {"status":"corregida_pendiente_de_verificar","id":row["id"],"pending":receipt["pending"]}
    finally:
        if temp:temp.unlink(missing_ok=True)
        lock.unlink(missing_ok=True)
