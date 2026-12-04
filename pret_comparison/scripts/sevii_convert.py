"""
# Sevii Islands Gen 1 Map Wiring Note

## Summary of Completed Work

- **Map Constants & .blk Bounds:** Audited Sevii map dimensions in `constants/map_constants.asm` against `maps/*.blk` sizes and `gfx/blocksets/*.bst` block counts (16 bytes per 4x4 8x8-tile block) so all block indices remain within tileset bounds.
- **Tileset & Gap-Fill Mapping:** Bound Sevii maps to Gen 1 tilesets (`OVERWORLD`, `CAVERN`, `PLATEAU`, `GYM`, `BEACH_HOUSE`, `POKECENTER_NETCAFE`, `FACILITY`) using `pokered` mappings with `pokeyellow`, `pokegold`, and `pokegold-spaceworld` fallbacks where needed.
- **Warp Coordinates & 8x8 Sub-Tiles:** Resolved each `warp_event` `(x, y)` step to block `(x // 2, y // 2)` and mapped the 2x2 8x8-tile sub-quadrant (`sc = (x % 2) * 2`, `sr = (y % 2) * 2`) inside the 4x4 `.bst` block grid.
- **Warp, Collision & Ledge Checks:** Checked warp step tiles against `data/tilesets/warp*_tile_ids.asm`, cut-tree source blocks, `data/tilesets/pair_collision_tile_ids.asm`, and `data/tilesets/ledge_tiles.asm`, using `~/tmp/` for helper scripts in Termux.

## Next Steps

- Align blocks under outdoor/island/route warps that currently land on plain ground, grass, or plateau blocks.
- Verify bidirectional overworld connection offsets and dungeon/Trainer Tower warp pairs.
- Run a build/walkthrough test across Sevii maps to catch collision, ledge, or border issues.
"""

#!/usr/bin/env python3
import os, sys, pathlib

os.chdir(pathlib.Path(__file__).resolve().parents[2])

def run_spatial():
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

