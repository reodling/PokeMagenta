import json, os, pathlib, re, shutil, struct, sys
from PIL import Image, ImageChops
sys.path.append("pret_comparison/scripts")
import solver as ac, kanto_trainer as kt, _rt_helper as rth
import render_pred_fr as rpf, grid_0pct as g0

norm = lambda s: re.sub(r"[^a-z0-9]", "", s.lower().replace("pokemoncenter", "pokecenter"))
OUT = pathlib.Path("pret_comparison/previews/sevii_grid")

def _mt_imgs(lay):
    pd = rth._ts_dir(ac.fr, lay["primary_tileset"])
    sd = rth._ts_dir(ac.fr, lay["secondary_tileset"]) if lay.get("secondary_tileset") not in (None, "", "NULL") else None
    mb = (pd/"metatiles.bin").read_bytes().ljust(640*16, b"\0")
    mb += (sd/"metatiles.bin").read_bytes() if (sd and (sd/"metatiles.bin").exists()) else b""
    gd = sd if (sd and (sd/"tiles.png").exists()) else None
    pals = rth.load_pals(pd/"palettes")[:6] + (
        rth.load_pals(gd/"palettes")[6:13] if (gd and (gd/"palettes").exists()) else rth.load_pals(pd/"palettes")[6:13])
    t1 = rth.load_4bpp_tiles(pd/"tiles.png")
    t2 = rth.load_4bpp_tiles(gd/"tiles.png") if (gd and (gd/"tiles.png").exists()) else []
    n = len(mb) // 16
    td = pathlib.Path(os.environ.get("TMPDIR", "/tmp"))
    bp, ip = td / "mt_strip.bin", td / "mt_strip.png"
    bp.write_bytes(b"".join(struct.pack("<H", i) for i in range(n)))
    rth.render_fr_maps(bp, n, 1, mb, t1, t2, pals, ip)
    im = Image.open(ip).convert("RGB")
    return [im.crop((i*16, 0, i*16+16, 16)) for i in range(n)], mb, t1, t2, pals

