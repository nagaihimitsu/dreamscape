# usage: mkloop.py in out start len hp lp [extra_af]
import subprocess, sys, re, numpy as np, wave, os
src,out=sys.argv[1],sys.argv[2]; s=float(sys.argv[3]); L=float(sys.argv[4]); hp=sys.argv[5]; lp=sys.argv[6]
extra=sys.argv[7] if len(sys.argv)>7 else ''
sr=44100; X=3.0
af=f"highpass=f={hp}:poles=2,lowpass=f={lp}:poles=2"+(","+extra if extra else '')
raw=subprocess.run(['ffmpeg','-v','error','-ss',str(max(0,s-1)),'-t',str(L+X+2),'-i',src,'-ac','1','-ar',str(sr),'-af',af,'-f','f32le','-'],capture_output=True,check=True).stdout
x=np.frombuffer(raw,dtype=np.float32).astype(np.float64)
o=int(round((s-max(0,s-1))*sr)); n=int(round(L*sr)); m=int(round(X*sr))
seg=x[o:o+n].copy(); tail=x[o+n:o+n+m]
assert len(tail)==m and len(seg)==n
t=np.linspace(0,1,m,endpoint=False)
seg[:m]=seg[:m]*np.sin(t*np.pi/2)+tail*np.cos(t*np.pi/2)
tmp=out+'.tmp.wav'
def wr(a,p):
    a=np.clip(a,-1,1); w=wave.open(p,'wb'); w.setnchannels(1); w.setsampwidth(2); w.setframerate(sr); w.writeframes((a*32767).astype('<i2').tobytes()); w.close()
def meas(p):
    r=subprocess.run(['ffmpeg','-nostats','-i',p,'-af','ebur128=peak=true','-f','null','-'],capture_output=True,text=True).stderr
    return float(re.findall(r"I:\s+(-?[\d.]+) LUFS",r)[-1]), float(re.findall(r"Peak:\s+(-?[\d.]+) dBFS",r)[-1])
# measure loudness of loop played twice (to include wrap)
peak=np.max(np.abs(seg)); seg=seg/peak*0.5
wr(seg,tmp); I,_=meas(tmp)
g=10**((-23.6-I)/20); y=seg*g
# soft limit peaks above -3 dBFS
lim=10**(-4/20)
over=np.abs(y)>lim
if over.any():
    ceil=10**(-2/20); y=np.where(over,np.sign(y)*(lim+(ceil-lim)*np.tanh((np.abs(y)-lim)/(ceil-lim))),y)
wr(y,tmp)
subprocess.run(['ffmpeg','-y','-v','error','-i',tmp,'-map_metadata','-1','-ac','1','-ar','44100','-c:a','libmp3lame','-b:a','64k',out],check=True)
os.remove(tmp)
I2,P2=meas(out)
d=subprocess.run(['ffprobe','-v','error','-show_entries','format=duration','-of','csv=p=0',out],capture_output=True,text=True).stdout.strip()
# seam similarity: correlate end vs start energy
print(out,'dur',d,'I',I2,'peak',P2,'limited_samples',int(over.sum()))
