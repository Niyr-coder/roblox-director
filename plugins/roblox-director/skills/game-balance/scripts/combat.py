"""TTK discreto con impactos independientes. Python 3.10+, sin red ni dependencias."""
import argparse
from math import isfinite,isclose

def combat(hp=100,damage=25,mag=4,gap=250,reload=1500,hit=80,shots=100):
    if not all(type(x) is int and x>0 for x in (hp,damage,mag,gap,shots)) or shots>5000:
        raise ValueError("Vida, daño, cargador, intervalo y horizonte deben ser positivos. Máximo 5000 tiros.")
    if type(reload) is not int or reload<0 or not isfinite(hit) or not 0<=hit<=100:
        raise ValueError("Pausa adicional en ms no negativa, precisión de 0 a 100")
    n=(hp+damage-1)//damage
    def time(k):return (k-1)*gap+((k-1)//mag)*reload
    p=hit/100
    # Masa de probabilidad para cada número de aciertos aún insuficiente.
    cdf=0.0
    q=[None,None]
    if n<=shots and p>0:
        states=[1.0]+[0.0]*(n-1)
        for k in range(1,shots+1):
            cdf+=states[-1]*p
            for j in range(min(k,n-1),0,-1):
                states[j]=states[j]*(1-p)+states[j-1]*p
            states[0]*=1-p
            for i,t in enumerate((.5,.9)):
                if q[i] is None and cdf>=t-1e-12:q[i]=time(k)
        assert isclose(cdf+sum(states),1,abs_tol=1e-9)
    return dict(hits=n,ideal_ms=time(n),dps=1000*damage*mag/(mag*gap+reload),
                p50_ms=q[0],p90_ms=q[1],by_limit=min(cdf,1.0))

def test():
    assert combat()['ideal_ms']==750
    assert combat(damage=24)['ideal_ms']==2500
    assert combat(hp=96,damage=24)['hits']==4
    assert combat(hp=1)['ideal_ms']==0
    assert combat(hit=100)['p90_ms']==750
    assert combat(hit=0)['p50_ms'] is None
    assert combat(shots=3)['by_limit']==0
    assert isclose(combat(shots=4)['by_limit'],.4096)
    assert isclose(combat(shots=5)['by_limit'],.73728)
    assert combat()['p50_ms']==2500
    assert combat()['dps']==40
    assert combat(mag=1,reload=100)['ideal_ms']==1050
    for bad in [dict(hp=0),dict(damage=0),dict(mag=0),dict(hit=101),dict(reload=-1),dict(shots=5001)]:
        try:combat(**bad)
        except ValueError:continue
        raise AssertionError(bad)
    print("18 comprobaciones correctas")

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--test",action="store_true")
    for name,default in zip(["hp","damage","mag","gap","reload","hit","shots"],[100,25,4,250,1500,80,100]):
        parser.add_argument("--"+name,type=int,default=default)
    args=vars(parser.parse_args())
    if args.pop("test"):test()
    else:print(combat(**args))
