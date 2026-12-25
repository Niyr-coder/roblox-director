"""Offline timeline. UTC epoch seconds or seconds relative to a fixed origin."""
import sys

def phase(now,start,end,settle):
    if not start<end<=settle:
        raise ValueError("Se requiere inicio < cierre <= archivo")
    return "previa" if now<start else "abierto" if now<end else "liquidación" if now<settle else "archivo"

def decision(now,start,end,settle,admitted=None):
    p=phase(now,start,end,settle)
    if admitted is None:
        return "entrar" if p=="abierto" else "sin entrada"
    if not start<=admitted<end or admitted>now:
        return "revisar admisión"
    return "resolver" if now<settle else "conciliar pendientes"

if __name__=="__main__":
    if sys.argv[1:]==["--test"]:
        assert [phase(i,10,20,25) for i in (9,10,19,20,24,25)]==["previa","abierto","abierto","liquidación","liquidación","archivo"]
        for i in range(31):
            assert (decision(i,10,20,25)=="entrar")==(10<=i<20)
        assert decision(20,10,20,25,19)=="resolver"
        assert decision(25,10,20,25,19)=="conciliar pendientes"
        assert decision(20,10,20,25,20)=="revisar admisión"
        assert phase(20,10,20,20)=="archivo"
        print("phase and admission OK")
    elif len(sys.argv) in (5,6):
        args=list(map(int,sys.argv[1:]))
        print(phase(*args[:4]),decision(*args))
    else:
        print("plan.py ahora inicio cierre archivo [admisión]")
