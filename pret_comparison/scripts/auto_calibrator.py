import json, pathlib, struct, sys
from collections import Counter, defaultdict
sys.path.append("pret_comparison/scripts")
import kanto_trainer as kt

STATE = pathlib.Path("pret_comparison/scripts/calibration_state.json")
pr, fr = pathlib.Path("pret_repos/pokered"), pathlib.Path("pret_repos/pokefirered")

def q2x2(g, fw, fh, w, h, bx, by):
    ox = 2 if fw == w*2+4 else (1 if fw == w*2+2 else 0)
    oy = 2 if fh == h*2+4 else (1 if fh == h*2+2 else 0)
    iw, ih = max(1, fw-2*ox), max(1, fh-2*oy)
    fx = min(fw-2, max(0, ox + int(bx / max(1, w) * iw)))
    fy = min(fh-2, max(0, oy + int(by / max(1, h) * ih)))
    return ",".join(f"{g[(fy+dy)*fw+fx+dx]&0x3FF:03x}" for dy in (0,1) for dx in (0,1))

def load_state():
    if STATE.exists(): return json.loads(STATE.read_text())
    return {"pass": 0, "single": {}, "ctx": {}, "history": []}

def run_loop(max_passes=8):
    st = load_state()
    lays = {x["id"]: x for x in json.loads((fr/"data/layouts/layouts.json").read_text())["layouts"] if isinstance(x, dict) and "id" in x}
    fmaps = {m.parent.name: json.loads(m.read_text()).get("layout") for m in (fr/"data/maps").glob("*/map.json")}
    dims, _, hdrs = kt.load_meta()
    prev = -1
    for _ in range(max_passes):
        st["pass"] += 1; hit = tot = 0
        pairs = {gc: fn for gc, fn in kt.SHARED} | {gc: nm for gc, (nm, _) in hdrs.items() if nm in fmaps}
        for gc, fn in sorted(pairs.items()):
            if gc not in dims or gc not in hdrs: continue
            nm, ts = hdrs[gc]
            w, h = dims[gc]; bp = pr/f"maps/{nm}.blk"; lay = lays.get(fmaps.get(fn))
            if not (bp.exists() and lay): continue
            blk, raw = bp.read_bytes(), (fr/lay["blockdata_filepath"]).read_bytes()
            if len(blk) < w*h or len(raw) < lay["width"]*lay["height"]*2: continue
            g = [struct.unpack_from("<H", raw, i)[0] for i in range(0, len(raw), 2)]
            pk = ts + "|" + lay["primary_tileset"]
            qs = [[q2x2(g, lay["width"], lay["height"], w, h, bx, by) for bx in range(w)] for by in range(h)]
            pred = [[st["single"].get(f"{pk}|{qs[by][bx]}", 1) for bx in range(w)] for by in range(h)]
            for by in range(h):
                for bx in range(w):
                    nb = f"{pred[by-1][bx] if by>0 else -1},{pred[by+1][bx] if by+1<h else -1},{pred[by][bx-1] if bx>0 else -1},{pred[by][bx+1] if bx+1<w else -1}"
                    ck, sk = f"{pk}|{qs[by][bx]}|{nb}", f"{pk}|{qs[by][bx]}"
                    pv, act = st["ctx"].get(ck, pred[by][bx]), blk[by*w+bx]
                    if pv == act: hit += 1
                    elif sk not in st["single"]: st["single"][sk] = act
                    else: st["ctx"][ck] = act
                    tot += 1
        pct = hit / max(1, tot) * 100
        st["history"].append({"pass": st["pass"], "hit": hit, "tot": tot, "pct": round(pct, 2)})
        STATE.write_text(json.dumps(st, indent=2))
        print(f"Pass {st['pass']}: {hit}/{tot} ({pct:.1f}%) | single={len(st['single'])} ctx={len(st['ctx'])}")
        if hit <= prev: break
        prev = hit

if __name__ == "__main__":
    run_loop()
    import sevii_batch, subprocess, sys
    sevii_batch.convert_all()
    subprocess.run([sys.executable, "pret_comparison/scripts/render_previews.py"], check=True)

