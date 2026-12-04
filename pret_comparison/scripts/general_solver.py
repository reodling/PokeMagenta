import json, pathlib, struct, sys
from collections import Counter, defaultdict
sys.path.append("pret_comparison/scripts")
import kanto_trainer as kt

def train(exclude=()):
    pr, fr = pathlib.Path("pret_repos/pokered"), pathlib.Path("pret_repos/pokefirered")
    lays = {x["id"]: x for x in json.loads((fr/"data/layouts/layouts.json").read_text())["layouts"] if isinstance(x, dict) and "id" in x}
    dims, _, hdrs = kt.load_meta()
    sv, cv = defaultdict(Counter), defaultdict(Counter)
    for gc, fn in kt.SHARED:
        if gc in exclude or gc not in hdrs or gc not in dims: continue
        nm, ts = hdrs[gc]; w, h = dims[gc]
        bp, fj = pr/f"maps/{nm}.blk", fr/"data/maps"/fn/"map.json"
        if not (bp.exists() and fj.exists()): continue
        lay = lays.get(json.loads(fj.read_text()).get("layout"))
        if not lay: continue
        raw = (fr/lay["blockdata_filepath"]).read_bytes()
        g = [struct.unpack_from("<H", raw, i)[0] for i in range(0, len(raw), 2)]
        pk, blk = ts + "|" + lay["primary_tileset"], bp.read_bytes()
        qs = [[",".join(f"0x{x:03x}" for x in kt.sample(g, lay["width"], lay["height"], w, h, bx, by)[1]) for bx in range(w)] for by in range(h)]
        for by in range(h):
            for bx in range(w):
                b, q = blk[by*w+bx], qs[by][bx]
                nb = (blk[(by-1)*w+bx] if by>0 else -1, blk[(by+1)*w+bx] if by+1<h else -1, blk[by*w+bx-1] if bx>0 else -1, blk[by*w+bx+1] if bx+1<w else -1)
                sv[(pk, q)][b] += 1; cv[(pk, q, nb)][b] += 1
    return sv, cv

def predict_map(sv, cv, pk, g, fw, fh, w, h):
    qs = [[",".join(f"0x{x:03x}" for x in kt.sample(g, fw, fh, w, h, bx, by)[1]) for bx in range(w)] for by in range(h)]
    out = [[-1]*w for _ in range(h)]
    for by in range(h):
        for bx in range(w):
            c = sv.get((pk, qs[by][bx]))
            if c and c.most_common(1)[0][1] / sum(c.values()) >= 0.6: out[by][bx] = c.most_common(1)[0][0]
    for by in range(h):
        for bx in range(w):
            if out[by][bx] != -1: continue
            q = qs[by][bx]
            nb = (out[by-1][bx] if by>0 else -1, out[by+1][bx] if by+1<h else -1, out[by][bx-1] if bx>0 else -1, out[by][bx+1] if bx+1<w else -1)
            c = sv.get((pk, q))
            best = (-1, c.most_common(1)[0][0] if c else 0x01)
            for (kpk, kq, knb), cnts in cv.items():
                if kpk == pk and kq == q:
                    sc = sum(1 for a, b in zip(nb, knb) if a >= 0 and a == b) + cnts.most_common(1)[0][1] / sum(cnts.values())
                    if sc > best[0]: best = (sc, cnts.most_common(1)[0][0])
            out[by][bx] = best[1]
    return bytes(out[by][bx] for by in range(h) for bx in range(w))
