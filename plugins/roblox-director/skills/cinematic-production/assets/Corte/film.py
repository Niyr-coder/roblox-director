"""Generate both 12 s educational trailers. Requires ffmpeg, Pillow and the project source clips."""
from pathlib import Path
import sys,math,subprocess as sp,random,array,wave,json,os
from PIL import Image,ImageDraw,ImageFont
here=Path(__file__).resolve().parent
root=here.parents[2]
sys.path.insert(0,str(root/'sprite-engineering/assets/Marea'))
from draw import sprite,index
mix=root/'effects-audio/assets'
pulso=root/'advanced-animation/assets/Pulso'
rate=48000
pcm=[0.0]*(12*rate)
def note(t,pitch,vol,decay):
 freq=440*2**((pitch-69)/12)
 for j in range(min(int(decay*rate*4),len(pcm)-t*2000)):
  s=j/rate
  a=math.tau*s*freq
  pcm[t*2000+j]+=vol*min(1,j/220)*math.exp(-s/decay)*(math.sin(a)+.22*math.sin(a*2.003)+.06*math.sin(a*3))
def sample(f,name,duration):
 with wave.open(str(mix/(name+'.wav')),'rb') as w:
  assert w.getparams()[:3]==(1,2,48000)
  data=array.array('h',w.readframes(duration*2000))
  for k,x in enumerate(data):pcm[f*2000+k]+=x/32768*.71*min(1,(len(data)-k)/900)
for b,(bass,melody) in enumerate([(50,[74,78,81,85]),(47,[83,81,78,74]),(43,[79,83,86,81]),(45,[76,81,85,88]),(43,[83,81,79,74]),(50,[78,81,86,90])]):
 note(b*48,bass,.11,.71)
 for j,key in enumerate(melody):
  note(b*48+j*12,key,.085,.27)
  note(b*48+j*12+5,key-12,.037,.19)
sample(72,'TrotMix',48);sample(120,'JumpMix',96)
gain=.84/max(map(abs,pcm))
with wave.open(str(here/'score.wav'),'wb') as w:
 w.setparams((1,2,48000,0,'NONE',''))
 w.writeframes(array.array('h',(int(x*gain*32767*min(1,(len(pcm)-i)/18000)) for i,x in enumerate(pcm))).tobytes())
