import sys, wave, numpy as np
from pyboy import PyBoy

sym = dict(l.split()[::-1] for l in open("pokemagenta_debug.sym") if ":" in l)
w_new = int(sym["wNewSoundID"].split(":")[1], 16)
song = int(sys.argv[1], 0) if len(sys.argv) > 1 else 0xC6
frames = int((float(sys.argv[2]) if len(sys.argv) > 2 else 15) * 60)

pb = PyBoy("pokemagenta_debug.gbc", window="null", sound_emulated=True)
for _ in range(300):
    pb.tick()
pb.memory[w_new] = song
buf = [pb.sound.ndarray.copy() for _ in range(frames) if pb.tick()]
pb.stop()

pcm = np.concatenate(buf, axis=0).astype(np.int16) * 256
with wave.open("unused_song_preview.wav", "wb") as w:
    w.setnchannels(2); w.setsampwidth(2)
    w.setframerate(pb.sound.sample_rate)
    w.writeframes(pcm.tobytes())
print(f"Rendered 0x{song:02X} | peak={np.max(np.abs(pcm))}")
