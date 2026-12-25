"""Build both H.264 examples from the rendered frames, verify streams and decode each file."""
import json,sys,subprocess,shutil
from pathlib import Path
here=Path(__file__).resolve().parent
sounds=here.parents[2]/'effects-audio/assets'
frames=Path(sys.argv[1])
for kind,track,loops in [('jump','JumpMix',1),('trot','TrotMix',4)]:
 target=here/(kind+'.mp4')
 assert all((frames/(kind+str(i).zfill(3)+'.png')).is_file() for i in range(96//loops))
 cmd=['ffmpeg','-v','error','-y','-framerate','24','-i',str(frames/(kind+'%03d.png')),'-i',str(sounds/(track+'.wav'))]
 if loops>1:cmd+=['-vf','loop=loop=3:size=24:start=0,setpts=N/(24*TB)']
 cmd+=['-t','4','-c:v','libx264','-crf','16','-pix_fmt','yuv420p','-movflags','+faststart','-c:a','aac','-b:a','160k',str(target)]
 subprocess.run(cmd,check=True)
 info=json.loads(subprocess.check_output(['ffprobe','-v','error','-show_streams','-of','json',str(target)]))
 v,a=info['streams']
 assert v['nb_frames']=='96' and v['r_frame_rate']=='24/1' and a['sample_rate']=='48000' and abs(float(a['duration'])-4)<.025
 subprocess.run(['ffmpeg','-v','error','-xerror','-i',str(target),'-f','null','-'],check=True)
 shutil.copyfile(frames/(kind+('046' if kind=='jump' else '005')+'.png'),here/(kind+'.png'))
 print(kind,v['nb_frames'],'frames',a['duration'],'s audio',target.stat().st_size,'bytes')