def run_sevii():
    st = json.loads(pathlib.Path("pret_comparison/scripts/bidir_state.json").read_text())
    tri = json.loads(pathlib.Path("pret_comparison/scripts/gen1_tri_dictionary.json").read_text())["pairs"]["pr_to_pm"]
    inv = {ts: {v: k.split("|")[1] for k, v in tri.items() if k.startswith(ts + "|")}
           for ts in {k.split("|")[0] for k in tri}}
    dims, tsets, hdrs = kt.load_meta()
    ls = json.loads((ac.fr/"data/layouts/layouts.json").read_text())["layouts"]
    lays = {x["id"]: x for x in ls if isinstance(x, dict) and "id" in x}
    fmaps = {norm(m.parent.name): (m.parent.name, json.loads(m.read_text()).get("layout"))
             for m in (ac.fr/"data/maps").glob("*/map.json")}
    kanto = {norm(f) for _, f in kt.SHARED} | {
        norm(m[0]) for m in re.findall(r"map_const\s+([A-Z0-9_]+),", (ac.pr/"constants/map_constants.asm").read_text())}
    sevii = [(gc, nm, ts, *fmaps[norm(nm)]) for gc, (nm, ts) in sorted(hdrs.items())
             if norm(nm) not in kanto and gc in dims and norm(nm) in fmaps]
    he, ve = rpf._build_edges(lays)
    mt_cache, alias_cache = {}, {}
    if OUT.exists(): shutil.rmtree(OUT)
    OUT.mkdir(parents=True, exist_ok=True)
    tmp = pathlib.Path(os.environ.get("TMPDIR", "/tmp")) / "sevii_tmp"
    tmp.mkdir(parents=True, exist_ok=True)
    rows = []
    for gc, nm, ts, fn, lid in sevii:
        lay = lays[lid]; w, h = dims[gc]; pk = f"{ts}|{lay['primary_tileset']}"
        valid_mts = sorted({int(m, 16) for k in st["rev_s"] if k.startswith(pk + "|")
                            for m in k.split("|")[2].split(",") if int(m, 16) < 640})
        if not valid_mts: valid_mts = list(range(1, 128))
        if lid not in mt_cache:
            imgs, mb, t1, t2, pals = _mt_imgs(lay)
            mt_cache[lid] = (imgs, mb, t1, t2, pals)
        imgs, mb, t1, t2, pals = mt_cache[lid]
        akey = (lid, pk)
        if akey not in alias_cache:
            amap = {}
            for idx in range(len(imgs)):
                if idx in valid_mts:
                    amap[idx] = idx; continue
                best_i, best_d = valid_mts[0], 10**9
                p_src = list(imgs[idx].getdata())
                for cand in valid_mts:
                    p_dst = list(imgs[cand].getdata())
                    diff = sum(abs(a[0]-b[0])+abs(a[1]-b[1])+abs(a[2]-b[2]) for a, b in zip(p_src, p_dst))
                    if diff < best_d: best_d, best_i = diff, cand
                amap[idx] = best_i
            alias_cache[akey] = amap
        amap = alias_cache[akey]
        raw = (ac.fr/lay["blockdata_filepath"]).read_bytes()
        g = [struct.unpack_from("<H", raw, i)[0] for i in range(0, len(raw), 2)]
        qs = [[ac.q2x2(g, lay["width"], lay["height"], w, h, bx, by) for bx in range(w)] for by in range(h)]
        qas = [[",".join(f"{amap.get(int(x,16), int(x,16)):03x}" for x in qs[by][bx].split(","))
                for bx in range(w)] for by in range(h)]
        pg = [[st["rev_s"].get(f"{pk}|{qs[by][bx]}") or st["rev_s"].get(f"{pk}|{qas[by][bx]}", 1)
               for bx in range(w)] for by in range(h)]
        pr_blk = bytearray(w * h)
        for by in range(h):
            for bx in range(w):
                q, qa = qs[by][bx], qas[by][bx]
                nb4 = f"{pg[by-1][bx] if by>0 else -1},{pg[by+1][bx] if by+1<h else -1},{pg[by][bx-1] if bx>0 else -1},{pg[by][bx+1] if bx+1<w else -1}"
                rb = st["rev_c"].get(f"{pk}|{q}|{nb4}")
                if rb is None: rb = st["rev_c"].get(f"{pk}|{qa}|{nb4}")
                if rb is None: rb = pg[by][bx]
                pr_blk[by*w+bx] = rb
        pm_blk = bytes(int(tri.get(f"{ts}|{b:02x}", f"{b:02x}"), 16) for b in pr_blk)
        pathlib.Path(f"maps/{nm}.blk").write_bytes(pm_blk)
        p_fa, p_rg, p_fp = tmp/f"{nm}_fa.png", tmp/f"{nm}_rg.png", tmp/f"{nm}_fp.png"
        rth.render_fr_maps(ac.fr/lay["blockdata_filepath"], lay["width"], lay["height"], mb, t1, t2, pals, p_fa)
        kt.render(pr_blk, w, h, ts, tsets).save(p_rg)
        fpg = [0] * (w * 2 * h * 2)
        hs, vs = he.get(lay["primary_tileset"], set()), ve.get(lay["primary_tileset"], set())
        for by in range(h):
            for bx in range(w):
                b = pr_blk[by*w+bx]
                nb = f"{pr_blk[(by-1)*w+bx] if by>0 else -1},{pr_blk[(by+1)*w+bx] if by+1<h else -1},{pr_blk[by*w+bx-1] if bx>0 else -1},{pr_blk[by*w+bx+1] if bx+1<w else -1}"
                lc = (fpg[(by*2)*(w*2)+bx*2-1], fpg[(by*2+1)*(w*2)+bx*2-1]) if bx>0 else None
                tr = (fpg[(by*2-1)*(w*2)+bx*2], fpg[(by*2-1)*(w*2)+bx*2+1]) if by>0 else None
                _, nb8 = ac._nb8(pr_blk, w, h, bx, by)
                q = rpf._best_fwd(st, pk, b, nb, lc, tr, hs, vs, nb8)
                for i, v in enumerate([int(x, 16) for x in q.split(",")]):
                    fpg[(by*2 + i//2)*(w*2) + bx*2 + i%2] = v
        (tmp/f"{nm}.bin").write_bytes(b"".join(struct.pack("<H", v) for v in fpg))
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
    print(f"Saved {len(rows)} semantic Sevii 3-column grids in {OUT}")

if __name__ == "__main__":
    run_sevii()
