import re
import json, pathlib, sys
from PIL import Image, ImageDraw
sys.path.append("pret_comparison/scripts")
import kanto_trainer as kt

BASE = pathlib.Path("pret_comparison/previews")
OUT = BASE / "zero_pct_grid"

def _panel(path, label, size):
    im = Image.open(path).convert("RGB") if path.exists() else (
        Image.new("RGB", size, (40, 40, 40)))
    if im.size != size:
        im = im.resize(size, Image.Resampling.NEAREST)
    pw = max(size[0], len(label) * 6 + 16, 220)
    card = Image.new("RGB", (pw, size[1] + 18), (24, 24, 28))
    d = ImageDraw.Draw(card)
    d.rectangle((0, 0, pw, 18), fill=(12, 12, 16))
    d.text((6, 4), label, fill=(255, 220, 60))
    card.paste(im, ((pw - size[0]) // 2, 18))
    return card

def _select_targets(st, hdrs):
    zr, zf = set(st.get("zero_r", [])), set(st.get("zero_fr", []))
    zeros = [(hdrs[g][0], f) for g, f in sorted(kt.SHARED)
             if g in hdrs and (hdrs[g][0] in zr or f in zf)]
    if zeros:
        return zeros, "0% maps"
    sc = st.get("scores", {})
    uniq = set(st.get('unique_shared', [g for g, _ in kt.SHARED]))
    ranked = sorted(
        [(sc[g][0] + sc[g][1], hdrs[g][0], f) for g, f in kt.SHARED
         if g in hdrs and g in sc and g in uniq], key=lambda x: x[0])
    picked, seen = [], set()
    for tot, nm, fn in ranked:
        if tot >= 200.0: continue
        fam = re.sub(r"(Center|East|North|West|B?\d+F)$", "", nm)
        if fam in seen: continue
        seen.add(fam); picked.append((nm, fn))
        if len(picked) == 5: break
    return picked, f"{len(picked)} distinct worst maps"

def build_grids(st=None):
    if st is None:
        st = json.loads(pathlib.Path(
            "pret_comparison/scripts/bidir_state.json").read_text())
    _, _, hdrs = kt.load_meta()
    targets, mode = _select_targets(st, hdrs)
    if OUT.exists():
        for f in OUT.glob("*.png"): f.unlink()
    OUT.mkdir(parents=True, exist_ok=True)
    rows = []
    for nm, fn in targets:
        p_ra = BASE / "Kanto" / f"{nm}.png"
        p_rp = BASE / "predicted_kanto" / f"{nm}.png"
        p_fa = BASE / "FireRed" / f"{fn}.png"
        p_fp = BASE / "predicted_firered" / f"{fn}.png"
        sz = Image.open(p_ra).size if p_ra.exists() else (128, 128)
        c1 = _panel(p_ra, f"Red actual: {nm}", sz)
        c2 = _panel(p_rp, f"Red Predicted: {nm}", sz)
        c3 = _panel(p_fa, f"FR actual: {fn}", sz)
        c4 = _panel(p_fp, f"FR predicted: {fn}", sz)
        cw = max(c1.width, c2.width, c3.width, c4.width)
        ch = c1.height
        g = Image.new("RGB", (cw * 2 + 4, ch * 2 + 4), (45, 45, 52))
        g.paste(c1, (0, 0)); g.paste(c2, (cw + 4, 0))
        g.paste(c3, (0, ch + 4)); g.paste(c4, (cw + 4, ch + 4))
        g.save(OUT / f"{nm}_grid.png"); rows.append(g)
    if rows:
        W = max(r.width for r in rows)
        H = sum(r.height + 8 for r in rows)
        sheet = Image.new("RGB", (W, H), (16, 16, 20)); y = 0
        for r in rows:
            sheet.paste(r, ((W - r.width) // 2, y)); y += r.height + 8
        sheet.save(OUT / "all_zero_pct.png")
    print(f"Saved {len(rows)} 2x2 grids ({mode}) to {OUT}")

if __name__ == "__main__":
    build_grids()
