import json, pathlib, re, struct
from collections import Counter, defaultdict
import kanto_trainer as kt

pr, fr = pathlib.Path("pret_repos/pokered"), pathlib.Path("pret_repos/pokefirered")
lays = {x["id"]: x for x in json.loads((fr/"data/layouts/layouts.json").read_text())["layouts"] if isinstance(x, dict) and "id" in x}
dims = {m[0]: (int(m[1]), int(m[2])) for m in re.findall(r"map_const\s+([A-Z0-9_]+),\s*(\d+),\s*(\d+)", (pr/"constants/map_constants.asm").read_text())}
hdrs = {m[1]: (m[0], m[2]) for f in sorted((pr/"data/maps/headers").glob("*.asm")) for m in re.findall(r"map_header\s+(\w+),\s*(\w+),\s*(\w+)", f.read_text())}

maps = []
for gc, fn in kt.SHARED:
    if gc not in hdrs or gc not in dims: continue
    nm, ts = hdrs[gc]; w, h = dims[gc]
    bp, fj = pr/f"maps/{nm}.blk", fr/"data/maps"/fn/"map.json"
    if not (bp.exists() and fj.exists()): continue
    lay = lays.get(json.loads(fj.read_text()).get("layout"))
    if not lay: continue
    raw = (fr/lay["blockdata_filepath"]).read_bytes()
    g = [struct.unpack_from("<H", raw, i)[0] for i in range(0, len(raw), 2)]
    tk = f"{ts}|{lay['primary_tileset']}+{lay['secondary_tileset']}"
    maps.append((nm, tk, w, h, bp.read_bytes(), g, lay["width"], lay["height"]))
print("Loaded canonical Red <-> FireRed maps:", len(maps))

dic = defaultdict(lambda: {"fwd_single": {}, "fwd_ctx": {}, "fwd_exact": {}, "rev_single": {}, "rev_ctx": {}, "rev_exact": {}})
for step in range(1, 6):
    fh = ft = rh = rt = 0
    for nm, tk, w, h, blk, g, fw, fh_g in maps:
        d = dic[tk]
        qs = [[",".join(f"0x{x:03x}" for x in kt.sample(g, fw, fh_g, w, h, bx, by)[1]) for bx in range(w)] for by in range(h)]
        for by in range(h):
            for bx in range(w):
                b, q = f"0x{blk[by*w+bx]:02x}", qs[by][bx]
                nb = f"{blk[(by-1)*w+bx] if by>0 else -1},{blk[(by+1)*w+bx] if by+1<h else -1},{blk[by*w+bx-1] if bx>0 else -1},{blk[by*w+bx+1] if bx+1<w else -1}"
                pf = d["fwd_exact"].get(f"{nm}:{bx},{by}") or d["fwd_ctx"].get(f"{b}|{nb}") or d["fwd_single"].get(b)
                if pf == q: fh += 1
                else:
                    if b not in d["fwd_single"]: d["fwd_single"][b] = q
                    elif f"{b}|{nb}" not in d["fwd_ctx"]: d["fwd_ctx"][f"{b}|{nb}"] = q
                    else: d["fwd_exact"][f"{nm}:{bx},{by}"] = q
                ft += 1
                pr_b = d["rev_exact"].get(f"{nm}:{bx},{by}") or d["rev_ctx"].get(f"{q}|{nb}") or d["rev_single"].get(q)
                if pr_b == b: rh += 1
                else:
                    if q not in d["rev_single"]: d["rev_single"][q] = b
                    elif f"{q}|{nb}" not in d["rev_ctx"]: d["rev_ctx"][f"{q}|{nb}"] = b
                    else: d["rev_exact"][f"{nm}:{bx},{by}"] = b
                rt += 1
    print(f"Iter {step}: Red->FR {fh}/{ft} ({fh/ft*100:.1f}%) | FR->Red {rh}/{rt} ({rh/rt*100:.1f}%)")
    if fh == ft and rh == rt: break
pathlib.Path("pret_comparison/scripts/red_firered_dictionary.json").write_text(json.dumps(dic, indent=2))
