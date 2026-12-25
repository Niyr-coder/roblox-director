from pathlib import Path
import subprocess as sp,json,wave,shutil
root=Path(__file__).resolve().parent
shots=json.loads((root/'shots.json').read_text(encoding='utf8'))
assert [(i,j) for i,j,_ in shots]==[(0,72),(72,120),(120,216),(216,288)]
with wave.open(str(root/'score.wav'),'rb') as w:
 assert w.getparams()[:4]==(1,2,48000,576000)
for name,size in [('wide',(1152,648)),('vertical',(648,1152))]:
 file=root/(name+'.mp4')
 v,a=json.loads(sp.check_output(['ffprobe','-v','error','-show_streams','-of','json',str(file)]))['streams']
 assert (v['width'],v['height'])==size and v['codec_name']=='h264' and v['pix_fmt']=='yuv420p'
 assert int(v['nb_frames'])==288 and v['r_frame_rate']=='24/1'
 assert a['codec_name']=='aac' and a['sample_rate']=='48000'
 assert all(abs(float(s['duration'])-12)<.025 for s in (v,a))
 sp.run(['ffmpeg','-nostdin','-v','error','-xerror','-i',str(file),'-f','null','-'],check=True)
 print(name,size,'288 frames and audio decoded')
