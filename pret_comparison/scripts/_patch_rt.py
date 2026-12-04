from pathlib import Path
import re

p = Path("pret_comparison/scripts/_rt_helper.py")
txt = p.read_text(encoding="utf-8")
idx = txt.index("def _ts_dir(")
head = txt[:idx]

tail = '''def _ts_dir(fr_root, name):
    s = re.sub(r"([a-z0-9])([A-Z])", r"\\1_\\2", name.replace("gTileset_", ""))
    s = re.sub(r"([A-Za-z])([0-9])", r"\\1_\\2", s).lower()
    for sub in ("primary", "secondary"):
        d = fr_root / "data/tilesets" / sub / s
        if d.exists():
            return d
    return None

def _merge_pals(p_dir, s_dir):
    pals = load_pals(p_dir / "palettes")
    s_pals = load_pals(s_dir / "palettes")
    for i in range(6, 13):
        if (s_dir / f"palettes/{i:02d}.pal").exists():
            pals[i] = s_pals[i]
    return pals
'''
p.write_text(head + tail, encoding="utf-8")
print("Part 1 patched")
