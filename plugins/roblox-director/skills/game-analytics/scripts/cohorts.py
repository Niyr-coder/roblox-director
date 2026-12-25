"""Offline analysis of synthetic fixtures, independent of Roblox dashboard exports."""
import sqlite3,csv,json,sys,tempfile,math
from pathlib import Path
from datetime import date,timedelta
FILE=Path(__file__).resolve().parents[1]/'assets/sessions.csv'
HEADER=['session','subject','day','arm','step','seconds','earned','spent','revenue','error']
def ratio(n,d):return n/d if d else None
def compare(a,b):
    na,xa=a
    nb,xb=b
    if not (0<=xa<=na and 0<=xb<=nb):raise ValueError('invalid counts')
    if min(na,nb)==0:return {'status':'missing arm'}
    pa,pb=xa/na,xb/nb
    srm=math.erfc(abs(na-nb)/math.sqrt(2*(na+nb)))
    result=dict(delta=pb-pa,srm_p=srm,status='sample mismatch' if srm<.01 else 'descriptive')
    if min(xa,na-xa,xb,nb-xb)>=10 and srm>=.01:
        margin=1.96*math.sqrt(pa*(1-pa)/na+pb*(1-pb)/nb)
        result['approx95']=[pb-pa-margin,pb-pa+margin]
    return result
def run(file,cut):
    date.fromisoformat(cut)
    with tempfile.TemporaryDirectory() as tmp:
        db=sqlite3.connect(str(Path(tmp)/'events.db'))
        try:return compute(db,file,cut)
        finally:db.close()
def compute(db,file,cut):
    db.execute('CREATE TABLE s(id TEXT PRIMARY KEY,u TEXT,d TEXT,a TEXT,k INT,t INT,src INT,sink INT,rev INT,err INT)')
    duplicates=0
    with open(file,encoding='utf-8-sig',newline='') as stream:
        reader=csv.reader(stream)
        if next(reader,[])!=HEADER:raise ValueError('schema')
        for row in reader:
            if len(row)!=10:raise ValueError('columns')
            sid,u,d,arm=row[:4]
            nums=list(map(int,row[4:]))
            if not sid or not u or arm not in ('A','B') or date.fromisoformat(d).isoformat()!=d or d>cut or not 1<=nums[0]<=4 or min(nums)<0 or nums[-1]>1:raise ValueError('domain')
            vals=(sid,u,d,arm,*nums)
            if not db.execute('INSERT OR IGNORE INTO s VALUES(?,?,?,?,?,?,?,?,?,?)',vals).rowcount:
                if db.execute('SELECT * FROM s WHERE id=?',(sid,)).fetchone()!=vals:raise ValueError('conflicting duplicate')
                duplicates+=1
    db.execute('CREATE INDEX ix ON s(u,d)')
    if db.execute('SELECT u FROM s GROUP BY u HAVING min(a)<>max(a) LIMIT 1').fetchone():raise ValueError('cross-arm contamination')
    db.execute('CREATE TEMP TABLE users AS SELECT u,min(d) d,min(a) a,max(rev>0) pay FROM s GROUP BY u')
    n,payers=db.execute('SELECT count(*),sum(pay) FROM users').fetchone()
    if not n:raise ValueError('empty cohort')
    count,time,src,sink,revenue,err=db.execute('SELECT count(*),sum(t),sum(src),sum(sink),sum(rev),sum(err) FROM s').fetchone()
    funnel=[db.execute('SELECT count(*) FROM s WHERE k>=?',(i,)).fetchone()[0] for i in range(1,5)]
    ret={}
    for days in (1,7,30):
        mature,back=db.execute("""SELECT count(*),coalesce(sum(exists(SELECT 1 FROM s WHERE s.u=users.u AND s.d=date(users.d,?))),0) FROM users WHERE d<=?""",('+'+str(days)+' days',(date.fromisoformat(cut)-timedelta(days=days)).isoformat())).fetchone()
        ret['D'+str(days)]=dict(mature=mature,returned=back,rate=ratio(back,mature))
    arms={}
    for arm in ('A','B'):
        arms[arm]=db.execute("""SELECT count(*),coalesce(sum(exists(SELECT 1 FROM s WHERE s.u=users.u AND s.d=users.d AND k=4)),0) FROM users WHERE a=?""",(arm,)).fetchone()
    return dict(subjects=n,sessions=count,duplicates=duplicates,funnel=funnel,retention=ret,arms=arms,experiment=compare(arms['A'],arms['B']),meanSeconds=time/count,errorSessions=err/count,netLights=src-sink,payerRate=payers/n,ARPU=revenue/n,ARPPU=ratio(revenue,payers))
if __name__=='__main__':
    if len(sys.argv) not in (1,3):sys.exit('cohorts.py [sessions.csv YYYY-MM-DD]')
    print(json.dumps(run(*sys.argv[1:]) if len(sys.argv)>1 else run(FILE,'2026-04-08'),indent=2))
