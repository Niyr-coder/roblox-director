"""Local, offline CI entry point for PrismaPulse."""
import argparse,subprocess,sys,json
from pathlib import Path
from release import packet
base=Path(__file__).resolve().parents[2]
def main():
    cli=argparse.ArgumentParser()
    cli.add_argument('--out',required=True,type=Path)
    cli.add_argument('--revision',required=True)
    cli.add_argument('--rollback',required=True)
    cli.add_argument('--candidate',type=Path)
    opts=cli.parse_args()
    folder=opts.out.resolve()
    folder.mkdir(parents=True,exist_ok=False)
    candidate=opts.candidate.resolve() if opts.candidate else folder/'PrismaPulse.rbxl'
    if not opts.candidate:
        subprocess.run(['rojo','build','.','-o',str(candidate)],cwd=base/'release-engineering/assets/PrismaPulse',timeout=120,check=True)
    subprocess.run([sys.executable,'-B',str(base/'automated-qa/scripts/run.py'),'--pulse','--candidate',str(candidate),'--out',str(folder/'qa')],check=True,timeout=2400)
    result=packet(candidate,folder/'qa/report.json',opts.revision,opts.rollback)
    (folder/'review.json').write_text(json.dumps(result,indent=2),encoding='utf8')
    print('Local checks passed. External release:',result['decision'],result['sha256'])
if __name__=='__main__':main()
