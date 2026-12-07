import sys, pathlib
from pyboy import PyBoy

rom = sys.argv[1] if len(sys.argv) > 1 else "pokemagenta.gbc"
frames = int(sys.argv[2]) if len(sys.argv) > 2 else 360
out = pathlib.Path("tmp_frames"); out.mkdir(exist_ok=True)
pb = PyBoy(rom, window="null")
for f in range(frames):
    pb.tick()
    if f % 15 == 0:
        pb.screen.image.save(out / f"frame_{f:04d}.png")
pb.stop()
print(f"Saved keyframes to {out}/")
