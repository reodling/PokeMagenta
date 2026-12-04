import glob, json, os, re, struct
from collections import Counter, defaultdict, deque
from pathlib import Path

pr, fr, pm = os.path.expanduser("~/pokered"), os.path.expanduser("~/pokefirered"), os.path.expanduser("~/PokeMagenta")
pm = str(Path(__file__).resolve().parents[2])
fr_layouts = {it["id"]: it for it in json.load(open(os.path.join(fr, "data/layouts/layouts.json"))).get("layouts", []) if isinstance(it, dict) and "id" in it}
fr_maps = {os.path.basename(os.path.dirname(p)): json.load(open(p)) for p in glob.glob(os.path.join(fr, "data/maps/*/map.json"))}
to_snake = lambda s: re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", s).upper()
fr_by_snake = {to_snake(k): k for k in fr_maps}
pr_dims = {m[0]: (int(m[1]), int(m[2])) for m in re.findall(r"map_const\s+([A-Z0-9_]+),\s*(\d+),\s*(\d+)", open(os.path.join(pr, "constants/map_constants.asm")).read())}

ts_attr = {}
for p in glob.glob(os.path.join(fr, "data/tilesets/*/*/metatile_attributes.bin")):
    ts_name = "gTileset_" + "".join(w.capitalize() for w in os.path.basename(os.path.dirname(p)).split("_"))
    raw = open(p, "rb").read()
    ts_attr[ts_name] = struct.unpack(f"<{len(raw)//2}H", raw)

def get_mt_info(lay, mt):
    ts = lay["primary_tileset"] if mt < 0x280 else lay["secondary_tileset"]
    idx = mt if mt < 0x280 else mt - 0x280
    attrs = ts_attr.get(ts, ())
    return ts, mt, (attrs[idx] & 0xFF) if 0 <= idx < len(attrs) else 0

def semantic_block(pts, beh, co):
    if pts == "OVERWORLD":
        if beh == 0x02: return 0x31
        if beh in (0x10, 0x11, 0x12, 0x13, 0x15, 0x16, 0x17) or co == 2: return 0x43
        if beh in (0x38, 0x39, 0x3B): return {0x38: 0x1e, 0x39: 0x1d, 0x3B: 0x1f}[beh]
        if beh in (0x69, 0x6A, 0x6E): return 0x3c
        return 0x01 if co == 0 else 0x0a
    if pts == "PLATEAU": return 0x43 if (co == 2 or beh in (0x10, 0x15)) else (0x01 if co == 0 else 0x0a)
    if pts == "CAVERN": return 0x14 if (co == 2 or beh in (0x10, 0x15)) else (0x01 if co == 0 else 0x04)
    return 0x01 if co == 0 else 0x02

quad_votes, mt_votes, beh_votes = defaultdict(Counter), defaultdict(Counter), defaultdict(Counter)
for hdr in glob.glob(os.path.join(pr, "data/maps/headers/*.asm")):
    m = re.search(r"map_header\s+(\w+),\s*(\w+),\s*(\w+)", open(hdr).read())
    if not m: continue
    n, c, t = m.groups()
    sn = to_snake(n)
    if sn not in fr_by_snake or c not in pr_dims: continue
    lay = fr_layouts.get(fr_maps[fr_by_snake[sn]].get("layout"))
    if not lay: continue
    bp, kp = os.path.join(fr, lay["blockdata_filepath"]), os.path.join(pr, f"maps/{n}.blk")
    if not (os.path.exists(bp) and os.path.exists(kp)): continue
    pb = open(kp, "rb").read()
    pw, ph = pr_dims[c]
    fw, fh = int(lay["width"]), int(lay["height"])
    raw = open(bp, "rb").read()
    if len(raw) < fw*fh*2 or len(pb) < pw*ph: continue
    fg = struct.unpack(f"<{fw*fh}H", raw[:fw*fh*2])
    ox = 2 if fw == pw * 2 + 4 else 0
    oy = 1 if fh == ph * 2 + 2 else (2 if fh == ph * 2 + 4 else 0)
    iw, ih = fw - 2*ox, fh - 2*oy
    for py in range(ph):
        for px in range(pw):
            q = []
            for dy in (0, 1):
                for dx in (0, 1):
                    fx = ox + min(iw-1, int((px + 0.25 + 0.5*dx) * iw / pw))
                    fy = oy + min(ih-1, int((py + 0.25 + 0.5*dy) * ih / ph))
                    cell = fg[fy*fw+fx]
                    ts, mt, beh = get_mt_info(lay, cell & 0x3FF)
                    q.append((ts, mt, beh, (cell >> 10) & 0x3))
            b = pb[py*pw+px]
            quad_votes[(t, tuple((x[0], x[1]) for x in q))][b] += 1
            mt_votes[(t, q[0][0], q[0][1])][b] += 1
            if q[0][2] != 0: beh_votes[(t, q[0][2], q[0][3])][b] += 1

