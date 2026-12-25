"""Compare two nested first-session funnels. Python 3.10+, no packages."""
from argparse import ArgumentParser
import json

def rates(counts):
    if len(counts)!=5 or any(type(n) is not int or n<0 for n in counts) or any(b>a for a,b in zip(counts,counts[1:])):
        raise ValueError("Expected 5 non-increasing counts of unique eligible people")
    def ratio(b,a):return b/a if a else None
    entry,attempt,success,transfer,replay=counts
    return {name:ratio(b,a) for name,b,a in [
        ("attempt/entry",attempt,entry),("success/attempt",success,attempt),
        ("transfer/success",transfer,success),("replay/transfer",replay,transfer),
        ("success/entry",success,entry),("transfer/entry",transfer,entry),("replay/entry",replay,entry)]}

def compare(a,b):
    first,second=rates(a),rates(b)
    return {k:{"A":a,"B":second[k],"change_pp":None if a is None or second[k] is None else round(100*(second[k]-a),4)} for k,a in first.items()}

if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("--a",type=int,nargs=5,required=True)
    p.add_argument("--b",type=int,nargs=5,required=True)
    args=p.parse_args()
    try:print(json.dumps(compare(args.a,args.b),indent=2))
    except ValueError as e:p.error(str(e))

