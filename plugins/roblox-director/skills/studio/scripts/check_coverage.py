"""Revisión documental opcional. Solo ejecutar por indicación expresa."""
from pathlib import Path
import json
import re
import sys

def check(root):
    base = root / "studio" / "references"
    doc = json.loads((base / "registro.json").read_text(encoding="utf8"))
    rows = doc["guides"]
    ids = {g["slug"] for g in rows}
    actual = {f.parent.name for f in root.glob("*/SKILL.md")}
    errors = []
    if len(rows) != len(ids):
        errors.append("Identificador de guía repetido")
    if ids != actual:
        errors.append("Diferencia entre índice y carpetas " + str(sorted(ids ^ actual)))
    areas = {a["id"] for a in doc["areas"]}
    if areas != {str(i).zfill(2) for i in range(1,46)} or len(doc["areas"]) != len(areas):
        errors.append("Serie de áreas de la edición 0.35")
    if {a for g in rows if g["role"]=="principal" for a in g["areas"]} != areas:
        errors.append("Área sin guía principal o fuera de catálogo")
    if len(set(doc["capabilities"])) != 8:
        errors.append("Revisar las ocho capacidades")
    for k in doc["capabilities"] + ["control-pruebas","permisos","protocolo","indice","recorridos"]:
        if not (base / (k + ".md")).is_file():
            errors.append("Falta " + k)
    index = (base / "indice.md").read_text(encoding="utf8")
    for row in rows:
        n = row["slug"]
        if not re.fullmatch("[a-z0-9-]+",n) or n not in actual:
            errors.append("Nombre no disponible " + n)
            continue
        text = (root / n / "SKILL.md").read_text(encoding="utf8")
        if "name: " + n not in text.split("---")[1] or "../../" + n + "/SKILL.md" not in index:
            errors.append(n + " identidad o índice")
        if not row["areas"] or not set(row["areas"]) <= areas or not row["output"] or not row["intent"]:
            errors.append(n + " responsabilidad")
        for key in ["permisos","protocolo","indice"]:
            if "../studio/references/" + key + ".md" not in text:
                errors.append(n + " sin " + key)
        for edge in row["consult"]:
            target = edge["target"]
            if target not in ids or target == n or not edge["when"].strip() or "../" + target + "/SKILL.md" not in text:
                errors.append(n + " relevo " + target)
    return len(rows),errors

if __name__ == "__main__":
    count, issues = check(Path(__file__).resolve().parents[2])
    print(count, "guías", len(issues), "incidencias documentales")
    print(*issues, sep="\n")
    sys.exit(int(bool(issues)))
