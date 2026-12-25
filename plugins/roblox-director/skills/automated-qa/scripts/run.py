"""Rebuild the place and report evidence. Exit 0 local, 1 error, 2 release blocked."""
from pathlib import Path
import hashlib
import argparse,json,subprocess,sys,os,time,platform
import xml.etree.ElementTree as X
from datetime import datetime,timezone
here=Path(__file__).resolve().parent
skills=here.parents[1]
cwd=here.parent/'assets/PrismaLab'
pipeline=skills/'content-pipeline/scripts'
def run():
    global cwd
    p=argparse.ArgumentParser()
    p.add_argument('--out',type=Path,default=Path('qa-results'))
    p.add_argument('--candidate',type=Path,help="Also verify a supplied rbxl against sources")
    p.add_argument('--release',action='store_true',help="Fail closed when live checks are still pending")
    p.add_argument('--pulse',action='store_true')
    a=p.parse_args()
    if a.pulse:cwd=skills/'release-engineering/assets/PrismaPulse'
    digest=hashlib.sha256(a.candidate.read_bytes()).hexdigest() if a.candidate else None
    out=a.out.resolve()
    out.mkdir(parents=True,exist_ok=True)
    built=out/(cwd.name+'.rbxl')
    if a.candidate and a.candidate.resolve()==built: p.error("use a separate output folder")
    if not __debug__ or os.getenv("PYTHONOPTIMIZE"):p.error("Assertions must be enabled")
    data=[]
    def case(label,command):
        start=time.monotonic()
        try:
            r=subprocess.run(list(map(str,command)),cwd=cwd,timeout=90,text=True,encoding='utf8',errors='replace',capture_output=True)
            passed=r.returncode==0
            msg=(r.stdout+r.stderr).strip()
        except (OSError,subprocess.TimeoutExpired) as e:
            passed=False
            msg=str(e)
        msg=''.join(c for c in msg if ord(c)>=32 or c in '\r\n\t')[-6000:]
        data.append(dict(name=label,ok=passed,seconds=round(time.monotonic()-start,3),log=msg))
        print("PASS" if passed else "FAIL",label,flush=True)
        return passed
    py=[sys.executable,'-B']
    art=skills/'technical-art/scripts'
    case('technical-art',py+[art/'audit.py'])
    case('technical-art-negative',py+[art/'test_audit.py'])
    case('catalog',py+[pipeline/'assets.py','--runtime','Lumen.luau'])
    case('invalid-assets',py+[pipeline/'test_assets.py'])
    case('visual-comparator',py+[here/'compare.py','--test'])
    case('performance-parser',py+[skills/'performance-engineering/scripts/frames.py','--test'])
    case('skills',py+[skills/'studio/scripts/check_coverage.py'])
    case('format',['stylua','--check']+sorted(f.name for f in cwd.glob('*.luau') if f.name!='Lumen.luau'))
    case('types',['luau-lsp','analyze','--platform','standard']+sorted(f.name for f in cwd.glob('*.luau') if f.read_text(encoding='utf8').startswith('--!strict')))
    for f in ('test','integration','ops_test','schedule_test','load','property_test','visibility_test','companion_test'):
        case(f,['lune','run',f+'.luau'])
    if a.pulse:
        case('pulse_test',['lune','run','pulse_test.luau'])
        case('bruma',py+[skills/'blender-engineering/assets/Bruma/audit.py'])
        case('motion',['lune','run',skills/'advanced-animation/assets/Pulso/test.luau'])
        case('sfx',py+[skills/'effects-audio/assets/check.py'])
        case('faro',['lune','run',skills/'interface-systems/assets/Faro/test.luau'])
        case('marea',['lune','run',skills/'sprite-engineering/assets/Marea/test.luau',skills/'sprite-engineering/assets/Marea/atlas.json'])
        case('atlas24',py+[skills/'sprite-engineering/assets/Marea/check.py'])
        case('analytics',py+[skills/'game-analytics/scripts/test_cohorts.py'])
        case('release-tests',py+[skills/'release-engineering/scripts/test_release.py'])
    if case('build',['rojo','build','.','-o',built]):
        case('inspect',['lune','run','verify.luau',built])
    if a.candidate:case('candidate',['lune','run','verify.luau',a.candidate.resolve()])
    if a.candidate and hashlib.sha256(a.candidate.read_bytes()).hexdigest()!=digest:raise RuntimeError('candidate changed during QA')
    pending=['Studio and multiplayer','live permissions and DataStore','hardware and visual baseline','asset import and moderation','manual gameplay and rollback']
    failed=sum(not c['ok'] for c in data)
    summary=dict(candidate_sha256=digest,project=cwd.name,time=datetime.now(timezone.utc).isoformat(),platform=platform.system(),local='failed' if failed else 'passed',release='blocked',pending=pending,tests=data)
    xml=X.Element('testsuite',name=cwd.name,tests=str(len(data)+len(pending)),failures=str(failed),skipped=str(len(pending)))
    for c in data:
        el=X.SubElement(xml,'testcase',name=c['name'],time=str(c['seconds']))
        X.SubElement(el,'system-out' if c['ok'] else 'failure').text=c['log']
    for label in pending:X.SubElement(X.SubElement(xml,'testcase',name=label),'skipped',message='External evidence required')
    X.ElementTree(xml).write(out/'junit.xml',encoding='utf-8',xml_declaration=True)
    (out/'report.json').write_text(json.dumps(summary,indent=2,ensure_ascii=False),encoding='utf8')
    print(len(data)-failed,'passed;',failed,'failed;',len(pending),'pending; release blocked')
    return 1 if failed else 2 if a.release else 0
if __name__=='__main__':sys.exit(run())
