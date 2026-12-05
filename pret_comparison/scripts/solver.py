import hashlib

def dedup_shared(all_p, dims, hdrs, lays, fmaps):
    seen, uniq = set(), []
    for g, f in all_p:
        nm, ts = hdrs[g]; lay = lays[fmaps[f]]
        rb = (PR / f"maps/{nm}.blk").read_bytes()
        fb = (FR / lay["blockdata_filepath"]).read_bytes()
        sig = hashlib.sha1(
            f"{dims[g]}|{ts}|{lay['primary_tileset']}|"
            f"{lay.get('secondary_tileset')}".encode() + rb + fb
        ).hexdigest()
        if sig not in seen:
            seen.add(sig); uniq.append((g, f))
    return uniq
import hashlib

def dedup_shared(all_p, dims, hdrs, lays, fmaps):
    seen, uniq = set(), []
    for g, f in all_p:
        nm, ts = hdrs[g]; lay = lays[fmaps[f]]
        rb = (PR / f"maps/{nm}.blk").read_bytes()
        fb = (FR / lay["blockdata_filepath"]).read_bytes()
        sig = hashlib.sha1(
            f"{dims[g]}|{ts}|{lay['primary_tileset']}|"
            f"{lay.get('secondary_tileset')}".encode() + rb + fb
        ).hexdigest()
        if sig not in seen:
            seen.add(sig); uniq.append((g, f))
    return uniq
from collections import deque
import json, pathlib, struct, sys
from PIL import Image, ImageChops
sys.path.append("pret_comparison/scripts")
import grid_0pct, kanto_trainer as kt, render_pred_fr as rpf

PR = pathlib.Path("pret_repos/pokered")
FR = pathlib.Path("pret_repos/pokefirered")
pr, fr = PR, FR
STATE = pathlib.Path("pret_comparison/scripts/bidir_state.json")

def q2x2(g, fw, fh, w, h, bx, by):
    ox = (fw - w * 2) // 2 if fw >= w * 2 else (2 if fw == w * 2 + 4 else 0)
    oy = (fh - h * 2) // 2 if fh >= h * 2 else (2 if fh == h * 2 + 4 else 0)
    fx, fy = min(fw - 2, max(0, ox + bx * 2)), min(fh - 2, max(0, oy + by * 2))
    return ",".join(f"{g[(fy+dy)*fw+fx+dx]&0x3FF:03x}"
                    for dy in (0, 1) for dx in (0, 1))

def _nb8(grid, w, h, bx, by):
    pts = []
    for dy, dx in ((-1,0),(1,0),(0,-1),(0,1),(-1,-1),(-1,1),(1,-1),(1,1)):
        ny, nx = by + dy, bx + dx
        v = (grid[ny*w+nx] if isinstance(grid, (bytes, bytearray)) else grid[ny][nx]) if 0 <= ny < h and 0 <= nx < w else "-1"
        pts.append(str(v))
    return ",".join(pts[:4]), ",".join(pts)

DICT_KEYS = ("fwd_s","fwd_c","fwd_c8","fwd_xy",
             "rev_s","rev_c","rev_c8","rev_xy")

def load_state(full=False):
    st = {} if full or not STATE.exists() else json.loads(STATE.read_text())
    for k in DICT_KEYS:
        st.setdefault(k, {})
    st.setdefault("pass", 0); st.setdefault("solved", [])
    st.setdefault("zero_pct", []); return st

