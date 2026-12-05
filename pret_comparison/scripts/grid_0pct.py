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
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, len(label) * 6 + 6, 12), fill=(0, 0, 0))
    d.text((3, 1), label, fill=(255, 255, 0))
    return im

def _select_targets(st, hdrs):
    zr, zf = set(st.get("zero_r", [])), set(st.get("zero_fr", []))
    zeros = [(hdrs[g][0], f) for g, f in sorted(kt.SHARED)
             if g in hdrs and (hdrs[g][0] in zr or f in zf)]
    if zeros:
        return zeros, "0% maps"
    sc = st.get("scores", {})
    ranked = sorted(
        [(v[0] + v[1], hdrs[g][0], f) for g, f in kt.SHARED
         if g in hdrs and g in sc], key=lambda x: x[0])
    return [(nm, fn) for _, nm, fn in ranked[:5]], "5 worst maps"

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
        g = Image.new("RGB", (sz[0] * 2, sz[1] * 2))
        g.paste(_panel(p_ra, f"Red actual ({nm})", sz), (0, 0))
        g.paste(_panel(p_rp, "Red Predicted", sz), (sz[0], 0))
        g.paste(_panel(p_fa, f"FR actual ({fn})", sz), (0, sz[1]))
        g.paste(_panel(p_fp, "FR predicted", sz), (sz[0], sz[1]))
        g.save(OUT / f"{nm}_grid.png"); rows.append(g)
    if rows:
        W = max(r.width for r in rows)
        H = sum(r.height + 4 for r in rows)
        sheet = Image.new("RGB", (W, H), (20, 20, 20)); y = 0
        for r in rows:
            sheet.paste(r, (0, y)); y += r.height + 4
        sheet.save(OUT / "all_zero_pct.png")
    print(f"Saved {len(rows)} 2x2 grids ({mode}) to {OUT}")

if __name__ == "__main__":
    build_grids()
