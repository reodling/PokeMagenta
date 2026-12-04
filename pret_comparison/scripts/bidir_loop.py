import json, os, pathlib, struct, sys
sys.path.append("pret_comparison/scripts")
import auto_calibrator as ac, kanto_trainer as kt
STATE = pathlib.Path("pret_comparison/scripts/bidir_state.json")
def load():
    if STATE.exists(): return json.loads(STATE.read_text())
    return {"pass": 0, "rev_s": {}, "rev_c": {}, "fwd_s": {}, "fwd_c": {}}
def step():
    st = load(); st["pass"] += 1
    ls = json.loads((ac.fr/"data/layouts/layouts.json").read_text())["layouts"]
    lays = {x["id"]: x for x in ls if isinstance(x, dict) and "id" in x}
    fmaps = {m.parent.name: json.loads(m.read_text()).get("layout") for m in (ac.fr/"data/maps").glob("*/map.json")}
    dims, _, hdrs = kt.load_meta()
    rh = rt = fh = ft = 0
    for gc, fn in sorted(kt.SHARED):
        if gc not in dims or gc not in hdrs or fn not in fmaps: continue
        nm, ts = hdrs[gc]; w, h = dims[gc]; lay = lays.get(fmaps[fn])
        blk = (ac.pr/f"maps/{nm}.blk").read_bytes()
        raw = (ac.fr/lay["blockdata_filepath"]).read_bytes()
        g = [struct.unpack_from("<H", raw, i)[0] for i in range(0, len(raw), 2)]
        pk = ts + "|" + lay["primary_tileset"]
        qs = [[ac.q2x2(g, lay["width"], lay["height"], w, h, bx, by) for bx in range(w)] for by in range(h)]
        pg = [[st["rev_s"].get(f"{pk}|{qs[by][bx]}", 1) for bx in range(w)] for by in range(h)]
        for by in range(h):
            for bx in range(w):
                b, q = blk[by*w+bx], qs[by][bx]
                nb = f"{pg[by-1][bx] if by>0 else -1},{pg[by+1][bx] if by+1<h else -1},{pg[by][bx-1] if bx>0 else -1},{pg[by][bx+1] if bx+1<w else -1}"
                if st["rev_c"].get(f"{pk}|{q}|{nb}", pg[by][bx]) == b: rh += 1
                elif f"{pk}|{q}" not in st["rev_s"]: st["rev_s"][f"{pk}|{q}"] = b
                else: st["rev_c"][f"{pk}|{q}|{nb}"] = b
                rt += 1
                nb_r = f"{blk[(by-1)*w+bx] if by>0 else -1},{blk[(by+1)*w+bx] if by+1<h else -1},{blk[by*w+bx-1] if bx>0 else -1},{blk[by*w+bx+1] if bx+1<w else -1}"
                pf = st["fwd_c"].get(f"{pk}|{b:02x}|{nb_r}") or st["fwd_s"].get(f"{pk}|{b:02x}")
                if pf == q: fh += 1
                elif f"{pk}|{b:02x}" not in st["fwd_s"]: st["fwd_s"][f"{pk}|{b:02x}"] = q
                else: st["fwd_c"][f"{pk}|{b:02x}|{nb_r}"] = q
                ft += 1
    STATE.write_text(json.dumps(st, indent=2))
    return st, rh, rt, fh, ft