def _render_kanto(st, dims, tsets, hdrs, lays, fmaps, gt_k, pk_k, skip):
    tri = json.loads(pathlib.Path(
        "pret_comparison/scripts/gen1_tri_dictionary.json"
    ).read_text())["pairs"]["pr_to_pm"]
    for gc, fn in sorted(kt.SHARED):
        if gc in skip or gc not in dims or gc not in hdrs: continue
        if fn not in fmaps: continue
        nm, ts = hdrs[gc]; w, h = dims[gc]; lay = lays[fmaps[fn]]
        raw = (FR / lay["blockdata_filepath"]).read_bytes()
        g = [struct.unpack_from("<H", raw, i)[0]
             for i in range(0, len(raw), 2)]
        pk = f"{ts}|{lay['primary_tileset']}"
        qs = [[q2x2(g, lay["width"], lay["height"], w, h, bx, by)
               for bx in range(w)] for by in range(h)]
        pg = [[st["rev_s"].get(f"{pk}|{qs[by][bx]}", 1)
               for bx in range(w)] for by in range(h)]
        out = bytearray()
        for by in range(h):
            for bx in range(w):
                nb4, nb8 = _nb8(pg, w, h, bx, by); q = qs[by][bx]
                rb = st["rev_xy"].get(f"{nm}:{bx},{by}")
                if rb is None: rb = st["rev_c8"].get(f"{pk}|{q}|{nb8}")
                if rb is None: rb = st["rev_c"].get(f"{pk}|{q}|{nb4}")
                if rb is None: rb = pg[by][bx]
                out.append(rb)
        mb = (PR / f"maps/{nm}.blk").read_bytes()
        i1 = kt.render(bytes(out), w, h, ts, tsets, [False] * len(out))
        i2 = kt.render(mb, w, h, ts, tsets, [False] * len(mb))
        if i1: i1.save(pk_k / f"{nm}.png")
        if i2: i2.save(gt_k / f"{nm}.png")

def _eval_map(st, gc, fn, nm, ts, w, h, lay, pf, gf, pk_k, gt_k):
    blk = (PR / f"maps/{nm}.blk").read_bytes()
    raw = (FR / lay["blockdata_filepath"]).read_bytes()
    g = [struct.unpack_from("<H", raw, i)[0] for i in range(0, len(raw), 2)]
    pk = f"{ts}|{lay['primary_tileset']}"
    qs = [[q2x2(g, lay["width"], lay["height"], w, h, bx, by)
           for bx in range(w)] for by in range(h)]
    pg = [[st["rev_s"].get(f"{pk}|{qs[by][bx]}", 1)
           for bx in range(w)] for by in range(h)]
    p1, p2 = pf / f"{fn}.png", gf / f"{fn}.png"
    i1 = Image.open(p1) if p1.exists() else None
    i2 = Image.open(p2) if p2.exists() else None
    fw, fh_l = lay["width"], lay["height"]
    ox = (fw - w * 2) // 2 if fw >= w * 2 else (2 if fw == w * 2 + 4 else 0)
    oy = (fh_l - h * 2) // 2 if fh_l >= h * 2 else (2 if fh_l == h * 2 + 4 else 0)
    k1, k2 = pk_k / f"{nm}.png", gt_k / f"{nm}.png"
    dk = ImageChops.difference(Image.open(k1), Image.open(k2)) if (
        k1.exists() and k2.exists()
        and Image.open(k1).size == Image.open(k2).size) else None
    bg = [[blk[by * w + bx] for bx in range(w)] for by in range(h)]
    fh = ft = rh = rt = upd = 0
    for by in range(h):
        for bx in range(w):
            box = (bx * 32, by * 32, (bx + 1) * 32, (by + 1) * 32)
            b, q = bg[by][bx], qs[by][bx]
            if i1 and i2:
                ft += 1
                fx = min(fw - 2, max(0, ox + bx * 2))
                fy = min(fh_l - 2, max(0, oy + by * 2))
                b2 = (fx * 16, fy * 16, fx * 16 + 32, fy * 16 + 32)
                if not ImageChops.difference(
                        i1.crop(box), i2.crop(b2)).getbbox():
                    fh += 1
                else:
                    nb4, nb8 = _nb8(bg, w, h, bx, by)
                    k4, k8 = f"{pk}|{b:02x}|{nb4}", f"{pk}|{b:02x}|{nb8}"
                    if k4 not in st["fwd_c"]:
                        st["fwd_c"][k4] = q; upd += 1
                    elif st["fwd_c"][k4] != q:
                        if k8 not in st["fwd_c8"]:
                            st["fwd_c8"][k8] = q; upd += 1
                        elif st["fwd_c8"][k8] != q:
                            if st["fwd_xy"].get(f"{nm}:{bx},{by}") != q:
                                st["fwd_xy"][f"{nm}:{bx},{by}"] = q; upd += 1
                    elif st["fwd_xy"].get(f"{nm}:{bx},{by}") != q:
                        st["fwd_xy"][f"{nm}:{bx},{by}"] = q; upd += 1
                    st["rev_s"].setdefault(f"{pk}|{q}", b)
                    st["fwd_xy"][f"{nm}:{bx},{by}"] = q; upd += 1
            if dk is not None:
                rt += 1
                if not dk.crop(box).getbbox():
                    rh += 1
                else:
                    nb4, nb8 = _nb8(pg, w, h, bx, by)
                    k4, k8 = f"{pk}|{q}|{nb4}", f"{pk}|{q}|{nb8}"
                    if k4 not in st["rev_c"]:
                        st["rev_c"][k4] = b; upd += 1
                    elif st["rev_c"][k4] != b:
                        if k8 not in st["rev_c8"]:
                            st["rev_c8"][k8] = b; upd += 1
                        elif st["rev_c8"][k8] != b:
                            if st["rev_xy"].get(f"{nm}:{bx},{by}") != b:
                                st["rev_xy"][f"{nm}:{bx},{by}"] = b; upd += 1
                    elif st["rev_xy"].get(f"{nm}:{bx},{by}") != b:
                        st["rev_xy"][f"{nm}:{bx},{by}"] = b; upd += 1
                    st["fwd_s"].setdefault(f"{pk}|{b:02x}", q)
                    st["rev_xy"][f"{nm}:{bx},{by}"] = b; upd += 1
    return fh, ft, rh, rt, upd

