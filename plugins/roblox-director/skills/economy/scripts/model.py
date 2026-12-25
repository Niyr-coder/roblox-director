"""Distribución de primera llegada. Ejecutar con Python 3.10+. Sin datos de usuarios."""
from collections import defaultdict
from math import isclose

def model(p=.75, start=0, goal=96, prize=40, fee=6, prepay=False, steps=12):
    if not 0 <= p <= 1 or not all(type(x) is int and x>=0 for x in (start,goal,prize,fee,steps)) or fee>prize or steps>500:
        raise ValueError("Revisa tasas, unidades enteras, coste y horizonte (0–500)")
    live={start:1.0}
    done=blocked=0.
    result=[]
    for i in range(steps+1):
        future=defaultdict(float)
        for cash,mass in live.items():
            if cash>=goal:
                done+=mass
            elif prepay and cash<fee:
                blocked+=mass
            else:
                if p: future[cash+prize-fee]+=mass*p
                if p<1: future[cash-(fee if prepay else 0)]+=mass*(1-p)
        active=sum(future.values())
        assert isclose(done+blocked+active,1,abs_tol=1e-10)
        result.append((i,done,blocked,active))
        live=future
    return result

if __name__=="__main__":
    rows=model()
    assert rows[3][1]==.75**3
    assert rows[4][1]==.73828125
    assert model(prepay=True)[0][2]==1
    assert model(start=6,prepay=True)[1][2]==.25
    assert model(p=0)[-1][3]==1
    assert model(p=1)[3][1]==1
    assert model(start=96,prepay=True)[0][1]==1
    assert model(prize=6)[-1][3]==1
    assert model(goal=0,steps=0)[0][1]==1
    for r in rows: print(*r)
    print("9 comprobaciones correctas. Columnas: ciclo, meta acumulada, bloqueo, en curso")