(here/'shots.json').write_text(json.dumps([[0,72,'pixel · ruta'],[72,120,'Pulso · trote'],[120,216,'Pulso · salto'],[216,288,'pixel · identidad']],ensure_ascii=False),encoding='utf8')
fontfile=os.getenv('MAREA_FONT','C:/Windows/Fonts/bahnschrift.ttf')
def scene(f,w,h):
 end=f>=216
 y=h-26
 r=random.Random(9)
 im=Image.new('RGB',(w,h))
 d=ImageDraw.Draw(im)
 for i in range(y):
  u=i/y
  d.line((0,i,w,i),fill=(int(17+64*u*u),int(26+100*u),int(59+97*u)))
 for i in range(83):
  x,z=r.randrange(w),r.randrange(y-18)
  c='#f8e6ae' if (i+f//7)%4==0 else '#799cb2'
  d.point((x,z),c)
  if i%14==0:
   d.line((x-1,z,x+1,z),c);d.line((x,z-1,x,z+1),c)
 mx=int(w*.85)-f//60
 my=y-57
 for radius,c in [(18,'#617d9c'),(16,'#f9bf91'),(14,'#ffe5ad')]:
  d.ellipse((mx-radius,my-radius,mx+radius,my+radius),c)
 for i in range(10):
  x=(r.randrange(w+50)-f//5)%(w+50)-25
  z=r.randrange(y-45,y-25)
  d.rectangle((x,z,x+18,z+1),'#8398ac')
  d.rectangle((x+4,z-1,x+12,z),'#adacb1')
 d.rectangle((0,y-23,w,y),'#266383')
 for i in range(80):
  z=r.randrange(y-23,y)
  x=(r.randrange(w)+f//(3+i%6))%w
  d.line((x,z,x+r.randrange(2,11),z),'#e3c794' if abs(x-mx)<9 else '#4f91a3')
 light=int(w*.22)-f//32
 d.polygon([(light-24,y-19),(light-9,y-27),(light+7,y-28),(light+24,y-19)],'#263754')
 d.polygon([(light-5,y-26),(light-3,y-49),(light+3,y-49),(light+5,y-26)],'#f0b598')
 d.rectangle((light-3,y-38,light+3,y-35),'#ce534a')
 d.rectangle((light-4,y-52,light+4,y-47),'#17304c')
 d.rectangle((light-2,y-51,light+2,y-49),'#fff8a9')
 d.polygon([(light-5,y-53),(light,y-57),(light+5,y-53)],'#eb694b')
 d.rectangle((0,y,w,h),'#142038')
 d.rectangle((0,y,w,y+2),'#67b4af')
 # Two ticks per drawing, two pixels per planted stride step.
 # Split displacement between the subject and the deck on the same tick.
 step=f//2 if not end else 0
 for x in range(-(step%24),w,24):
  d.rectangle((x,y+2,x+21,y+6),'#365471')
  d.rectangle((x+2,y+7,x+10,y+8),'#263750')
  d.line((x+13,y+2,x+21,y+2),'#eec59c')
  if x%24==0 and end:d.line((x+6,y+14,x+11,y+14),'#29465e')
 x=w//2 if end else w//2-18+step
 name='idle' if end else 'trot'
 d.ellipse((x-15,y-1,x+16,y+2),'#132039')
 pet=sprite(name,index(name,f))
 im.paste(pet,(x-24,y-43),pet)
 return im
for portrait in [False,True]:
 w,h=(648,1152) if portrait else (1152,648)
 target=here/('vertical.mp4' if portrait else 'wide.mp4')
 # 3D shots are fitted to the destination. Same timebase as the score.
 scale='scale=648:406,pad=648:1152:0:373:color=0x11213b' if portrait else 'scale=1152:720,crop=1152:648:0:36'
 pipe=sp.Popen(['ffmpeg','-y','-loglevel','error','-f','rawvideo','-pix_fmt','rgb24','-s',f'{w}x{h}','-r','24','-i','-','-i',str(here/'score.wav'),'-c:v','libx264','-threads','4','-crf','16','-pix_fmt','yuv420p','-movflags','+faststart','-c:a','aac','-b:a','160k',str(target)],stdin=sp.PIPE)
 def title(d,y,text,size,color,offset=0):
  font=ImageFont.truetype(fontfile,size)
  d.text((w//2+offset,y),text,fill=color,anchor='mm',font=font,stroke_width=2,stroke_fill='#152442')
 for f in range(288):
  if f in [72,120]:
   source='trot' if f==72 else 'jump'
   reader=sp.Popen(['ffmpeg','-loglevel','error','-i',str(pulso/(source+'.mp4')),'-vf',scale+',hflip','-frames:v','48' if f==72 else '96','-f','rawvideo','-pix_fmt','rgb24','-'],stdout=sp.PIPE)
  if 72<=f<216:
   frame=Image.frombytes('RGB',(w,h),reader.stdout.read(w*h*3))
   if f in [119,215]:assert reader.wait()==0
   if portrait:
    d=ImageDraw.Draw(frame)
    title(d,264,'02    /    TROTE' if f<120 else '03    /    SALTO',38,'#ffd693')
    title(d,873,'BRUMA     ·     ESTUDIO 3D',27,'#a8eada')
  else:
   frame=scene(f,w//6,h//6).resize((w,h),Image.Resampling.NEAREST)
   d=ImageDraw.Draw(frame)
   close=f>=216
   t=f-216 if close else f
   y=222 if portrait else 91
   if close:
    for j,ch in enumerate('BRUMA'):
     k=min(1,max(0,(t-2*j)/9))
     if k>0:title(d,int(y-54*(1-k)**3),ch,95 if portrait else 104,'#fff2d0',(j-2)*91)
    if t>13:title(d,y+80,'ESTUDIO DE ANIMACIÓN',27,'#9ff5df')
   else:
    title(d,y,'SIGUE LA LUZ',58 if portrait else 68,'#fff2d0',int(-64*(1-min(1,t/12))**3))
    if portrait:title(d,y+82,'01    /    PÍXELES',28,'#a8eada')
  pipe.stdin.write(frame.tobytes())
 pipe.stdin.close()
 assert pipe.wait()==0
 print(target.name,flush=True)

