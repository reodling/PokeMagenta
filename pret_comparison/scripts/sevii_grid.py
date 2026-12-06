import json, os, pathlib, re, shutil, struct, sys
from PIL import Image
sys.path.append("pret_comparison/scripts")
import solver as ac, kanto_trainer as kt, _rt_helper as rth
import render_pred_fr as rpf, grid_0pct as g0

norm = lambda s: re.sub(r"[^a-z0-9]", "", s.lower().replace("pokemoncenter", "pokecenter"))
OUT = pathlib.Path("pret_comparison/previews/sevii_grid")

def build_sevii_grids():
    st = json.loads(pathlib.Path("pret_comparison/scripts/bidir_state.json").read_text())
    tri = json.loads(pathlib.Path("pret_comparison/scripts/gen1_tri_dictionary.json").read_text())["pairs"]["pr_to_pm"]
    inv = {ts: {v: k.split("|")[1] for k, v in tri.items() if k.startswith(ts + "|")}
           for ts in {k.split("|")[0] for k in tri}}
    dims, tsets, hdrs = kt.load_meta()
    ls = json.loads((ac.fr/"data/layouts/layouts.json").read_text())["layouts"]
    lays = {x["id"]: x for x in ls if isinstance(x, dict) and "id" in x}
    fmaps = {norm(m.parent.name): (m.parent.name, json.loads(m.read_text()).get("layout"))
             for m in (ac.fr/"data/maps").glob("*/map.json")}
    he, ve = rpf._build_edges(lays)
    kanto = {gc for gc, _ in kt.SHARED} | {
        m[0] for m in re.findall(r"map_const\s+([A-Z0-9_]+),", (ac.pr/"constants/map_constants.asm").read_text())}
    if OUT.exists(): shutil.rmtree(OUT)
    OUT.mkdir(parents=True, exist_ok=True)
    tmp = pathlib.Path(os.environ.get("TMPDIR", "/tmp")) / "sevii_tmp"
    tmp.mkdir(parents=True, exist_ok=True)
    em = pathlib.Path.home() / "pokeemerald"
    els = json.loads((em/"data/layouts/layouts.json").read_text())["layouts"]
    elays = {x["id"]: x for x in els if isinstance(x, dict) and "id" in x}
    efmaps = {norm(m.parent.name): (m.parent.name, json.loads(m.read_text()).get("layout"))
              for m in (em/"data/maps").glob("FarawayIsland*/map.json")}
    rows = []
    for gc, (nm, ts) in sorted(hdrs.items()):
        if not gc.startswith(('ONE_ISLAND', 'TWO_ISLAND', 'THREE_ISLAND', 'FOUR_ISLAND', 'FIVE_ISLAND', 'SIX_ISLAND', 'SEVEN_ISLAND', 'KINDLE_ROAD', 'MT_EMBER', 'CAPE_BRINK', 'BOND_BRIDGE', 'ICEFALL_CAVE', 'FIVE_ISLE', 'LOST_CAVE', 'ROCKET_WAREHOUSE', 'WATER_PATH', 'DOTTED_HOLE', 'SEVAULT_CANYON', 'TANOBY', 'FARAWAY_ISLAND')) or gc not in dims: continue
        is_em = norm(nm) in efmaps
        if not is_em and norm(nm) not in fmaps: continue
        src = em if is_em else ac.fr
        fn, lid = efmaps[norm(nm)] if is_em else fmaps[norm(nm)]
        lay = (elays if is_em else lays).get(lid); w, h = dims[gc]
        if not lay: continue
        pd = rth._ts_dir(ac.fr, lay["primary_tileset"])
        sd = rth._ts_dir(ac.fr, lay["secondary_tileset"]) if lay.get("secondary_tileset") not in (None, "", "NULL") else None
        if not pd or not (pd/"tiles.png").exists(): continue
        mb = (pd/"metatiles.bin").read_bytes().ljust(640*16, b"\0")
        mb += (sd/"metatiles.bin").read_bytes() if (sd and (sd/"metatiles.bin").exists()) else b""
        gd = sd if (sd and (sd/"tiles.png").exists()) else None
        pals = rth.load_pals(pd/"palettes")[:6] + (
            rth.load_pals(gd/"palettes")[6:13] if (gd and (gd/"palettes").exists()) else rth.load_pals(pd/"palettes")[6:13])
        t1 = rth.load_4bpp_tiles(pd/"tiles.png")
        t2 = rth.load_4bpp_tiles(gd/"tiles.png") if (gd and (gd/"tiles.png").exists()) else []
        p_fa, p_rg, p_fp = tmp/f"{nm}_fa.png", tmp/f"{nm}_rg.png", tmp/f"{nm}_fp.png"
        rth.render_fr_maps(src/lay["blockdata_filepath"], lay["width"], lay["height"], mb, t1, t2, pals, p_fa)
        pm_blk = pathlib.Path(f"maps/{nm}.blk").read_bytes()
        pr_blk = bytes(int(inv.get(ts, {}).get(f"{b:02x}", f"{b:02x}"), 16) for b in pm_blk)
        kt.render(pr_blk, w, h, ts, tsets).save(p_rg)
        pk, pg = ts + "|" + lay["primary_tileset"], [0] * (w * 2 * h * 2)
        hs, vs = he.get(lay["primary_tileset"], set()), ve.get(lay["primary_tileset"], set())
        for by in range(h):
            for bx in range(w):
                b = pr_blk[by*w+bx]
                nb = f"{pr_blk[(by-1)*w+bx] if by>0 else -1},{pr_blk[(by+1)*w+bx] if by+1<h else -1},{pr_blk[by*w+bx-1] if bx>0 else -1},{pr_blk[by*w+bx+1] if bx+1<w else -1}"
                lc = (pg[(by*2)*(w*2)+bx*2-1], pg[(by*2+1)*(w*2)+bx*2-1]) if bx>0 else None
                tr = (pg[(by*2-1)*(w*2)+bx*2], pg[(by*2-1)*(w*2)+bx*2+1]) if by>0 else None
                _, nb8 = ac._nb8(pr_blk, w, h, bx, by)
                q = rpf._best_fwd(st, pk, b, nb, lc, tr, hs, vs, nb8)
                for i, v in enumerate([int(x, 16) for x in q.split(",")]):
                    pg[(by*2 + i//2)*(w*2) + bx*2 + i%2] = v
        (tmp/f"{nm}.bin").write_bytes(b"".join(struct.pack("<H", v) for v in pg))
        rth.render_fr_maps(tmp/f"{nm}.bin", w*2, h*2, mb, t1, t2, pals, p_fp)
        sz = Image.open(p_rg).size
        c1 = g0._panel(p_fa, f"FR actual: {fn}", sz)
        c2 = g0._panel(p_rg, f"Red generated: {nm}", sz)
        c3 = g0._panel(p_fp, f"FR predicted: {fn}", sz)
        cw = max(c1.width, c2.width, c3.width)
        row = Image.new("RGB", (cw * 3 + 8, c1.height), (45, 45, 52))
        row.paste(c1, (0, 0)); row.paste(c2, (cw + 4, 0)); row.paste(c3, (cw * 2 + 8, 0))
        rows.append(row)
    shutil.rmtree(tmp)
    for idx in range(0, len(rows), 5):
        chunk = rows[idx:idx+5]
        W = max(r.width for r in chunk); H = sum(r.height + 8 for r in chunk)
        sheet = Image.new("RGB", (W, H), (16, 16, 20)); y = 0
        for r in chunk:
            sheet.paste(r, ((W - r.width) // 2, y)); y += r.height + 8
        sheet.save(OUT / f"sevii_{idx//5 + 1}.png")
    print(f"Saved {len(rows)} 3-column Sevii grids across {(len(rows)+4)//5} sheets in {OUT}")

if __name__ == "__main__":
    build_sevii_grids()