def render_both(st):
    pk_dir = pathlib.Path("pret_comparison/previews/predicted_kanto")
    pf_dir = pathlib.Path("pret_comparison/previews/predicted_firered")
    pk_dir.mkdir(parents=True, exist_ok=True); pf_dir.mkdir(parents=True, exist_ok=True)
    tri = json.loads(pathlib.Path("pret_comparison/scripts/gen1_tri_dictionary.json").read_text())["pairs"]["pr_to_pm"]
    dims, tsets, hdrs = kt.load_meta()
    ls = json.loads((ac.fr/"data/layouts/layouts.json").read_text())["layouts"]
    lays = {x["id"]: x for x in ls if isinstance(x, dict) and "id" in x}
    fmaps = {m.parent.name: json.loads(m.read_text()).get("layout") for m in (ac.fr/"data/maps").glob("*/map.json")}
    for gc, fn in sorted(kt.SHARED):
        if gc not in dims or gc not in hdrs or fn not in fmaps: continue
        nm, ts = hdrs[gc]; w, h = dims[gc]; lay = lays.get(fmaps[fn])
        blk = (ac.pr/f"maps/{nm}.blk").read_bytes()
        raw = (ac.fr/lay["blockdata_filepath"]).read_bytes()
        g = [struct.unpack_from("<H", raw, i)[0] for i in range(0, len(raw), 2)]
        pk = ts + "|" + lay["primary_tileset"]
        qs = [[ac.q2x2(g, lay["width"], lay["height"], w, h, bx, by) for bx in range(w)] for by in range(h)]
        pg = [[st["rev_s"].get(f"{pk}|{qs[by][bx]}", 1) for bx in range(w)] for by in range(h)]
        out = bytearray()
        for by in range(h):
            for bx in range(w):
                nb = f"{pg[by-1][bx] if by>0 else -1},{pg[by+1][bx] if by+1<h else -1},{pg[by][bx-1] if bx>0 else -1},{pg[by][bx+1] if bx+1<w else -1}"
                rb = st["rev_c"].get(f"{pk}|{qs[by][bx]}|{nb}", pg[by][bx])
                out.append(int(tri.get(f"{ts}|{rb:02x}", f"{rb:02x}"), 16))
        mb = pathlib.Path(f"maps/{nm}.blk").read_bytes()
        img = kt.render(bytes(out), w, h, ts, tsets, [a != b for a, b in zip(out, mb)])
        if img: img.save(pk_dir/f"{nm}.png")
if __name__ == "__main__":
    prev = (-1, -1)
    for _ in range(6):
        st, rh, rt, fh, ft = step()
        print(f"Pass {st['pass']}: FR->Red {rh}/{rt} ({rh/rt*100:.1f}%) | Red->FR {fh}/{ft} ({fh/ft*100:.1f}%)")
        if (rh, fh) == prev: break
        prev = (rh, fh)
    import render_pred_fr; render_both(st); render_pred_fr.render_fr(st); print("Rendered both predicted folders")

def render_fr(st):
    import _rt_helper as rth
    pf_dir = pathlib.Path("pret_comparison/previews/predicted_firered")
    pf_dir.mkdir(parents=True, exist_ok=True)
    tmp = pathlib.Path(os.environ.get("TMPDIR", "/tmp")) / "pred_fr.bin"
    dims, _, hdrs = kt.load_meta()
    ls = json.loads((ac.fr/"data/layouts/layouts.json").read_text())["layouts"]
    lays = {x["id"]: x for x in ls if isinstance(x, dict) and "id" in x}
    fmaps = {m.parent.name: json.loads(m.read_text()).get("layout") for m in (ac.fr/"data/maps").glob("*/map.json")}
    n = 0
    for gc, fn in sorted(kt.SHARED):
        if gc not in dims or gc not in hdrs or fn not in fmaps: continue
        nm, ts = hdrs[gc]; w, h = dims[gc]; lay = lays.get(fmaps[fn])
        pd, sd = rth._ts_dir(ac.fr, lay["primary_tileset"]), rth._ts_dir(ac.fr, lay["secondary_tileset"])
        if not pd or not sd: continue
        blk = (ac.pr/f"maps/{nm}.blk").read_bytes()
        pk = ts + "|" + lay["primary_tileset"]
        pg = [0] * (w * 2 * h * 2)
        for by in range(h):
            for bx in range(w):
                b = blk[by*w+bx]
                nb = f"{blk[(by-1)*w+bx] if by>0 else -1},{blk[(by+1)*w+bx] if by+1<h else -1},{blk[by*w+bx-1] if bx>0 else -1},{blk[by*w+bx+1] if bx+1<w else -1}"
                q = st["fwd_c"].get(f"{pk}|{b:02x}|{nb}") or st["fwd_s"].get(f"{pk}|{b:02x}") or "001,001,001,001"
                for i, v in enumerate([int(x, 16) for x in q.split(",")]): pg[(by*2 + i//2)*(w*2) + bx*2 + i%2] = v
        tmp.write_bytes(b"".join(struct.pack("<H", v) for v in pg))
        mb = (pd/"metatiles.bin").read_bytes().ljust(640*16, b"\0") + (sd/"metatiles.bin").read_bytes()
        pals = rth.load_pals(pd/"palettes")[:6] + rth.load_pals(sd/"palettes")[6:13]
        rth.render_fr_maps(tmp, w*2, h*2, mb, rth.load_4bpp_tiles(pd/"tiles.png"), rth.load_4bpp_tiles(sd/"tiles.png"), pals, pf_dir/f"{fn}.png")
        n += 1
    print(f"Rendered {n} predicted_firered previews")
