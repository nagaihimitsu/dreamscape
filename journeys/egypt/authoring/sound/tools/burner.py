import numpy as np, wave, subprocess, sys
sr=44100; dur=2.6; n=int(sr*dur); rng=np.random.default_rng(7)
t=np.arange(n)/sr
w=rng.standard_normal(n)
# brown-ish rumble + mid roar (simple one-pole filters)
def onepole(x,a):
    y=np.empty_like(x); s=0.0
    for i,v in enumerate(x): s=a*s+(1-a)*v; y[i]=s
    return y
low=onepole(w,0.985)*18          # rumble
mid=onepole(w,0.80)-onepole(w,0.97)  # band ~ 300-2500 Hz
hiss=w-onepole(w,0.6)            # hiss
flick=1+0.25*onepole(rng.standard_normal(n),0.999)*40   # slow flicker
x=(0.9*low+1.0*mid+0.12*hiss)*flick
att=np.clip(t/0.12,0,1)**1.5
rel=np.clip((dur-t)/0.7,0,1)**2
env=att*rel*(1-0.15*np.exp(-((t-0.2)/0.1)**2)*0)  # simple
x=x*env
x=x/np.max(np.abs(x))*10**(-1.5/20)
out=sys.argv[1]; tmp=out+'.wav'
wf=wave.open(tmp,'wb'); wf.setnchannels(1); wf.setsampwidth(2); wf.setframerate(sr); wf.writeframes((x*32767).astype('<i2').tobytes()); wf.close()
subprocess.run(['ffmpeg','-y','-v','error','-i',tmp,'-af','highpass=f=50,lowpass=f=9000','-map_metadata','-1','-ac','1','-ar','44100','-c:a','libmp3lame','-b:a','64k',out],check=True)
