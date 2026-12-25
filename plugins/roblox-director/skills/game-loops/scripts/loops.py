"""Una fila por primera oportunidad elegible observada. Datos sintéticos por defecto."""
import csv,sys
from io import StringIO
from pathlib import Path

def describe(stream):
    rows=csv.DictReader(stream)
    if rows.fieldnames!=['key','outcome','choice','started']:
        raise ValueError("Cabecera inválida")
    seen=set()
    d=dict.fromkeys(('entries','won','failed','unfinished','offered','chose','voluntary','auto','retry'),0)
    for i,r in enumerate(rows,2):
        if None in r or not all(x and x.strip() for x in r.values()):raise ValueError(i)
        key,out,choice,started=(x.strip() for x in r.values())
        if key in seen or out not in ('won','failed','unfinished') or started not in ('0','1'):raise ValueError(i)
        seen.add(key)
        if choice not in {'won':('again','exit','auto','none','idle'),'failed':('retry','exit','none','idle'),'unfinished':('none',)}[out]:
            raise ValueError(i)
        if started=='1' and choice not in ('again','auto','retry'):raise ValueError(i)
        d['entries']+=1
        d[out]+=1
        d['offered']+=out=='won' and choice in ('again','exit','idle')
        d['chose']+=choice=='again'
        if started=='1':d[{'again':'voluntary','auto':'auto','retry':'retry'}[choice]]+=1
    def ratio(a,b):return d[a]/d[b] if d[b] else None
    d['choice_per_offer']=ratio('chose','offered')
    d['voluntary_per_entry']=ratio('voluntary','entries')
    d['start_per_choice']=ratio('voluntary','chose')
    return d

def test():
    h='key,outcome,choice,started\n'
    def read(x):return describe(StringIO(h+x))
    d=read('a,won,again,1\nb,won,again,0\nc,won,exit,0\nd,won,auto,1\ne,failed,retry,1\nf,unfinished,none,0\ng,won,idle,0')
    assert d['entries']==7
    assert d['offered']==4
    assert d['choice_per_offer']==.5
    assert d['voluntary_per_entry']==1/7
    assert d['start_per_choice']==.5
    assert d['retry']==d['auto']==1
    assert read('')['voluntary_per_entry'] is None
    assert read('a,won,none,0')['choice_per_offer'] is None
    for case in ('a,won,exit,1','a,failed,again,1','a,unfinished,none,1','a,won,none,0\na,won,none,0','a,won,none,','a,won,none,2'):
        try:read(case)
        except ValueError:continue
        raise AssertionError(case)
    print('14 comprobaciones correctas')

if __name__=='__main__':
    if sys.argv[1:]==['--test']:test()
    else:
        path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parents[1]/'assets/demo.csv'
        with path.open(encoding='utf-8-sig',newline='') as f:
            for k,v in describe(f).items():print(k,v if v is not None else 'Sin dato')