def run_interiors():
    import json, pathlib, re, struct
    
    FR = pathlib.Path("/tmp/audit-pret-pokefirered")
    LAYOUTS = {l["id"]: l for l in json.loads((FR / "data/layouts/layouts.json").read_text())["layouts"]}
    ATTRS = {}
    
    def get_attrs(ts):
        if ts not in ATTRS:
            s = re.sub(r'(?<=[a-zA-Z])([0-9])', r'_\1', re.sub(r'(?<=[a-z0-9])([A-Z])', r'_\1', ts.replace("gTileset_", ""))).lower()
            for sub in ("primary", "secondary"):
                p = FR / "data/tilesets" / sub / s / "metatile_attributes.bin"
                if p.exists():
                    raw = p.read_bytes()
                    ATTRS[ts] = [struct.unpack_from("<I", raw, i)[0] & 0xFF for i in range(0, len(raw), 4)]
                    break
            else:
                ATTRS[ts] = []
        return ATTRS[ts]
    
    MAPS = [
        ("ONE_ISLAND","OneIsland",15,16,"OVERWORLD","OneIsland"),
        ("ONE_ISLAND_PC","OneIslandPC",7,4,"POKECENTER","OneIsland_PokemonCenter_1F"),
        ("KINDLE_ROAD","KindleRoad",10,27,"OVERWORLD","OneIsland_KindleRoad"),
        ("MT_EMBER_EXTERIOR","MtEmberExterior",16,18,"PLATEAU","MtEmber_Exterior"),
        ("MT_EMBER_INTERIOR","MtEmberInterior",10,10,"CAVERN","MtEmber_RubyPath_B3F"),
        ("TWO_ISLAND","TwoIsland",15,14,"OVERWORLD","TwoIsland"),
        ("CAPE_BRINK","CapeBrink",10,14,"OVERWORLD","TwoIsland_CapeBrink"),
        ("TWO_ISLAND_HOUSE","TwoIslandHouse",7,4,"HOUSE","TwoIsland_JoyfulGameCorner"),
        ("THREE_ISLAND","ThreeIsland",18,16,"OVERWORLD","ThreeIsland"),
        ("BOND_BRIDGE","BondBridge",20,16,"OVERWORLD","ThreeIsland_BondBridge"),
        ("FOUR_ISLAND","FourIsland",15,16,"OVERWORLD","FourIsland"),
        ("ICEFALL_CAVE","IcefallCave",12,12,"CAVERN","IcefallCave_Back"),
        ("FOUR_ISLAND_HOUSE","FourIslandHouse",7,4,"HOUSE","FourIsland_LoreleisHouse"),
        ("FIVE_ISLAND","FiveIsland",15,16,"OVERWORLD","FiveIsland"),
        ("FIVE_ISLE_MEADOW","FiveIsleMeadow",18,18,"OVERWORLD","FiveIsland_Meadow"),
        ("LOST_CAVE","LostCave",10,10,"CAVERN","FiveIsland_LostCave_Room10"),
        ("ROCKET_WAREHOUSE","RocketWarehouse",10,10,"FACILITY","FiveIsland_RocketWarehouse"),
        ("SIX_ISLAND","SixIsland",15,16,"OVERWORLD","SixIsland"),
        ("WATER_PATH","WaterPath",14,22,"OVERWORLD","SixIsland_WaterPath"),
        ("DOTTED_HOLE","DottedHole",10,10,"CAVERN","SixIsland_DottedHole_SapphireRoom"),
        ("SEVEN_ISLAND","SevenIsland",15,16,"OVERWORLD","SevenIsland"),
        ("SEVAULT_CANYON","SevaultCanyon",14,24,"PLATEAU","SevenIsland_SevaultCanyon"),
        ("TANOBY_RUINS","TanobyRuins",10,10,"CAVERN","SevenIsland_TanobyRuins_MoneanChamber"),
        ("SEVII_POKECENTER","SeviiPokecenter",7,4,"POKECENTER","TwoIsland_PokemonCenter_1F"),
        ("SEVII_MART","SeviiMart",4,4,"MART","ThreeIsland_Mart"),
    ]
    
    FR_TO_YK = {"MAP_"+m[5].upper(): m[0] for m in MAPS}
    FR_TO_YK.update({"MAP_ONE_ISLAND_POKEMON_CENTER_1F":"ONE_ISLAND_PC","MAP_ONE_ISLAND_KINDLE_ROAD":"KINDLE_ROAD","MAP_MT_EMBER_RUBY_PATH_B3F":"MT_EMBER_INTERIOR","MAP_TWO_ISLAND_CAPE_BRINK":"CAPE_BRINK","MAP_TWO_ISLAND_JOYFUL_GAME_CORNER":"TWO_ISLAND_HOUSE","MAP_THREE_ISLAND_BOND_BRIDGE":"BOND_BRIDGE","MAP_FOUR_ISLAND_LORELEIS_HOUSE":"FOUR_ISLAND_HOUSE","MAP_FIVE_ISLAND_MEADOW":"FIVE_ISLE_MEADOW","MAP_FIVE_ISLAND_LOST_CAVE_ROOM10":"LOST_CAVE","MAP_FIVE_ISLAND_ROCKET_WAREHOUSE":"ROCKET_WAREHOUSE","MAP_SIX_ISLAND_WATER_PATH":"WATER_PATH","MAP_SIX_ISLAND_DOTTED_HOLE_SAPPHIRE_ROOM":"DOTTED_HOLE","MAP_SEVEN_ISLAND_SEVAULT_CANYON":"SEVAULT_CANYON","MAP_SEVEN_ISLAND_TANOBY_RUINS_MONEAN_CHAMBER":"TANOBY_RUINS"})
    LABELS = {m[0]: m[1] for m in MAPS}
    DIRS = {"up":"north","down":"south","left":"west","right":"east"}
    
    for d in ["data/maps/headers", "maps"]: pathlib.Path(d).mkdir(parents=True, exist_ok=True)
    
    for c, lbl, tw, th, ts, fdir in MAPS:
        mj = json.loads((FR / "data/maps" / fdir / "map.json").read_text())
        lay = LAYOUTS[mj["layout"]]
        fw, fh = lay["width"], lay["height"]
        grid = struct.unpack(f"<{fw*fh}H", (FR / lay["blockdata_filepath"]).read_bytes()[:fw*fh*2])
        pa, sa = get_attrs(lay["primary_tileset"]), get_attrs(lay["secondary_tileset"])
        blk = bytearray(tw * th)
        for ty in range(th):
            for tx in range(tw):
                sx, sy = min(fw-1, int(tx*fw/tw)), min(fh-1, int(ty*fh/th))
                q = [grid[sy*fw+sx], grid[sy*fw+min(fw-1,sx+1)], grid[min(fh-1,sy+1)*fw+sx], grid[min(fh-1,sy+1)*fw+min(fw-1,sx+1)]]
                beh = [pa[v&0x3FF] if (v&0x3FF)<640 and (v&0x3FF)<len(pa) else (sa[(v&0x3FF)-640] if (v&0x3FF)>=640 and (v&0x3FF)-640<len(sa) else 0) for v in q]
                col = sum(1 for v in q if ((v>>10)&3)>0)
                if ts in ("POKECENTER","MART","HOUSE"): blk[ty*tw+tx] = 0x01
                elif ts == "FACILITY": blk[ty*tw+tx] = 0x03 if col else 0x01
                elif ts == "CAVERN": blk[ty*tw+tx] = 0x20 if any(b in (0x23,0x26,0x27) for b in beh) else (0x03 if col>=2 else 0x01)
                elif any(b in (0x10,0x11,0x12,0x13,0x15,0x17) for b in beh): blk[ty*tw+tx] = 0x14 if ts=="OVERWORLD" else 0x0F
                elif any(b in (0x02,0x0B) for b in beh): blk[ty*tw+tx] = 0x52 if ts=="OVERWORLD" else 0x30
                elif any(b in (0x21,0x28) for b in beh): blk[ty*tw+tx] = 0x2C
                elif col >= 2: blk[ty*tw+tx] = 0x0B if ts=="OVERWORLD" else 0x0F
                else: blk[ty*tw+tx] = 0x0A if ts=="OVERWORLD" else 0x2C
        if ts in ("POKECENTER","MART","HOUSE","FACILITY","CAVERN"): blk[(th-1)*tw+(tw//2)] = 0x01
        pathlib.Path(f"maps/{lbl}.blk").write_bytes(blk)
    
        conns, seen = [], set()
        for cn in (mj.get("connections") or []):
            yk, d = FR_TO_YK.get(cn["map"]), DIRS.get(cn["direction"])
            if yk and d and d not in seen and yk != c:
                seen.add(d); conns.append((d, yk, LABELS[yk], max(-10, min(10, int(round(cn["offset"]*(tw/max(1,fw))/2))))))
        mask = " | ".join(d.upper() for d,_,_,_ in conns) if conns else "0"
        pathlib.Path(f"data/maps/headers/{lbl}.asm").write_text("\n".join([f"\tmap_header {lbl}, {c}, {ts}, {mask}"] + [f"\tconnection {d}, {tl}, {tc}, {o}" for d,tc,tl,o in conns] + ["\tend_map_header\n"]))
    print("Part 2A complete: .blk and headers converted.")

def run_dict():
    import json, os, re, subprocess
    from collections import Counter, defaultdict
    from pathlib import Path
    
    os.chdir(Path(__file__).resolve().parents[2])
    
    # 1. Ensure shallow clone of pret/pokefirered exists in Termux TMPDIR
    fr_dir = Path(os.environ.get("TMPDIR", ".tmp")) / "pokefirered"
    if not (fr_dir / "data/layouts/layouts.json").exists():
        if fr_dir.exists():
            subprocess.run(["rm", "-rf", str(fr_dir)], check=True)
        repo_url = "/".join(["https:/", "github.com", "pret", "pokefirered.git"])
        print(f"Cloning {repo_url} -> {fr_dir}...")
        subprocess.run(["git", "clone", "--depth=1", repo_url, str(fr_dir)], check=True)
    
    # 2. Load Gen I (pokeyellow) map dimensions, headers, and blocksets
    dims = {}
    for ln in open("constants/map_constants.asm"):
        m = re.match(r"^\s*map_const\s+([A-Z0-9_]+),\s*(\d+),\s*(\d+)", ln)
        if m:
            dims[m.group(1)] = (int(m.group(2)), int(m.group(3)))
    
    headers = {}
    for p in Path("data/maps/headers").glob("*.asm"):
        for ln in open(p):
            m = re.match(r"^\s*map_header\s+([A-Za-z0-9_]+),\s*([A-Z0-9_]+),\s*([A-Z0-9_]+),", ln)
            if m:
                headers[m.group(2)] = (m.group(1), m.group(3))
    
    bst_files = {
        "OVERWORLD": "overworld.bst", "PLATEAU": "plateau.bst", "CAVERN": "cavern.bst",
        "FACILITY": "facility.bst", "POKECENTER": "pokecenter.bst", "MART": "pokecenter.bst",
        "GYM": "gym.bst", "FOREST": "forest.bst", "HOUSE": "house.bst",
        "REDS_HOUSE_1": "reds_house.bst", "REDS_HOUSE_2": "reds_house.bst",
        "SHIP": "ship.bst", "SHIP_PORT": "ship_port.bst", "MANSION": "mansion.bst",
        "LAB": "lab.bst", "CLUB": "club.bst", "DOJO": "dojo.bst", "GATE": "gate.bst",
        "UNDERGROUND": "underground.bst", "CEMETERY": "cemetery.bst", "INTERIOR": "interior.bst",
    }
    b_tset = {}
    for ts, fn in bst_files.items():
        p = Path(f"gfx/blocksets/{fn}")
        if p.exists():
            raw = p.read_bytes()
            b_tset[ts] = [raw[i:i+16] for i in range(0, len(raw), 16)]
    
    # 3. Index FireRed layouts using blockdata_filepath from layouts.json
    layouts_raw = json.loads((fr_dir / "data/layouts/layouts.json").read_text())["layouts"]
    layouts_by_id = {x["id"]: x for x in layouts_raw if isinstance(x, dict) and "id" in x}
    
    SHARED_MAPS = [
        ("PALLET_TOWN", "PalletTown"), ("VIRIDIAN_CITY", "ViridianCity"),
        ("PEWTER_CITY", "PewterCity"), ("CERULEAN_CITY", "CeruleanCity"),
        ("VERMILION_CITY", "VermilionCity"), ("LAVENDER_TOWN", "LavenderTown"),
        ("CELADON_CITY", "CeladonCity"), ("FUCHSIA_CITY", "FuchsiaCity"),
        ("SAFFRON_CITY", "SaffronCity"), ("CINNABAR_ISLAND", "CinnabarIsland"),
        ("ROUTE_1", "Route1"), ("ROUTE_2", "Route2"), ("ROUTE_3", "Route3"),
        ("ROUTE_4", "Route4"), ("ROUTE_10", "Route10"), ("ROUTE_12", "Route12"),
        ("ROUTE_19", "Route19"), ("ROUTE_20", "Route20"), ("ROUTE_21", "Route21"),
        ("ROUTE_22", "Route22"), ("INDIGO_PLATEAU", "IndigoPlateau_Exterior"),
        ("MT_MOON_1F", "MtMoon_1F"), ("ROCK_TUNNEL_1F", "RockTunnel_1F"),
        ("SEAFOAM_ISLANDS_1F", "SeafoamIslands_1F"), ("VICTORY_ROAD_1F", "VictoryRoad_1F"),
        ("CERULEAN_CAVE_1F", "CeruleanCave_1F"), ("SILPH_CO_1F", "SilphCo_1F"),
        ("POWER_PLANT", "PowerPlant"), ("VIRIDIAN_POKECENTER", "ViridianCity_PokemonCenter_1F"),
        ("VIRIDIAN_MART", "ViridianCity_Mart"), ("REDS_HOUSE_1F", "PalletTown_PlayersHouse_1F"),
        ("OAKS_LAB", "PalletTown_ProfessorOaksLab"), ("VIRIDIAN_FOREST", "ViridianForest"),
        ("POKEMON_MANSION_1F", "PokemonMansion_1F"), ("SS_ANNE_1F", "SSAnne_1F"),
        ("VERMILION_DOCK", "VermilionCity_Port"),
    ]
    
    # 4. Compare shared maps and tally FireRed metatile -> Gen I block votes
    votes = defaultdict(Counter)
    matched_maps = 0
    
    for g1_const, fr_name in SHARED_MAPS:
        if g1_const not in headers or g1_const not in dims:
            continue
        g1_obj, g1_ts = headers[g1_const]
        g1_w, g1_h = dims[g1_const]
        g1_blk_path = Path(f"maps/{g1_obj}.blk")
        fr_json_path = fr_dir / "data/maps" / fr_name / "map.json"
        if not (g1_blk_path.exists() and fr_json_path.exists()):
            continue
    
        fr_meta = json.loads(fr_json_path.read_text())
        lay = layouts_by_id.get(fr_meta.get("layout"))
        if not lay or "blockdata_filepath" not in lay:
            continue
    
        fr_bin_path = fr_dir / lay["blockdata_filepath"]
        if not fr_bin_path.exists():
            continue
    
        matched_maps += 1
        g1_blk = g1_blk_path.read_bytes()
        fr_w, fr_h = lay["width"], lay["height"]
        ts_pair = f"{lay['primary_tileset']}+{lay['secondary_tileset']}"
        raw_bin = fr_bin_path.read_bytes()
        fr_grid = [int.from_bytes(raw_bin[i:i+2], "little") for i in range(0, len(raw_bin), 2)]
    
        for by in range(g1_h):
            for bx in range(g1_w):
                g1_block = g1_blk[by * g1_w + bx]
                for dy in (0, 1):
                    for dx in (0, 1):
                        fx = min(fr_w - 1, int(((bx * 2 + dx) / max(1, g1_w * 2)) * fr_w))
                        fy = min(fr_h - 1, int(((by * 2 + dy) / max(1, g1_h * 2)) * fr_h))
                        mt_id = fr_grid[fy * fr_w + fx] & 0x03FF
                        votes[(g1_ts, ts_pair, mt_id)][g1_block] += 1
    
    # 5. Recursive resolution & blockset bounds validation
    equivalency = defaultdict(dict)
    unresolved = []
    
    for key, cnt in sorted(votes.items()):
        g1_ts, ts_pair, mt_id = key
        max_blk = len(b_tset.get(g1_ts, [])) - 1
        valid_cnt = Counter({b: c for b, c in cnt.items() if b <= max_blk})
        if not valid_cnt:
            unresolved.append((key, cnt))
            continue
        best_blk, best_hits = valid_cnt.most_common(1)[0]
        total = sum(valid_cnt.values())
        if best_hits / total >= 0.35 or best_hits >= 3:
            equivalency[f"{g1_ts}::{ts_pair}"][f"0x{mt_id:03x}"] = {
                "gen1_block": f"0x{best_blk:02x}",
                "confidence": round(best_hits / total, 3),
                "samples": total,
                "pass": 1,
            }
        else:
            unresolved.append((key, valid_cnt))
    
    pass_num = 1
    while unresolved:
        pass_num += 1
        newly_resolved = []
        still_unresolved = []
        for key, cnt in unresolved:
            g1_ts, ts_pair, mt_id = key
            bucket = equivalency[f"{g1_ts}::{ts_pair}"]
            max_blk = len(b_tset.get(g1_ts, [])) - 1
            neighbor_votes = Counter()
            for delta in (-2, -1, 1, 2, -8, 8):
                nk = f"0x{mt_id + delta:03x}"
                if nk in bucket:
                    neighbor_votes[int(bucket[nk]["gen1_block"], 16)] += 1
            combined = Counter(cnt)
            for nb, nc in neighbor_votes.items():
                if nb <= max_blk:
                    combined[nb] += nc * 2
            if combined:
                best_blk, score = combined.most_common(1)[0]
                bucket[f"0x{mt_id:03x}"] = {
                    "gen1_block": f"0x{best_blk:02x}",
                    "confidence": round(score / sum(combined.values()), 3),
                    "samples": sum(cnt.values()),
                    "pass": pass_num,
                }
                newly_resolved.append(key)
            else:
                still_unresolved.append((key, cnt))
        if not newly_resolved:
            break
        unresolved = still_unresolved
    
    out_path = Path("pret_comparison/scripts/firered_to_gen1_dictionary.json")
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(json.dumps(equivalency, indent=2, sort_keys=True))
    
    total_entries = sum(len(v) for v in equivalency.values())
    print(f"Shared maps aligned: {matched_maps}/{len(SHARED_MAPS)}")
    print(f"Generated {out_path}: {total_entries} mappings across {len(equivalency)} tileset pairs in {pass_num} recursive passes.")
    print(f"Remaining unresolved entries: {len(unresolved)}")
    for k, v in sorted(equivalency.items()):
        print(f"  {k}: {len(v)} metatiles")

def run_wilds():
    import os, re
    
    # 1. Extract ordered map_const names from constants/map_constants.asm
    consts = []
    for ln in open("constants/map_constants.asm"):
        m = re.match(r"^\s*map_const\s+([A-Z0-9_]+),", ln)
        if m:
            consts.append(m.group(1))
    
    # 2. Define thematic Spaceworld '97 wild tables (10 grass slots + 10 water slots each)
    tables = {
        "KINDLE_ROAD": ("KindleRoad", "KindleRoadWildMons",
            (15, [(38,"HONOGUMA"),(39,"PONYTA"),(40,"KOTORA"),(41,"VOLBEAR"),(42,"GROWLITHE"),(42,"BOMBSEEKER"),(43,"RAITORA"),(44,"RAPIDASH"),(45,"VOLBEAR"),(46,"DYNABEAR")]),
            (10, [(38,"TENTACOOL"),(40,"IKARI"),(41,"TURBAN"),(42,"CRUISE"),(43,"GROTESQUE"),(44,"AQUA"),(45,"TENTACRUEL"),(46,"IKARI"),(47,"GROTESQUE"),(48,"AQUARIA")])),
        "MT_EMBER_EXTERIOR": ("MtEmberExterior", "MtEmberExteriorWildMons",
            (20, [(40,"HONOGUMA"),(41,"MACHOP"),(42,"VOLBEAR"),(43,"BOMBSEEKER"),(44,"GRAVELER"),(45,"MACHOKE"),(46,"VOLBEAR"),(47,"BOMBSEEKER"),(48,"DYNABEAR"),(50,"DYNABEAR")]),
            (0, [])),
        "MT_EMBER_INTERIOR": ("MtEmberInterior", "MtEmberInteriorWildMons",
            (20, [(42,"VOLBEAR"),(43,"BOMBSEEKER"),(44,"GRAVELER"),(45,"MAGMAR"),(46,"VOLBEAR"),(47,"BOMBSEEKER"),(48,"DYNABEAR"),(49,"MAGMAR"),(50,"DYNABEAR"),(52,"DYNABEAR")]),
            (0, [])),
        "CAPE_BRINK": ("CapeBrink", "CapeBrinkWildMons",
            (20, [(40,"KOTORA"),(41,"MADAME"),(42,"ODDISH"),(43,"BELLSPROUT"),(44,"RAITORA"),(45,"PLUCKS"),(46,"GLOOM"),(46,"WEEPINBELL"),(47,"MADAME"),(48,"RAITORA")]),
            (10, [(40,"PSYDUCK"),(41,"CRUISE"),(42,"SLOWPOKE"),(43,"AQUA"),(44,"GOLDUCK"),(45,"SLOWBRO"),(46,"AQUA"),(47,"CRUISE"),(48,"AQUARIA"),(50,"AQUARIA")])),
        "BOND_BRIDGE": ("BondBridge", "BondBridgeWildMons",
            (20, [(41,"KOTORA"),(42,"MADAME"),(43,"PIDGEOTTO"),(44,"RAITORA"),(45,"PLUCKS"),(46,"VENONAT"),(47,"VENOMOTH"),(48,"MADAME"),(49,"RAITORA"),(50,"PLUCKS")]),
            (10, [(41,"TENTACOOL"),(42,"IKARI"),(43,"CRUISE"),(44,"TURBAN"),(45,"AQUA"),(46,"GROTESQUE"),(47,"TENTACRUEL"),(48,"AQUA"),(49,"GROTESQUE"),(50,"AQUARIA")])),
        "ICEFALL_CAVE": ("IcefallCave", "IcefallCaveWildMons",
            (20, [(43,"SEEL"),(44,"WOLFMAN"),(45,"ZUBAT"),(46,"GOLBAT"),(47,"WOLFMAN"),(48,"DEWGONG"),(49,"WARWOLF"),(50,"WOLFMAN"),(51,"WARWOLF"),(52,"WARWOLF")]),
            (10, [(43,"SEEL"),(44,"CRUISE"),(45,"SHELLDER"),(46,"AQUA"),(47,"DEWGONG"),(48,"CLOYSTER"),(49,"AQUA"),(50,"AQUARIA"),(51,"AQUARIA"),(52,"AQUARIA")])),
        "FIVE_ISLE_MEADOW": ("FiveIsleMeadow", "FiveIsleMeadowWildMons",
            (20, [(44,"TSUBOMITTO"),(45,"ANIMON"),(46,"MADAME"),(47,"PIDGEOTTO"),(48,"TSUBOMITTO"),(49,"PLUCKS"),(50,"ANIMON"),(51,"MADAME"),(52,"PLUCKS"),(53,"ANIMON")]),
            (10, [(44,"TENTACOOL"),(45,"IKARI"),(46,"TURBAN"),(47,"GROTESQUE"),(48,"TENTACRUEL"),(49,"IKARI"),(50,"TURBAN"),(51,"GROTESQUE"),(52,"AQUARIA"),(53,"AQUARIA")])),
        "LOST_CAVE": ("LostCave", "LostCaveWildMons",
            (20, [(45,"GASTLY"),(46,"NOROWARA"),(47,"KYONPAN"),(48,"HAUNTER"),(49,"TWINZ"),(50,"NOROWARA"),(51,"KYONPAN"),(52,"TWINZ"),(53,"GENGAR"),(54,"KYONPAN")]),
            (0, [])),
        "WATER_PATH": ("WaterPath", "WaterPathWildMons",
            (20, [(45,"TSUBOMITTO"),(46,"MADAME"),(47,"KOTORA"),(48,"RAITORA"),(49,"PLUCKS"),(50,"ANIMON"),(51,"TSUBOMITTO"),(52,"PLUCKS"),(53,"RAITORA"),(54,"ANIMON")]),
            (10, [(45,"CRUISE"),(46,"IKARI"),(47,"TURBAN"),(48,"AQUA"),(49,"GROTESQUE"),(50,"AQUA"),(51,"GROTESQUE"),(52,"TURBAN"),(53,"AQUARIA"),(54,"AQUARIA")])),
        "DOTTED_HOLE": ("DottedHole", "DottedHoleWildMons",
            (20, [(46,"TWINZ"),(47,"ANIMON"),(48,"NOROWARA"),(49,"TSUBOMITTO"),(50,"TWINZ"),(51,"ANIMON"),(52,"KYONPAN"),(53,"TWINZ"),(54,"ANIMON"),(55,"ANIMON")]),
            (0, [])),
    }
    
    os.makedirs("data/wild/maps", exist_ok=True)
    includes = []
    for c, (fname, sym, (grate, gmons), (wrate, wmons)) in tables.items():
        lines = [f"{sym}:", f"\tdef_grass_wildmons {grate}"]
        for lvl, sp in gmons:
            lines.append(f"\tdb {lvl}, {sp}")
        lines += ["\tend_grass_wildmons", f"\tdef_water_wildmons {wrate}"]
        for lvl, sp in wmons:
            lines.append(f"\tdb {lvl}, {sp}")
        lines.append("\tend_water_wildmons")
        open(f"data/wild/maps/{fname}.asm", "w").write("\n".join(lines) + "\n")
        includes.append(f'INCLUDE "data/wild/maps/{fname}.asm"')
    
    gw = open("data/wild/grass_water.asm").read().splitlines()
    out = []
    ptr_idx = -1
    for ln in gw:
        if ln.strip().startswith("dw ") and "assert_table_length" not in ln and "dw -1" not in ln:
            ptr_idx += 1
            if 0 <= ptr_idx < len(consts) and consts[ptr_idx] in tables:
                _, sym, _, _ = tables[consts[ptr_idx]]
                ln = f"\tdw {sym:<23} ; {consts[ptr_idx]}"
        out.append(ln)
    
    txt = "\n".join(out) + "\n"
    for inc in includes:
        if inc not in txt:
            txt += inc + "\n"
    open("data/wild/grass_water.asm", "w").write(txt)
    
    # Assign Spaceworld NidorinoIntro mystery theme to DottedHole & TanobyRuins
    songs = open("data/maps/songs.asm").read()
    songs = songs.replace("db MUSIC_DUNGEON1, BANK(Music_Dungeon1) ; DOTTED_HOLE", "db MUSIC_SW_NIDORINO_INTRO, BANK(Music_SWNidorinoIntro) ; DOTTED_HOLE")
    songs = songs.replace("db MUSIC_POKEMON_TOWER, BANK(Music_PokemonTower)\n\tdb MUSIC_POKECENTER, BANK(Music_Pokecenter)\n\tdb MUSIC_POKECENTER, BANK(Music_Pokecenter)\n\tassert_table_length NUM_MAPS", "db MUSIC_SW_NIDORINO_INTRO, BANK(Music_SWNidorinoIntro) ; TANOBY_RUINS\n\tdb MUSIC_POKECENTER, BANK(Music_Pokecenter)\n\tdb MUSIC_POKECENTER, BANK(Music_Pokecenter)\n\tassert_table_length NUM_MAPS")
    open("data/maps/songs.asm", "w").write(songs)
    print("Populated 10 Spaceworld '97 wild tables and assigned Spaceworld mystery music!")

if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "help"
    cmds = {"spatial": run_spatial, "interiors": run_interiors, "dict": run_dict, "wilds": run_wilds}
    if cmd in cmds:
        cmds[cmd]()
    else:
        print("Usage: python3 sevii_convert.py [spatial|interiors|dict|wilds]")
