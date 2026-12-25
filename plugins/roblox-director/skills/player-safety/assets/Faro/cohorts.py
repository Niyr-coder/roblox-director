"""Análisis local descriptivo. CSV agregado, sin red ni identificación individual."""
import csv
import json
import sys
from decimal import Decimal, InvalidOperation

FIELDS = "id,source,revision,age_days,impressions,new_players,activated,d7,cost_unit,net_unit,spend,net30,variable30".split(",")

def number(raw, count=False):
    if raw == "":
        return None
    if not isinstance(raw, str) or len(raw)>28:
        raise ValueError("Campo numérico inválido")
    try:
        x = Decimal(raw)
    except InvalidOperation as exc:
        raise ValueError("Número inválido") from exc
    if not x.is_finite() or abs(x)>10**15 or x.as_tuple().exponent < -8:
        raise ValueError("Fuera de rango")
    if count and (x<0 or x!=int(x)):
        raise ValueError("Conteo inválido")
    return x

def ratio(a,b):
    return None if a is None or not b else str(round(a/b,6))

def describe(row):
    if set(row) != set(FIELDS) or any(not isinstance(x,str) for x in row.values()):
        raise ValueError("Esquema inválido")
    if not all(row[k].strip() for k in ("id","source","revision")):
        raise ValueError("Falta contexto")
    age,imp,new,act,d7 = (number(row[k],True) for k in FIELDS[3:8])
    cost,net,var = (number(row[k]) for k in FIELDS[10:])
    if age is None or new is None or any(x is not None and x>new for x in (act,d7)):
        raise ValueError("Cohorte incoherente")
    if imp is not None and imp<new:
        raise ValueError("Se requieren altas atribuibles a esas impresiones")
    if any(x is not None and x<0 for x in (cost,var)):
        raise ValueError("Coste negativo")
    if cost is not None and not row["cost_unit"].strip():
        raise ValueError("Falta unidad de coste")
    if (net is not None or var is not None) and not row["net_unit"].strip():
        raise ValueError("Falta unidad de ingreso")
    same = bool(row["net_unit"].strip()) and row["cost_unit"]==row["net_unit"]
    mature = age>=30
    margin = None
    if same and mature and None not in (net,var,cost):
        margin = str(net-var-cost)
    return dict(id=row["id"],source=row["source"],revision=row["revision"],
                cost_unit=row["cost_unit"],net_unit=row["net_unit"],
                d7_mature=age>=7, d30_mature=mature, same_unit=same,
                new_per_impression=ratio(new,imp), activation=ratio(act,new),
                activated_per_impression=ratio(act,imp),
                d7_return=ratio(d7,new) if age>=7 else None,
                cost_per_new=ratio(cost,new),cost_per_activated=ratio(cost,act),
                net_over_spend30=ratio(net,cost) if same and mature else None,
                contribution30=margin)

def report(stream):
    reader = csv.DictReader(stream)
    if reader.fieldnames != FIELDS:
        raise ValueError("Cabecera inesperada")
    seen, results = set(), []
    for row in reader:
        result = describe(row)
        if result["id"] in seen:
            raise ValueError("ID de cohorte repetido")
        seen.add(result["id"])
        results.append(result)
    return results

if __name__ == "__main__":
    with open(sys.argv[1],encoding="utf-8-sig",newline="") as stream:
        print(json.dumps(report(stream),indent=2,allow_nan=False))
