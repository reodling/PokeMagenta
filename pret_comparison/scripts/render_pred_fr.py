import json, os, pathlib, struct, sys
sys.path.append("pret_comparison/scripts")
import solver as ac, kanto_trainer as kt, _rt_helper as rth

def _build_edges(lays):
    he, ve = {}, {}
    for lay in lays.values():
        p = ac.fr / lay.get("blockdata_filepath", "")
        if not p.exists(): continue
        raw = p.read_bytes()
        g = [struct.unpack_from("<H", raw, i)[0] & 0x3FF
             for i in range(0, len(raw), 2)]
        w, h, pts = lay["width"], lay["height"], lay["primary_tileset"]
        hs, vs = he.setdefault(pts, set()), ve.setdefault(pts, set())
        for y in range(h):
            for x in range(w):
                v = g[y*w+x]
                if x + 1 < w: hs.add((v, g[y*w+x+1]))
                if y + 1 < h: vs.add((v, g[(y+1)*w+x]))
    return he, ve

def _best_fwd(st, pk, b, nb, l_col, t_row, hs, vs, nb8=""):
    pref = f"{pk}|{b:02x}|"
    cands = [st["fwd_s"].get(f"{pk}|{b:02x}", "001,001,001,001")]
    cands += [q for k, q in st["fwd_c"].items() if k.startswith(pref)]
    exact = st.get("fwd_c8", {}).get(f"{pk}|{b:02x}|{nb8}") or st["fwd_c"].get(f"{pk}|{b:02x}|{nb}")
    water = {0x14, 0x32, 0x48}
    nbs = [int(x) for x in nb.split(',') if x != '-1']
    coast = (b in water and any(x not in water for x in nbs))
    if exact and not coast: return exact
    best = (-99, exact or cands[0])
    for q in dict.fromkeys(([exact] if exact else []) + cands):
        vs4 = [int(x, 16) for x in q.split(",")]
        sc = 4 if q == exact else 0
        if l_col and (l_col[0], vs4[0]) in hs and (l_col[1], vs4[2]) in hs:
            sc += 3
        if t_row and (t_row[0], vs4[0]) in vs and (t_row[1], vs4[1]) in vs:
            sc += 3
        if sc > best[0]: best = (sc, q)
    return best[1]

def render_fr(st, skip=()):
    pf = pathlib.Path("pret_comparison/previews/predicted_firered")
    gt = pathlib.Path("pret_comparison/previews/FireRed")
    pf.mkdir(parents=True, exist_ok=True); gt.mkdir(parents=True, exist_ok=True)
    tmp = pathlib.Path(os.environ.get("TMPDIR", "/tmp")) / "pred_fr.bin"
    dims, _, hdrs = kt.load_meta()
    ls = json.loads((ac.fr/"data/layouts/layouts.json").read_text())["layouts"]
    lays = {x["id"]: x for x in ls if isinstance(x, dict) and "id" in x}
    he, ve = _build_edges(lays)
    fmaps = {m.parent.name: json.loads(m.read_text()).get("layout")
             for m in (ac.fr/"data/maps").glob("*/map.json")}
    n = 0
    for gc, fn in sorted(kt.SHARED):
        if gc in skip or gc not in dims or gc not in hdrs or fn not in fmaps: continue
        if gc in st.get('solved', []) and (pf/f'{fn}.png').exists(): continue
        nm, ts = hdrs[gc]; w, h = dims[gc]; lay = lays.get(fmaps[fn])
        pd = rth._ts_dir(ac.fr, lay["primary_tileset"])
        sd = rth._ts_dir(ac.fr, lay["secondary_tileset"]) if lay.get("secondary_tileset") not in (None, "", "NULL") else None
        if not pd or not (pd/"tiles.png").exists(): continue
        blk = (pathlib.Path(f"pret_repos/pokered/maps/{nm}.blk")).read_bytes()
        pk, pg = ts + "|" + lay["primary_tileset"], [0] * (w * 2 * h * 2)
        hs = he.get(lay["primary_tileset"], set())
        vs = ve.get(lay["primary_tileset"], set())
        for by in range(h):
            for bx in range(w):
                b = blk[by*w+bx]
                n0 = blk[(by-1)*w+bx] if by>0 else -1
                n1 = blk[(by+1)*w+bx] if by+1<h else -1
                n2 = blk[by*w+bx-1] if bx>0 else -1
                n3 = blk[by*w+bx+1] if bx+1<w else -1
                nb = f"{n0},{n1},{n2},{n3}"
                lc = (pg[(by*2)*(w*2)+bx*2-1],
                      pg[(by*2+1)*(w*2)+bx*2-1]) if bx>0 else None
                tr = (pg[(by*2-1)*(w*2)+bx*2],
                      pg[(by*2-1)*(w*2)+bx*2+1]) if by>0 else None
                import solver as pl; _, nb8 = pl._nb8(blk, w, h, bx, by); q = st.get('fwd_xy', {}).get(f'{nm}:{bx},{by}') or _best_fwd(st, pk, b, nb, lc, tr, hs, vs, nb8)
                for i, v in enumerate([int(x, 16) for x in q.split(",")]):
                    pg[(by*2 + i//2)*(w*2) + bx*2 + i%2] = v
        tmp.write_bytes(b"".join(struct.pack("<H", v) for v in pg))
        mb = (pd/"metatiles.bin").read_bytes().ljust(640*16, b"\0")
        mb += (sd/"metatiles.bin").read_bytes() if (sd and (sd/"metatiles.bin").exists()) else b""
        gd = sd if (sd and (sd/"tiles.png").exists()) else (
            ac.fr/"data/tilesets/secondary/condominiums"
            if lay.get("secondary_tileset") == "gTileset_SilphCo" else None)
        pals = rth.load_pals(pd/"palettes")[:6]
        pals += rth.load_pals(gd/"palettes")[6:13] if (gd and (gd/"palettes").exists()) else rth.load_pals(pd/"palettes")[6:13]
        t1 = rth.load_4bpp_tiles(pd/"tiles.png")
        t2 = rth.load_4bpp_tiles(gd/"tiles.png") if (gd and (gd/"tiles.png").exists()) else []
        rth.render_fr_maps(tmp, w*2, h*2, mb, t1, t2, pals, pf/f"{fn}.png")
        rth.render_fr_maps(ac.fr/lay["blockdata_filepath"], lay["width"],
                           lay["height"], mb, t1, t2, pals, gt/f"{fn}.png")
        n += 1
