"""Compare two matched collections of frame durations in milliseconds. Python 3.10+."""
import argparse,csv,math,json
from pathlib import Path

def summarize(samples,budget):
    if not samples or not math.isfinite(budget) or budget<=0 or any(x<=0 or not math.isfinite(x) for x in samples):
        raise ValueError("Se requieren intervalos y presupuesto finitos y positivos")
    ordered=sorted(samples)
    n=len(samples)
    slow=0
    streak=0
    worst=0
    for x in samples:
        if x>budget:
            slow+=1
            streak+=1
            worst=max(streak,worst)
        else:
            streak=0
    result={"n":n,"seconds":sum(samples)/1000,"over_pct":100*slow/n,"longest_run":worst,"max_ms":ordered[-1]}
    for q in [50,95,99]:
        result[f"p{q}_ms"]=ordered[math.ceil(n*q/100)-1]
    return result

def read(path):
    groups={}
    with Path(path).open(encoding="utf-8-sig",newline="") as f:
        reader=csv.DictReader(f)
        if reader.fieldnames!=["device","scene","series","ms"]:
            raise ValueError("Cabecera requerida: device,scene,series,ms")
        for row in reader:
            key=tuple(row[k].strip() for k in ("device","scene","series"))
            if not all(key) or None in row:raise ValueError("Fila incompleta o con columnas adicionales")
            groups.setdefault(key,[]).append(float(row["ms"]))
    if not groups:raise ValueError("Sin muestras")
    return groups

def compare(a,b,budget):
    if not a or a.keys()!=b.keys():raise ValueError("Las dos capturas deben incluir los mismos dispositivos, escenas y series")
    results=[]
    for key in sorted(a):
        first,second=summarize(a[key],budget),summarize(b[key],budget)
        results.append(dict(zip(("device","scene","series"),key)) | {"before":first,"after":second,"delta_p95_ms":second["p95_ms"]-first["p95_ms"],"delta_over_pp":second["over_pct"]-first["over_pct"]})
    return results

def tests():
    series=[10.0]*59+[410.0]
    result=summarize(series,1000/60)
    assert result["p95_ms"]==10 and result["p99_ms"]==410 and result["seconds"]==1
    assert summarize([20,20,10,30],16)["longest_run"]==2
    k=("phone","lobby","client")
    assert compare({k:[20]},{k:[15]},16)[0]["delta_over_pp"]==-100
    for bad in [[],[float("inf")],[float("nan")],[0],[-1]]:
        try:summarize(bad,16)
        except ValueError:continue
        raise AssertionError
    try:compare({k:[12]},{},16)
    except ValueError:pass
    else:raise AssertionError
    print("Percentiles, invalid samples, mismatched populations and streaks OK")

if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("files",nargs="*")
    cli.add_argument("--test",action="store_true")
    cli.add_argument("--budget-ms",type=float,default=1000/60)
    args=cli.parse_args()
    if args.test:tests()
    elif len(args.files)==2:
        try:print(json.dumps(compare(*map(read,args.files),args.budget_ms),ensure_ascii=False,indent=2))
        except (ValueError,OSError,TypeError,AttributeError) as e:cli.error(str(e))
    else:cli.error("Indica antes.csv despues.csv o --test")
