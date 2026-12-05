import json, pathlib, struct, sys
from PIL import Image, ImageChops
sys.path.append("pret_comparison/scripts")
import auto_calibrator as ac, bidir_loop as bl, kanto_trainer as kt
import render_pred_fr as rpf

def _nb8(grid, w, h, bx, by):
    pts = []
    for dy, dx in ((-1,0),(1,0),(0,-1),(0,1),(-1,-1),(-1,1),(1,-1),(1,1)):
        ny, nx = by + dy, bx + dx
        v = (grid[ny*w+nx] if isinstance(grid, (bytes, bytearray))
             else grid[ny][nx]) if 0 <= ny < h and 0 <= nx < w else "-1"
        pts.append(str(v))
    return ",".join(pts[:4]), ",".join(pts)

def _render_kanto(st, dims, tsets, hdrs, lays, fmaps, gt_k, pk_k):
    tri = json.loads(pathlib.Path(
        "pret_comparison/scripts/gen1_tri_dictionary.json"
    ).read_text())["pairs"]["pr_to_pm"]
    for gc, fn in sorted(kt.SHARED):
        if gc not in dims or gc not in hdrs or fn not in fmaps: continue
        nm, ts = hdrs[gc]; w, h = dims[gc]; lay = lays.get(fmaps[fn])
        raw = (ac.fr/lay["blockdata_filepath"]).read_bytes()
        g = [struct.unpack_from("<H", raw, i)[0]
             for i in range(0, len(raw), 2)]
        pk = ts + "|" + lay["primary_tileset"]
        qs = [[ac.q2x2(g, lay["width"], lay["height"], w, h, bx, by)
               for bx in range(w)] for by in range(h)]
        pg = [[st["rev_s"].get(f"{pk}|{qs[by][bx]}", 1)
               for bx in range(w)] for by in range(h)]
        out = bytearray()
        for by in range(h):
            for bx in range(w):
                nb4, nb8 = _nb8(pg, w, h, bx, by); q = qs[by][bx]
                rb = (st.get("rev_xy", {}).get(f"{nm}:{bx},{by}")
                      or st.get("rev_c8", {}).get(f"{pk}|{q}|{nb8}") or st["rev_c"].get(f"{pk}|{q}|{nb4}") or pg[by][bx])
                out.append(int(tri.get(f"{ts}|{rb:02x}", f"{rb:02x}"), 16))
        mb = pathlib.Path(f"maps/{nm}.blk").read_bytes()
        i1 = kt.render(bytes(out), w, h, ts, tsets, [False]*len(out))
        i2 = kt.render(mb, w, h, ts, tsets, [False]*len(mb))
        if i1: i1.save(pk_k / f"{nm}.png")
        if i2: i2.save(gt_k / f"{nm}.png")

