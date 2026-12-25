"""Comparar dos reglas de coste con números aleatorios comunes. Python 3.10+."""
import argparse, random, math, json

def simular(cobro, prob=.75, inicial=0, meta=96, premio=40, coste=6,
            segundos=90, limite=20, n=10000, semilla=42):
    if cobro not in ("entrada","exito") or not 0<=prob<=1 or min(inicial,coste,premio)<0 or min(meta,limite,n,segundos)<1:
        raise ValueError("Parámetros fuera de rango")
    tiempos=[]
    bloqueos=0
    for jugador in range(n):
        rng=random.Random(semilla+jugador)
        saldo=inicial
        turnos=0
        while saldo<meta and turnos<limite:
            if cobro=="entrada":
                if saldo<coste:
                    bloqueos+=1
                    break
                saldo-=coste
            turnos+=1
            if rng.random()<prob:
                saldo+=premio if cobro=="entrada" else max(0,premio-coste)
        if saldo>=meta:
            tiempos.append(turnos*segundos)
    tiempos.sort()
    def percentil(p):
        return tiempos[math.ceil(len(tiempos)*p)-1] if tiempos else None
    return dict(cobro=cobro,inicial=inicial,simulaciones=n,logran_meta=len(tiempos),
                sin_saldo_para_entrar=bloqueos,pendientes_al_limite=n-bloqueos-len(tiempos),
                mediana_segundos_exitos=percentil(.5),p90_segundos_exitos=percentil(.9))

if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    for key,val in dict(prob=.75,inicial=0,meta=96,premio=40,coste=6,segundos=90,limite=20,n=10000,semilla=42).items():
        cli.add_argument("--"+key,type=type(val),default=val)
    args=vars(cli.parse_args())
    print(json.dumps([simular(m,**args) for m in ("entrada","exito")],indent=2))

