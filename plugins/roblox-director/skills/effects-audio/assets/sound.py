"""Synthesize 48 kHz mono PCM cues and mixes. No assets or network required."""
from pathlib import Path
import random,math,wave,array,sys,json
from math import pi,sin,exp
rate=48000
out=Path(__file__).resolve().parent
def cue(length,fn,seed):
 rng=random.Random(seed)
 low=0
 result=[]
 for i in range(int(rate*length)):
  t=i/rate
  low=.79*low+.21*rng.uniform(-1,1)
  env=min(1,t/.002,max(0,(length-t)/.025))
  result.append(env*fn(t,low))
 return result
def tone(f,t):return sin(2*pi*t*f)
def save(name,values):
 peak=max(map(abs,values))
 assert .001<peak<.985,(name,peak)
 raw=array.array('h',[round(v*32767) for v in values])
 if sys.byteorder!='little':raw.byteswap()
 with wave.open(str(out/(name+'.wav')),'wb') as w:
  w.setparams((1,2,rate,0,'NONE','not compressed'));w.writeframes(raw.tobytes())
 return {'samples':len(values),'peakDBFS':round(20*math.log10(peak),2)}
def mix(dur,events):
 samples=[0.]*(rate*dur)
 for sec,key,gain in events:
  start=round(sec*rate)
  assert start+len(bank[key])<=len(samples)
  for i,v in enumerate(bank[key]):samples[start+i]+=v*gain
 return samples
bank={
'Air':cue(.46,lambda t,n:(.66*n+.076*tone(240+450*t,t))*sin(pi*t/.46)**2,1),
'Hit':cue(.43,lambda t,n:.59*sin(2*pi*(72*t+2.7*(1-exp(-41*t))))*exp(-13*t)+.53*n*exp(-26*t)+.19*tone(420,t)*exp(-35*t),2),
'Step':cue(.14,lambda t,n:(.31*tone(155,t)+.67*n)*exp(-31*t),3),
'No':cue(.26,lambda t,n:.32*tone(290-246*t,t)*exp(-11*t),4)}
for i,freq in enumerate([659.255,830.61,987.77]):
 bank['Chime'+str(i)]=cue(.79,lambda t,n:.29*(tone(freq,t)+.33*tone(2.006*freq,t)*exp(-6*t)+.16*tone(3*freq,t))*exp(-5.75*t),20+i)
schedule=[(8/24,'Air',1),(34/24,'Hit',1)]+[((42+i*4)/24,'Chime'+str(i),1) for i in range(3)]
bank['JumpMix']=mix(4,schedule)
bank['TrotMix']=mix(4,[(i*.5,'Step',.71+.09*(i%2)) for i in range(8)])
report={k:save(k,v) for k,v in bank.items()}
(out/'sound.json').write_text(json.dumps(dict(rate=rate,events=schedule,cues=report),indent=2))
print(report)
