"""Prepare an offline review packet. Never publishes or obtains credentials."""
from pathlib import Path
import hashlib,json,sys,argparse
CHECKS=set('technical-art technical-art-negative catalog invalid-assets visual-comparator performance-parser skills format types test integration ops_test schedule_test load property_test visibility_test companion_test pulse_test bruma motion sfx faro marea atlas24 analytics release-tests build inspect candidate'.split())
def sha(file):
    h=hashlib.sha256()
    with file.open('rb') as f:
        for block in iter(lambda:f.read(1048576),b''):h.update(block)
    return h.hexdigest()
def packet(candidate,report,revision,rollback):
    if not revision.strip() or not rollback.strip() or revision==rollback:raise ValueError('identify current and distinct previous revisions')
    if candidate.suffix!='.rbxl' or not candidate.stat().st_size:raise ValueError('candidate')
    digest=sha(candidate)
    data=json.loads(report.read_bytes())
    if data.get('candidate_sha256')!=digest or data.get('project')!='PrismaPulse':raise ValueError('wrong build')
    tests=data['tests']
    if len(tests)!=len(CHECKS) or {t['name'] for t in tests}!=CHECKS or not all(t['ok'] is True for t in tests) or data['local']!='passed':raise ValueError('CI failed or incomplete')
    if data['release']!='blocked' or not data['pending']:raise ValueError('expected independent human review')
    return dict(schema=1,revision=revision,rollback=rollback,sha256=digest,report_sha256=sha(report),target='offline',decision='BLOCKED',outstanding=data['pending'],additional=['verify source provenance and target universe/place','validate telemetry and baseline in private staging','authorize promotion and rehearse recovery'])
def assess(rows):
    # Synthetic policy, independent non-overlapping windows. 1%, 5%, 25%, 100%.
    wave=0
    previous=-1
    for row in rows:
        if wave==4:raise ValueError('plan finished')
        seq,exposure,n,bad,loss,complete=row
        if not all(type(x) is int and x>=0 for x in row) or seq<=previous or bad>n or complete>n or exposure!=[1,5,25,100][wave]:raise ValueError('invalid window')
        previous=seq
        if loss:return 'CONTAIN'
        if n<500:return 'HOLD'
        if bad*100>n or complete*100<30*n:return 'PAUSE'
        wave+=1
    return 'REVIEW' if wave==4 else 'HOLD'
if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('candidate',type=Path)
    parser.add_argument('report',type=Path)
    parser.add_argument('--revision',required=True)
    parser.add_argument('--rollback',required=True)
    parser.add_argument('--require-release',action='store_true')
    args=parser.parse_args()
    try:print(json.dumps(packet(args.candidate,args.report,args.revision,args.rollback),indent=2))
    except (OSError,ValueError,KeyError,TypeError,AttributeError) as err:
        print('BLOCKED:',err,file=sys.stderr)
        sys.exit(1)
    sys.exit(2 if args.require_release else 0)
