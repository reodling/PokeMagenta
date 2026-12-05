import json, os, re, struct
from pathlib import Path
from PIL import Image

def load_pals(pal_dir):
    pals = []
    for i in range(13):
        f = Path(pal_dir) / f"{i:02d}.pal"
        if not f.exists():
            pals.append([(0, 0, 0)] * 16)
            continue
        ls = f.read_text().splitlines()
        cs = [tuple(map(int, l.split()[:3])) for l in ls[3:19] if len(l.split()) >= 3]
        pals.append((cs + [(0, 0, 0)] * 16)[:16])
    return pals

def load_4bpp_tiles(path):
    img = Image.open(path).convert("P")
    w, h = img.size
    return [list(img.crop((x, y, x + 8, y + 8)).getdata())
            for y in range(0, h, 8) for x in range(0, w, 8)]

def render_metatile(idx, m_bin, p_t, s_t, pals):
    c = Image.new("RGBA", (16, 16), (0, 0, 0, 255))
    if idx * 16 + 16 > len(m_bin): return c
    es = struct.unpack_from("<8H", m_bin, idx * 16)
    for lyr in range(2):
        for sub in range(4):
            e = es[lyr * 4 + sub]
            tid, hf, vf, pid = e & 0x3FF, (e>>10)&1, (e>>11)&1, (e>>12)&0xF
            td = (p_t[tid] if tid < len(p_t) else [0]*64) if tid < 640 else (
                s_t[tid-640] if tid-640 < len(s_t) else [0]*64)
            pal = pals[pid] if pid < len(pals) else pals[0]
            px = [(0,0,0,0) if (lyr==1 and (x&15)==0) else ((0,0,0,255) if (x&15)==0 and pal[0]==(255,0,255) else (*pal[x&15], 255)) for x in td]
            ti = Image.new("RGBA", (8, 8)); ti.putdata(px)
            if hf: ti = ti.transpose(Image.FLIP_LEFT_RIGHT)
            if vf: ti = ti.transpose(Image.FLIP_TOP_BOTTOM)
            c.alpha_composite(ti, ((sub % 2) * 8, (sub // 2) * 8))
    return c

def render_fr_maps(m_path, w, h, m_bin, p_t, s_t, pals, out_png):
    md = Path(m_path).read_bytes()
    out, cache = Image.new("RGBA", (w * 16, h * 16)), {}
    for i in range(w * h):
        if i * 2 + 2 > len(md): break
        mi = struct.unpack_from("<H", md, i * 2)[0] & 0x3FF
        if mi not in cache: cache[mi] = render_metatile(mi, m_bin, p_t, s_t, pals)
        out.paste(cache[mi], ((i % w) * 16, (i // w) * 16))
    Path(out_png).parent.mkdir(parents=True, exist_ok=True)
    out.convert("RGB").save(out_png)

def _ts_dir(fr, name):
    s = re.sub(r"([A-Z]+)([A-Z][a-z])", r"\1_\2", re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", name.replace("gTileset_", "")))
    s = re.sub(r"([A-Za-z])([0-9])", r"\1_\2", s).lower()
    for sub in ("primary", "secondary"):
        d = fr / "data/tilesets" / sub / s
        if d.exists(): return d

def solve_and_render(fr_root, dict_path, report_path, preview_dir):
    d = json.loads(Path(dict_path).read_text())
    ls = json.loads((fr_root / "data/layouts/layouts.json").read_text())["layouts"]
    by_id = {x.get("id", "").replace("LAYOUT_", ""): x for x in ls}
    tids = [
        "PALLET_TOWN", "VIRIDIAN_CITY", "PEWTER_CITY", "CERULEAN_CITY",
        "LAVENDER_TOWN", "VERMILION_CITY", "CELADON_CITY", "FUCHSIA_CITY",
        "CINNABAR_ISLAND", "SAFFRON_CITY", "INDIGO_PLATEAU_EXTERIOR",
        "ONE_ISLAND", "TWO_ISLAND", "THREE_ISLAND", "FOUR_ISLAND",
        "FIVE_ISLAND", "SIX_ISLAND", "SEVEN_ISLAND",
    ]
    n = 0
    for tid in tids:
        r = by_id.get(tid)
        if not r: continue
        pd, sd = _ts_dir(fr_root, r["primary_tileset"]), _ts_dir(fr_root, r["secondary_tileset"])
        if not pd or not sd: continue
        mb = (pd/"metatiles.bin").read_bytes().ljust(640*16, b"\0") + (sd/"metatiles.bin").read_bytes()
        pals = load_pals(pd/"palettes")[:6] + load_pals(sd/"palettes")[6:13]
        out = Path(preview_dir) / (r["name"].replace("_Layout", "") + ".png")
        render_fr_maps(fr_root/r["blockdata_filepath"], r["width"], r["height"], mb, load_4bpp_tiles(pd/"tiles.png"), load_4bpp_tiles(sd/"tiles.png"), pals, out)
        n += 1
    hit, tot, by_ts = score_roundtrip(fr_root, d)
    pct = (hit / tot * 100) if tot else 0.0
    rows = [f"| `{k}` | {v[0]}/{v[1]} | {v[0]/v[1]*100:.1f}% |" for k, v in sorted(by_ts.items())]
    print(f"3-Tier Reverse Kanto parity: {hit}/{tot} ({pct:.1f}%)")
    Path(report_path).write_text("\n".join([f"# Roundtrip Validation\n- Kanto parity: **{hit}/{tot} ({pct:.1f}%)**\n", "| Tileset Key | Matched | Parity |", "|---|---|---|"] + rows) + "\n")
    if False: Path(report_path).write_text(f"# Roundtrip Validation\n- Keys: {len(d)}\n- Rendered: {n}\n")
    print(f"Rendered {n} full-palette FireRed maps -> {preview_dir}")

def score_roundtrip(fr_root, d):
    import auto_calibrator as ac, kanto_trainer as kt
    st = ac.load_state()
    tri = json.loads(Path("pret_comparison/scripts/gen1_tri_dictionary.json").read_text())["pairs"]["pr_to_pm"]
    dims, _, hdrs = kt.load_meta()
    lays = {x["id"]: x for x in json.loads((fr_root/"data/layouts/layouts.json").read_text())["layouts"] if isinstance(x, dict) and "id" in x}
    tot = hit = 0; by_ts = {}
    for gc, fn in kt.SHARED:
        if gc not in hdrs or gc not in dims: continue
        nm, ts = hdrs[gc]; w, h = dims[gc]
        bp, fj = Path(f"pret_repos/pokered/maps/{nm}.blk"), fr_root/"data/maps"/fn/"map.json"
        if not (bp.exists() and fj.exists()): continue
        lay = lays.get(json.loads(fj.read_text()).get("layout"))
        if not lay: continue
        raw = (fr_root/lay["blockdata_filepath"]).read_bytes()
        g = [struct.unpack_from("<H", raw, i)[0] for i in range(0, len(raw), 2)]
        pk = ts + "|" + lay["primary_tileset"]; tk = f"{pk}+{lay['secondary_tileset']}"
        qs = [[ac.q2x2(g, lay["width"], lay["height"], w, h, bx, by) for bx in range(w)] for by in range(h)]
        pr_g = [[st["single"].get(f"{pk}|{qs[by][bx]}", 1) for bx in range(w)] for by in range(h)]
        blk = bp.read_bytes(); mh = mt = 0
        for by in range(h):
            for bx in range(w):
                nb = f"{pr_g[by-1][bx] if by>0 else -1},{pr_g[by+1][bx] if by+1<h else -1},{pr_g[by][bx-1] if bx>0 else -1},{pr_g[by][bx+1] if bx+1<w else -1}"
                rb = st["ctx"].get(f"{pk}|{qs[by][bx]}|{nb}", pr_g[by][bx])
                pm_b = int(tri.get(f"{ts}|{rb:02x}", f"{rb:02x}"), 16)
                if pm_b == blk[by*w+bx]: mh += 1
                mt += 1
        hit += mh; tot += mt; by_ts[tk] = [by_ts.get(tk, [0, 0])[0] + mh, by_ts.get(tk, [0, 0])[1] + mt]
    return hit, tot, by_ts
