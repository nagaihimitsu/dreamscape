# usage: mkbgm.py in out maxlen(0=full) fade
import subprocess, sys, json, re
src, out, maxlen, fade = sys.argv[1], sys.argv[2], float(sys.argv[3]), float(sys.argv[4])
trim = "silenceremove=start_periods=1:start_threshold=-60dB:start_silence=0.05,areverse,silenceremove=start_periods=1:start_threshold=-60dB:start_silence=0.05,areverse"
pre = trim
if maxlen > 0:
    pre += f",atrim=0:{maxlen},afade=t=out:st={maxlen-fade}:d={fade}"
pre += ",aformat=sample_rates=44100:channel_layouts=stereo"
ln = "loudnorm=I=-20:TP=-1.5:LRA=11"
r = subprocess.run(["ffmpeg","-hide_banner","-nostats","-i",src,"-af",pre+","+ln+":print_format=json","-f","null","-"],capture_output=True,text=True).stderr
j = json.loads(r[r.rindex("{"):r.rindex("}")+1])
ln2 = f"{ln}:measured_I={j['input_i']}:measured_TP={j['input_tp']}:measured_LRA={j['input_lra']}:measured_thresh={j['input_thresh']}:offset={j['target_offset']}:linear=true"
subprocess.run(["ffmpeg","-y","-hide_banner","-v","error","-i",src,"-af",pre+","+ln2+",aresample=44100","-map","0:a","-map_metadata","-1","-ac","2","-ar","44100","-c:a","libmp3lame","-b:a","96k",out],check=True)
m = subprocess.run(["ffmpeg","-nostats","-i",out,"-af","ebur128=peak=true","-f","null","-"],capture_output=True,text=True).stderr
I = re.findall(r"I:\s+(-?[\d.]+) LUFS", m)[-1]; P = re.findall(r"Peak:\s+(-?[\d.]+) dBFS", m)[-1]
d = subprocess.run(["ffprobe","-v","error","-show_entries","format=duration","-of","csv=p=0",out],capture_output=True,text=True).stdout.strip()
print(out, "dur", d, "I", I, "peak", P)
