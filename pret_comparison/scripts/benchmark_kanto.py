import os, re, struct
from collections import Counter, defaultdict
import convert_sevii_spatial as cs

def role(pts, b):
    if pts == "OVERWORLD":
        if b in (0x43, 0x14, 0x18, 0x19, 0x64, 0x6b): return "WATER"
        if b == 0x31: return "TALL_GRASS"
        if b in (0x1d, 0x1e, 0x1f): return "LEDGE"
        if b in (0x20, 0x21, 0x38, 0x39, 0x3c, 0x3d, 0x72, 0x73, 0x7c, 0x06): return "BUILDING_DOOR"
        if b in (0x01, 0x7b, 0x00, 0x0c, 0x0d, 0x0e, 0x10, 0x11, 0x12): return "WALK"
        return "SOLID_TREE"
    if pts == "FOREST": return "WALK_GRASS" if b in (0x01, 0x02, 0x14, 0x15, 0x20, 0x32, 0x35) else "SOLID_TREE"
    if pts == "CAVERN": return "WALK" if b in (0x01, 0x28, 0x14) else "SOLID_WALL"
    return "WALK" if b == 0x01 else "SOLID"

targets = [("PalletTown", "PALLET_TOWN", "OVERWORLD", "PalletTown"), ("CinnabarIsland", "CINNABAR_ISLAND", "OVERWORLD", "CinnabarIsland"), ("ViridianForest", "VIRIDIAN_FOREST", "FOREST", "ViridianForest"), ("CeruleanCity", "CERULEAN_CITY", "OVERWORLD", "CeruleanCity"), ("MtMoon1F", "MT_MOON_1F", "CAVERN", "MtMoon_1F")]

for name, const, pts, fm in targets:
    qv, mv, bv = defaultdict(Counter), defaultdict(Counter), defaultdict(Counter)
    for hdr in cs.glob.glob(os.path.join(cs.pr, "data/maps/headers/*.asm")):
        m = re.search(r"map_header\s+(\w+),\s*(\w+),\s*(\w+)", open(hdr).read())
        if not m or m.group(1) == name: continue
        n, c, t = m.groups(); sn = cs.to_snake(n)
        if sn not in cs.fr_by_snake or c not in cs.pr_dims: continue
        lay = cs.fr_layouts.get(cs.fr_maps[cs.fr_by_snake[sn]].get("layout"))
        if not lay: continue
        bp, kp = os.path.join(cs.fr, lay["blockdata_filepath"]), os.path.join(cs.pr, f"maps/{n}.blk")
        if not (os.path.exists(bp) and os.path.exists(kp)): continue
        pb = open(kp, "rb").read(); pw, ph = cs.pr_dims[c]; fw, fh = int(lay["width"]), int(lay["height"])
        raw = open(bp, "rb").read()
        if len(raw) < fw*fh*2 or len(pb) < pw*ph: continue
        fg = struct.unpack(f"<{fw*fh}H", raw[:fw*fh*2])
        ox, oy = (2 if fw == pw*2+4 else 0), (1 if fh == ph*2+2 else (2 if fh == ph*2+4 else 0))
        iw, ih = fw - 2*ox, fh - 2*oy
        for py in range(ph):
            for px in range(pw):
                q = [(cs.get_mt_info(lay, fg[min(fh-1, oy+int((py+0.25+0.5*dy)*ih/ph))*fw + min(fw-1, ox+int((px+0.25+0.5*dx)*iw/pw))] & 0x3FF) + ((fg[min(fh-1, oy+int((py+0.25+0.5*dy)*ih/ph))*fw + min(fw-1, ox+int((px+0.25+0.5*dx)*iw/pw))] >> 10) & 0x3,)) for dy in (0,1) for dx in (0,1)]
                b = pb[py*pw+px]; qv[(t, tuple((x[0], x[1]) for x in q))][b] += 1; mv[(t, q[0][0], q[0][1])][b] += 1
                if q[0][2] != 0: bv[(t, q[0][2], q[0][3])][b] += 1
    bq, bm, bb = {k: v.most_common(1)[0][0] for k, v in qv.items()}, {k: v.most_common(1)[0][0] for k, v in mv.items()}, {k: v.most_common(1)[0][0] for k, v in bv.items()}
    real = open(os.path.join(cs.pr, f"maps/{name}.blk"), "rb").read(); pw, ph = cs.pr_dims[const]; lay = cs.fr_layouts[cs.fr_maps[fm]["layout"]]
    fw, fh = int(lay["width"]), int(lay["height"]); fg = struct.unpack(f"<{fw*fh}H", open(os.path.join(cs.fr, lay["blockdata_filepath"]), "rb").read()[:fw*fh*2])
    ox, oy = (2 if fw == pw*2+4 else 0), (1 if fh == ph*2+2 else (2 if fh == ph*2+4 else 0)); iw, ih = fw - 2*ox, fh - 2*oy
    gen = bytearray(pw * ph)
    for py in range(ph):
        for px in range(pw):
            q = [(cs.get_mt_info(lay, fg[min(fh-1, oy+int((py+0.25+0.5*dy)*ih/ph))*fw + min(fw-1, ox+int((px+0.25+0.5*dx)*iw/pw))] & 0x3FF) + ((fg[min(fh-1, oy+int((py+0.25+0.5*dy)*ih/ph))*fw + min(fw-1, ox+int((px+0.25+0.5*dx)*iw/pw))] >> 10) & 0x3,)) for dy in (0,1) for dx in (0,1)]
            qk, mk, bk = (pts, tuple((x[0], x[1]) for x in q)), (pts, q[0][0], q[0][1]), (pts, q[0][2], q[0][3])
            gen[py*pw+px] = bq.get(qk) if qk in bq else (bm.get(mk) if mk in bm else (bb.get(bk) if bk in bb else cs.semantic_block(pts, q[0][2], q[0][3])))
    gen, _ = cs.recursive_refine(gen, pw, ph, pts, [])
    ok = sum(1 for a, b in zip(real, gen) if role(pts, a) == role(pts, b))
    print(f"{name:<16} ({pw:2d}x{ph:<2d}) terrain-role match: {ok:3d}/{pw*ph:3d} ({ok*100/(pw*ph):5.1f}%)")