def run_coupled():
    st = bl.load(); st.setdefault("fwd_c8", {}); st.setdefault("rev_c8", {}); st.setdefault("fwd_xy", {}); st.setdefault("rev_xy", {}); st.setdefault("solved", [])
    dims, tsets, hdrs = kt.load_meta()
    ls = json.loads((ac.fr/"data/layouts/layouts.json").read_text())["layouts"]
    lays = {x["id"]: x for x in ls if isinstance(x, dict) and "id" in x}
    fmaps = {m.parent.name: json.loads(m.read_text()).get("layout")
             for m in (ac.fr/"data/maps").glob("*/map.json")}
    pf = pathlib.Path("pret_comparison/previews/predicted_firered")
    gf = pathlib.Path("pret_comparison/previews/FireRed")
    pk_k = pathlib.Path("pret_comparison/previews/predicted_kanto")
    gt_k = pathlib.Path("pret_comparison/previews/Kanto")
    pk_k.mkdir(parents=True, exist_ok=True); gt_k.mkdir(parents=True, exist_ok=True)
    target = None
    while True:
        pairs = [(gc, fn) for gc, fn in sorted(kt.SHARED)
                 if not target or gc == target]
        rpf.render_fr(st)
        _render_kanto(st, dims, tsets, hdrs, lays, fmaps, gt_k, pk_k) if not target else None
        fh = ft = rh = rt = upd = 0; fm, rm = {}, {}
        for gc, fn in pairs:
            if gc not in dims or gc not in hdrs or fn not in fmaps: continue
            if gc in st['solved']: continue
            nm, ts = hdrs[gc]; w, h = dims[gc]; lay = lays.get(fmaps[fn])
            blk = (ac.pr/f"maps/{nm}.blk").read_bytes()
            bg = [[blk[by*w+bx] for bx in range(w)] for by in range(h)]
            raw = (ac.fr/lay["blockdata_filepath"]).read_bytes()
            g = [struct.unpack_from("<H", raw, i)[0]
                 for i in range(0, len(raw), 2)]
            pk = ts + "|" + lay["primary_tileset"]
            qs = [[ac.q2x2(g, lay["width"], lay["height"], w, h, bx, by)
                   for bx in range(w)] for by in range(h)]
            pg = [[st["rev_s"].get(f"{pk}|{qs[by][bx]}", 1)
                   for bx in range(w)] for by in range(h)]
            p1, p2 = pf/f"{fn}.png", gf/f"{fn}.png"
            i1 = Image.open(p1) if p1.exists() else None
            i2 = Image.open(p2) if p2.exists() else None
            fw, fh_l = lay["width"], lay["height"]
            ox = 2 if fw == w*2+4 else (1 if fw == w*2+2 else 0)
            oy = 2 if fh_l == h*2+4 else (1 if fh_l == h*2+2 else 0)
            iw, ih = max(1, fw-2*ox), max(1, fh_l-2*oy)
            k1, k2 = pk_k/f"{nm}.png", gt_k/f"{nm}.png"
            dk = ImageChops.difference(Image.open(k1), Image.open(k2)) if (
                k1.exists() and k2.exists() and Image.open(k1).size == Image.open(k2).size) else None
            for by in range(h):
                for bx in range(w):
                    box = (bx*32, by*32, (bx+1)*32, (by+1)*32)
                    b, q = bg[by][bx], qs[by][bx]
                    if i1 and i2:
                        ft += 1; fm.setdefault(fn, [0,0])[1] += 1
                        fx = min(fw-2, max(0, ox + int(bx / max(1, w) * iw)))
                        fy = min(fh_l-2, max(0, oy + int(by / max(1, h) * ih)))
                        b2 = (fx*16, fy*16, fx*16+32, fy*16+32)
                        if not ImageChops.difference(i1.crop(box), i2.crop(b2)).getbbox(): fh += 1; fm[fn][0] += 1
                        else:
                            nb4, nb8 = _nb8(bg, w, h, bx, by)
                            k4, k8 = f"{pk}|{b:02x}|{nb4}", f"{pk}|{b:02x}|{nb8}"
                            if st["fwd_c"].get(k4) != q:
                                st["fwd_c"][k4] = q; upd += 1
                            elif k8 not in st["fwd_c8"]:
                                st["fwd_c8"][k8] = q; upd += 1
                            elif st["fwd_xy"].get(f"{fn}:{bx},{by}") != q:
                                st["fwd_xy"][f"{fn}:{bx},{by}"] = q; upd += 1
                            st["rev_s"].setdefault(f"{pk}|{q}", b)
                    if dk is not None:
                        rt += 1; rm.setdefault(nm, [0,0])[1] += 1
                        if not dk.crop(box).getbbox(): rh += 1; rm[nm][0] += 1
                        else:
                            nb4, nb8 = _nb8(pg, w, h, bx, by)
                            k4, k8 = f"{pk}|{q}|{nb4}", f"{pk}|{q}|{nb8}"
                            if st["rev_c"].get(k4) != b:
                                st["rev_c"][k4] = b; upd += 1
                            elif k8 not in st["rev_c8"]:
                                st["rev_c8"][k8] = b; upd += 1
                            elif st["rev_xy"].get(f"{nm}:{bx},{by}") != b:
                                st["rev_xy"][f"{nm}:{bx},{by}"] = b; upd += 1
                            st["fwd_s"].setdefault(f"{pk}|{b:02x}", q)
        st["pass"] += 1; bl.STATE.write_text(json.dumps(st, indent=2))
        fp = (fh/ft*100) if ft else 0.0; rp = (rh/rt*100) if rt else 0.0
        print(f"Pass {st['pass']}: Red->FR {fh}/{ft} ({fp:.2f}%) | FR->Red {rh}/{rt} ({rp:.2f}%) | +{upd}")
        def _bw(d):
            s = sorted(d.items(), key=lambda x: x[1][0]/max(1,x[1][1]))
            w, b = s[0], s[-1]
            return f"Best {b[0]} {b[1][0]}/{b[1][1]} ({b[1][0]/b[1][1]*100:.1f}%) | Worst {w[0]} {w[1][0]}/{w[1][1]} ({w[1][0]/w[1][1]*100:.1f}%)"
        if fm: print("  Red->FR:", _bw(fm))
        if rm: print("  FR->Red:", _bw(rm))
        if target and fh == ft and rh == rt and ft > 0:
            if target not in st['solved']: st['solved'].append(target)
        if target and ((fh == ft and rh == rt) or upd == 0):
            print(f"  -> Locked target {target}: Red->FR {fh}/{ft}, FR->Red {rh}/{rt}")
            target = None; continue
        if not target:
            if (fh == ft and rh == rt) or upd == 0: break
            for k, v in kt.SHARED:
                if k in hdrs and v in fm and hdrs[k][0] in rm:
                    if fm[v][0] == fm[v][1] > 0 and rm[hdrs[k][0]][0] == rm[hdrs[k][0]][1] > 0:
                        if k not in st['solved']: st['solved'].append(k)
            sc = {k: (fm.get(v,[1,1])[0]/max(1,fm.get(v,[1,1])[1]) +
                      rm.get(hdrs[k][0],[1,1])[0]/max(1,rm.get(hdrs[k][0],[1,1])[1]))
                  for k, v in kt.SHARED if k in hdrs and k not in st['solved']}
            pass
        else:
            rpf.render_fr(st); _render_kanto(st, dims, tsets, hdrs, lays, fmaps, gt_k, pk_k)

if __name__ == "__main__":
    run_coupled()