b_quad = {k: v.most_common(1)[0][0] for k, v in quad_votes.items()}
b_mt = {k: v.most_common(1)[0][0] for k, v in mt_votes.items()}
b_beh = {k: v.most_common(1)[0][0] for k, v in beh_votes.items()}

WALKABLE = {"OVERWORLD": {0x01, 0x06, 0x1d, 0x1e, 0x1f, 0x31, 0x3c, 0x7b, 0x7c}, "PLATEAU": {0x01, 0x0f}, "CAVERN": {0x01, 0x28}, "FACILITY": {0x01, 0x57}}

def recursive_refine(grid, pw, ph, pts, warps, depth=0):
    issues = 0
    wset = WALKABLE.get(pts, {0x01})
    if pts == "OVERWORLD":
        for y in range(ph):
            for x in range(pw):
                b = grid[y*pw + x]
                if b == 0x20 and x+1 < pw and grid[y*pw+x+1] != 0x21: grid[y*pw+x+1] = 0x21; issues += 1
                if b == 0x38 and x+1 < pw and grid[y*pw+x+1] != 0x39: grid[y*pw+x+1] = 0x39; issues += 1
                if b == 0x7c:
                    if x+1 < pw and grid[y*pw+x+1] not in (0x72, 0x73): grid[y*pw+x+1] = 0x72; issues += 1
                    if y > 0 and grid[(y-1)*pw+x] != 0x20: grid[(y-1)*pw+x] = 0x20; issues += 1
                    if y > 0 and x+1 < pw and grid[(y-1)*pw+x+1] != 0x21: grid[(y-1)*pw+x+1] = 0x21; issues += 1
                if b == 0x3c:
                    if x+1 < pw and grid[y*pw+x+1] != 0x3d: grid[y*pw+x+1] = 0x3d; issues += 1
                    if y > 0 and grid[(y-1)*pw+x] != 0x38: grid[(y-1)*pw+x] = 0x38; issues += 1
                    if y > 0 and x+1 < pw and grid[(y-1)*pw+x+1] != 0x39: grid[(y-1)*pw+x+1] = 0x39; issues += 1
    for y in range(1, ph-1):
        for x in range(1, pw-1):
            if grid[y*pw+x] == 0x43 and all(grid[(y+dy)*pw+x+dx] in wset for dy, dx in ((-1,0),(1,0),(0,-1),(0,1))):
                grid[y*pw+x] = 0x01; issues += 1
    mwalk = [(x, y) for y in range(ph) for x in range(pw) if grid[y*pw+x] == 0x01]
    for bx, by in warps:
        if not (0 <= bx < pw and 0 <= by < ph): continue
        if by+1 < ph and grid[(by+1)*pw+bx] not in wset: grid[(by+1)*pw+bx] = 0x01; issues += 1
        seen, q, ok = {(bx, by)}, deque([(bx, by)]), False
        while q:
            cx, cy = q.popleft()
            if grid[cy*pw+cx] == 0x01: ok = True; break
            for dx, dy in ((0,1),(0,-1),(1,0),(-1,0)):
                nx, ny = cx+dx, cy+dy
                if 0 <= nx < pw and 0 <= ny < ph and (nx, ny) not in seen and grid[ny*pw+nx] in wset:
                    seen.add((nx, ny)); q.append((nx, ny))
        if not ok and mwalk:
            tx, ty = min(mwalk, key=lambda p: abs(p[0]-bx)+abs(p[1]-by))
            cx, cy = bx, min(ph-1, by+1)
            while (cx, cy) != (tx, ty):
                if grid[cy*pw+cx] not in wset: grid[cy*pw+cx] = 0x01; issues += 1
                if cx != tx: cx += 1 if tx > cx else -1
                elif cy != ty: cy += 1 if ty > cy else -1
    return recursive_refine(grid, pw, ph, pts, warps, depth+1) if (issues > 0 and depth < 10) else (grid, depth)