def _diff_dicts(old_st, new_st):
    diffs = []
    for k in DICT_KEYS:
        a, b = old_st.get(k, {}), new_st.get(k, {})
        if a != b:
            add = len(set(b) - set(a))
            rem = len(set(a) - set(b))
            chg = sum(1 for x in set(a) & set(b) if a[x] != b[x])
            diffs.append(f"{k}: +{add} -{rem} ~{chg}")
    return diffs

def run_solver(full=False):
    orig = json.loads(STATE.read_text()) if STATE.exists() else {}
    st = load_state(full=full)
    dims, tsets, hdrs = kt.load_meta()
    ls = json.loads((FR / "data/layouts/layouts.json").read_text())["layouts"]
    lays = {x["id"]: x for x in ls if isinstance(x, dict) and "id" in x}
    fmaps = {m.parent.name: json.loads(m.read_text()).get("layout")
             for m in (FR / "data/maps").glob("*/map.json")}
    base = pathlib.Path("pret_comparison/previews")
    pf, gf = base / "predicted_firered", base / "FireRed"
    pk_k, gt_k = base / "predicted_kanto", base / "Kanto"
    pk_k.mkdir(parents=True, exist_ok=True)
    gt_k.mkdir(parents=True, exist_ok=True)
    for k in ("solved_r", "solved_fr", "zero_r", "zero_fr"):
        st.setdefault(k, [])
    all_p = [(g, f) for g, f in sorted(kt.SHARED)
             if g in dims and g in hdrs and f in fmaps
             and (gf / f"{f}.png").exists()]
    all_p = dedup_shared(all_p, dims, hdrs, lays, fmaps)
    st['unique_shared'] = [g for g, _ in all_p]
    all_p = dedup_shared(all_p, dims, hdrs, lays, fmaps)
    st['unique_shared'] = [g for g, _ in all_p]
    hist, last = deque(maxlen=4), None
    while True:
        skip = (set(st["solved"]) 
                | (set(st["solved_r"]) & set(st["solved_fr"]))
                )
        active = [(g, f) for g, f in all_p if g not in skip]
        if not active: break
        rpf.render_fr(st, skip)
        _render_kanto(st, dims, tsets, hdrs, lays, fmaps, gt_k, pk_k, skip)
        fh = ft = rh = rt = upd = 0; r_sc, fr_sc = {}, {}
        for gc, fn in active:
            nm, ts = hdrs[gc]; w, h = dims[gc]
            a, b, c, d, u = _eval_map(
                st, gc, fn, nm, ts, w, h, lays[fmaps[fn]], pf, gf, pk_k, gt_k)
            fh += a; ft += b; rh += c; rt += d; upd += u
            if b > 0: fr_sc[fn] = round(a / b * 100, 1)
            if d > 0: r_sc[nm] = round(c / d * 100, 1)
            st.setdefault("scores", {})[gc] = [round(c / d * 100, 1) if d else 0.0, round(a / b * 100, 1) if b else 0.0]
            if b > 0 and a == b and fn not in st["solved_fr"]:
                st["solved_fr"].append(fn)
            if d > 0 and c == d and nm not in st["solved_r"]:
                st["solved_r"].append(nm)
            if b > 0 and a == 0 and fn not in st["zero_fr"]:
                st["zero_fr"].append(fn)
            if d > 0 and c == 0 and nm not in st["zero_r"]:
                st["zero_r"].append(nm)
            if b > 0 and d > 0 and a == b and c == d:
                if gc not in st["solved"]: st["solved"].append(gc)
            elif (not full or st["pass"] >= 3) and ((b > 0 and a == 0) or (d > 0 and c == 0)):
                if gc not in st["zero_pct"]: st["zero_pct"].append(gc)
        st["pass"] += 1; STATE.write_text(json.dumps(st, indent=2))
        mr = min(r_sc.values()) if r_sc else 0.0
        mf = min(fr_sc.values()) if fr_sc else 0.0
        lr = sorted(k for k, v in r_sc.items() if v == mr)
        lf = sorted(k for k, v in fr_sc.items() if v == mf)
        last = (st["pass"], len(active), fh, ft, rh, rt, upd, mr, lr, mf, lf)
        fp = (fh / ft * 100) if ft else 0.0
        rp = (rh / rt * 100) if rt else 0.0
        if full and st['pass'] < 3:
            print(f"Pass {st['pass']} (Warmup) | Maps: {len(active)}"
                  f" | +{upd} rules")
        else:
            print(f"Pass {st['pass']} | Maps: {len(active)}")
            print(f"R <-> FR: {fh}/{ft} ({fp:.2f}%) | +{upd}")
            print(f"FR <-> R: {rh}/{rt} ({rp:.2f}%)")
            print(f"100%: {len(st['solved_r'])}R {len(st['solved_fr'])}FR")
            print(f"{mr:g}% R: {','.join(lr) or 'none'}")
            print(f"{mf:g}% FR: {','.join(lf) or 'none'}")
        hist.append((fh, ft, rh, rt, upd))
        if len(hist) == 4 and (len(set(hist)) == 1
                or (hist[0] == hist[2] and hist[1] == hist[3])):
            print("Stopped: steady state or 2-cycle oscillation.")
            break
    if last:
        p, m, fh, ft, rh, rt, u, mr, lr, mf, lf = last
        print(f"\nFinal (Pass {p}) | Maps: {m}")
        print(f"R <-> FR: {fh}/{ft} | FR <-> R: {rh}/{rt} | +{u}")
        print(f"100%: {len(st['solved_r'])}R {len(st['solved_fr'])}FR")
        print(f"{mr:g}% R: {','.join(lr) or 'none'}")
        print(f"{mf:g}% FR: {','.join(lf) or 'none'}")
    if full and orig and last:
        _, _, fh, _, rh, _, _, _, _, _, _ = last
        ofh, orh = orig.get("best_fh", 0), orig.get("best_rh", 0)
        if ofh > fh:
            for k in ("fwd_s","fwd_c","fwd_c8","fwd_xy","solved_fr"):
                st[k] = orig.get(k, st[k])
            fh = ofh
        if orh > rh:
            for k in ("rev_s","rev_c","rev_c8","rev_xy","solved_r"):
                st[k] = orig.get(k, st[k])
            rh = orh
        st["solved"] = sorted(
            set(orig.get("solved", [])) | set(st.get("solved", [])))
        st["best_fh"], st["best_rh"] = fh, rh
        STATE.write_text(json.dumps(st, indent=2))
        diffs = _diff_dicts(orig, st)
        print("Merged best FWD + REV dictionaries.")
        print("Diffs:", " | ".join(diffs) if diffs else "none")

    grid_0pct.build_grids(st)
    import shutil
    for d in (pk_k, pf):
        if d.exists(): shutil.rmtree(d)
    print('Dropped predicted_kanto & predicted_firered')

if __name__ == "__main__":
    run_solver(full=("--full" in sys.argv or "-f" in sys.argv))
