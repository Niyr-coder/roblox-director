"""Check the generated PCM fixtures, no network or sound device."""
from pathlib import Path
import wave,array,sys,json
folder=Path(__file__).resolve().parent
if not __debug__:raise SystemExit('Assertions required')
report=json.loads((folder/'sound.json').read_text())
assert report['rate']==48000
bank={}
for name in ['Air','Hit','Step','No','Chime0','Chime1','Chime2','JumpMix','TrotMix']:
 with wave.open(str(folder/(name+'.wav')),'rb') as stream:
  assert stream.getparams()[:3]==(1,2,48000)
  frames=stream.getnframes()
  assert frames==report['cues'][name]['samples']
  samples=array.array('h',stream.readframes(frames))
  if sys.byteorder!='little':samples.byteswap()
  assert len(samples)==frames and 500<max(map(abs,samples))<32766
  assert abs(samples[0])<5 and abs(samples[-1])<500
  bank[name]=samples
assert len(bank['JumpMix'])==len(bank['TrotMix'])==192000
for track,events in [('JumpMix',[(8,'Air',1),(34,'Hit',1),(42,'Chime0',1),(46,'Chime1',1),(50,'Chime2',1)]),('TrotMix',[(12*i,'Step',.71+.09*(i%2)) for i in range(8)])]:
 expected=[0.]*192000
 for frame,key,gain in events:
  for i,v in enumerate(bank[key]):expected[frame*2000+i]+=v*gain
 assert max(abs(a-b) for a,b in zip(expected,bank[track]))<=2
print('7 cues and 2 masters, 48000 Hz, sync 8/34/42/46/50 and eight paw contacts OK')
