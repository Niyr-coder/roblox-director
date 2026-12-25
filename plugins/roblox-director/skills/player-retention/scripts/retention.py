"""Modelo propio de fechas completas. Ejecutar con --test o archivo.csv AAAA-MM-DD."""
import csv, sys, math
from collections import defaultdict
from datetime import date, timedelta
from io import StringIO

def wilson(r,n):
    if not n: return None
    z=1.95996398454
    p=r/n
    den=1+z*z/n
    m=(p+z*z/(2*n))/den
    h=z*math.sqrt((p*(1-p)+z*z/(4*n))/n)/den
    return max(0,m-h),min(1,m+h)

def analyse(stream,cut,missing=()):
    rows=csv.DictReader(stream)
    if rows.fieldnames!=['key','first','active','channel']:
        raise ValueError("Se requieren key,first,active,channel en ese orden")
    users={}
    for i,row in enumerate(rows,2):
        if None in row or not all(x and x.strip() for x in row.values()):
            raise ValueError(f"Fila incompleta {i}")
        k=row['key'].strip()
        first=date.fromisoformat(row['first'])
        day=date.fromisoformat(row['active'])
        src=row['channel'].strip()
        if not first<=day<=cut or first in missing or day in missing:
            raise ValueError(f"Fecha incoherente en fila {i}")
        f,c,days=users.setdefault(k,(first,src,set()))
        if (f,c)!=(first,src): raise ValueError(f"Cohorte variable en fila {i}")
        days.add((day-first).days)
    groups=defaultdict(list)
    for f,c,days in users.values():
        if 0 not in days: raise ValueError("Falta alta D0 en el archivo")
        groups[f,c].append(days)
    result={}
    for (f,c),records in sorted(groups.items()):
        for label,window in [('D1',[1]),('D7',[7]),('D30',[30]),('D1-D7',range(1,8))]:
            dates={f+timedelta(days=i) for i in window}
            n=len(records)
            status='pendiente' if max(dates)>cut else 'sin cobertura' if dates.intersection(missing) else 'madura'
            count=sum(bool(days.intersection(window)) for days in records) if status=='madura' else None
            result[f,c,label]=(n,count,status)
    return result

def test():
    f=date(2026,1,1)
    head='key,first,active,channel\n'
    a='a,2026-01-01,2026-01-01,base\n'
    b='b,2026-01-01,2026-01-01,base\n'
    visit='b,2026-01-01,2026-01-08,base\n'
    raw=head+a+b+visit+visit
    def run(data=raw,cut=7,missing=()):
        return analyse(StringIO(data),f+timedelta(days=cut),missing)
    def metric(d,k):return d[f,'base',k]
    assert metric(run(),'D1')==(2,0,'madura')
    assert metric(run(),'D7')==(2,1,'madura')
    assert metric(run(),'D30')==(2,None,'pendiente')
    assert metric(run(),'D1-D7')==(2,1,'madura')
    assert metric(run(cut=30),'D30')==(2,0,'madura')
    assert metric(run(missing=[date(2026,1,3)]),'D1-D7')[2]=='sin cobertura'
    assert metric(run(missing=[date(2026,1,3)]),'D7')[1]==1
    assert run(head)=={}
    assert wilson(0,0) is None
    assert abs(wilson(2,10)[0]-.05668)<.0001
    for bad in [head+visit,head+a+a.replace('base','otro'),head+a.replace('01-01','02-01'),head+a.replace(',base',','),head+a.replace('01-01,base','01-09,base')]:
        try:run(bad)
        except ValueError:continue
        raise AssertionError('Se esperaba rechazar la entrada')
    print("15 comprobaciones correctas")

if __name__=='__main__':
    if sys.argv[1:]==['--test']:test()
    elif len(sys.argv)>=3:
        with open(sys.argv[1],encoding='utf-8-sig',newline='') as stream:
            result=analyse(stream,date.fromisoformat(sys.argv[2]),set(map(date.fromisoformat,sys.argv[3:])))
        for key,(n,r,status) in result.items():
            print(*key,status,'n=',n,'retornos=',r, 'tasa e IC95%=',(round(r/n,5),tuple(round(x,5) for x in wilson(r,n))) if r is not None else '—')
    else:sys.exit("Uso: retention.py --test | archivo.csv corte [fechas_sin_cobertura ...]")