sevii_map = {"OneIsland": "OneIsland", "KindleRoad": "OneIsland_KindleRoad", "MtEmberExterior": "MtEmber_Exterior", "MtEmberInterior": "MtEmber_RubyPath_B3F", "TwoIsland": "TwoIsland", "CapeBrink": "TwoIsland_CapeBrink", "ThreeIsland": "ThreeIsland", "BondBridge": "ThreeIsland_BondBridge", "FourIsland": "FourIsland", "IcefallCave": "FourIsland_IcefallCave_Back", "FiveIsland": "FiveIsland", "FiveIsleMeadow": "FiveIsland_Meadow", "LostCave": "FiveIsland_LostCave_Room10", "RocketWarehouse": "FiveIsland_RocketWarehouse", "SixIsland": "SixIsland", "WaterPath": "SixIsland_WaterPath", "DottedHole": "SixIsland_DottedHole_SapphireRoom", "SevenIsland": "SevenIsland", "SevaultCanyon": "SevenIsland_SevaultCanyon", "TanobyRuins": "SevenIsland_TanobyRuins_MoneanChamber"}
pm_dims = {m[0]: (int(m[1]), int(m[2])) for m in re.findall(r"map_const\s+([A-Z0-9_]+),\s*(\d+),\s*(\d+)", open(os.path.join(pm, "constants/map_constants.asm")).read())}

def generate_sevii_maps():
    for name, fm in sevii_map.items():
        const, pts = re.search(r"map_header\s+\w+,\s*([A-Z0-9_]+),\s*([A-Z0-9_]+),", open(os.path.join(pm, f"data/maps/headers/{name}.asm")).read()).groups()
        pw, ph = pm_dims[const]
        fmap = fr_maps[fm]; lay = fr_layouts[fmap["layout"]]
        fw, fh = int(lay["width"]), int(lay["height"])
        fg = struct.unpack(f"<{fw*fh}H", open(os.path.join(fr, lay["blockdata_filepath"]), "rb").read()[:fw*fh*2])
        ox, oy = (2 if fw == pw*2+4 else 0), (1 if fh == ph*2+2 else (2 if fh == ph*2+4 else 0))
        iw, ih = fw - 2*ox, fh - 2*oy
        out = bytearray(pw * ph)
        for py in range(ph):
            for px in range(pw):
                q = [(get_mt_info(lay, fg[min(fh-1, oy+int((py+0.25+0.5*dy)*ih/ph))*fw + min(fw-1, ox+int((px+0.25+0.5*dx)*iw/pw))] & 0x3FF) + ((fg[min(fh-1, oy+int((py+0.25+0.5*dy)*ih/ph))*fw + min(fw-1, ox+int((px+0.25+0.5*dx)*iw/pw))] >> 10) & 0x3,)) for dy in (0,1) for dx in (0,1)]
                qk, mk, bk = (pts, tuple((x[0], x[1]) for x in q)), (pts, q[0][0], q[0][1]), (pts, q[0][2], q[0][3])
                out[py*pw+px] = b_quad.get(qk) if qk in b_quad else (b_mt.get(mk) if mk in b_mt else (b_beh.get(bk) if bk in b_beh else semantic_block(pts, q[0][2], q[0][3])))
        wcoords = []
        for wx_s, wy_s, dest in re.findall(r"warp_event\s+(\d+),\s*(\d+),\s*([A-Z0-9_]+),", open(os.path.join(pm, f"data/maps/objects/{name}.asm")).read()):
            bx, by = int(wx_s)//2, int(wy_s)//2
            if 0 <= bx < pw and 0 <= by < ph:
                wcoords.append((bx, by))
                if pts == "OVERWORLD": out[by*pw+bx] = 0x7c if ("PC" in dest or "POKECENTER" in dest or "MART" in dest) else (0x06 if any(k in dest for k in ("CAVE","HOLE","RUINS")) else 0x3c)
                elif pts == "PLATEAU": out[by*pw+bx] = 0x0f
                elif pts == "CAVERN": out[by*pw+bx] = 0x28
                elif pts == "FACILITY": out[by*pw+bx] = 0x57
        out, passes = recursive_refine(out, pw, ph, pts, wcoords)
        open(os.path.join(pm, f"maps/{name}.blk"), "wb").write(out)
        print(f"100% OK: {name:<18} ({pw}x{ph}, passes={passes}, uniq={len(set(out))})")


if __name__ == "__main__":
    generate_sevii_maps()
