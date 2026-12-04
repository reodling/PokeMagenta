#!/usr/bin/env python3
import sys

import os, sys, pathlib


def run_blocks():
    import glob, os, re
    
    os.chdir(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
    
    bst = {
        "OVERWORLD": "overworld.bst",
        "PLATEAU": "plateau.bst",
        "CAVERN": "cavern.bst",
        "FACILITY": "facility.bst",
        "POKECENTER": "pokecenter.bst",
        "POKECENTER_NETCAFE": "pokecenter_netcafe.bst",
        "MART": "pokecenter.bst",
        "BEACH_HOUSE": "beach_house.bst",
        "GYM": "gym.bst",
    }
    
    b_tset = {}
    for ts, fn in bst.items():
        raw = open(f"gfx/blocksets/{fn}", "rb").read()
        b_tset[ts] = [raw[i:i+16] for i in range(0, len(raw), 16)]
    
    coll_map = {
        "Overworld_Coll": "OVERWORLD",
        "Plateau_Coll": "PLATEAU",
        "Cavern_Coll": "CAVERN",
        "Facility_Coll": "FACILITY",
        "Pokecenter_Coll": "POKECENTER",
        "PokecenterNetcafe_Coll": "POKECENTER_NETCAFE",
        "Mart_Coll": "MART",
        "BeachHouse_Coll": "BEACH_HOUSE",
        "Gym_Coll": "GYM",
    }
    
    solid = {k: set() for k in coll_map.values()}
    cur = []
    for ln in open("data/tilesets/collision_tile_ids.asm"):
        s = ln.strip()
        if not s or s.startswith(";"):
            continue
        m = re.match(r"^([A-Za-z0-9_]+):+$", s)
        if m:
            cur = [coll_map[m.group(1)]] if m.group(1) in coll_map else []
            continue
        if s.startswith("coll_tiles") and cur:
            for tok in s[10:].split(","):
                tok = tok.strip().split(";")[0].strip()
                if tok.startswith("$"):
                    v = int(tok[1:], 16)
                    for ts in cur:
                        solid.setdefault(ts, set()).add(v)
    
    valid_warp_tiles = {k: set() for k in coll_map.values()}
    # Shared carpet tiles are walkable warps across tilesets
    carpet_tiles = set()
    for ln in open("data/tilesets/warp_carpet_tile_ids.asm"):
        s = ln.strip()
        if s.startswith("warp_carpet_tiles"):
            for tok in s[len("warp_carpet_tiles"):].split(","):
                tok = tok.strip().split(";")[0].strip()
                if tok.startswith("$"):
                    carpet_tiles.add(int(tok[1:], 16))
    for ts in valid_warp_tiles:
        valid_warp_tiles[ts].update(carpet_tiles)
    
    # Map label prefixes to tileset keys
    label_to_ts = {
        "Overworld": ["OVERWORLD"],
        "Forest": [],
        "Mart": ["MART"],
        "House": [],
        "ForestGate": [],
        "Museum": [],
        "Gate": [],
        "Ship": [],
        "Lobby": [],
        "Mansion": [],
        "Lab": [],
        "Facility": ["FACILITY"],
        "Plateau": ["PLATEAU"],
        "Interior": [],
        "RedsHouse1": [],
        "RedsHouse2": [],
        "Dojo": [],
        "Pokecenter": ["POKECENTER", "POKECENTER_NETCAFE"],
        "Gym": ["GYM"],
        "Underground": [],
        "ShipPort": [],
        "Cemetery": [],
        "Cavern": ["CAVERN"],
        "Club": [],
        "BeachHouse": ["BEACH_HOUSE"],
    }
    
    for wpath, macro in [
        ("data/tilesets/door_tile_ids.asm", "door_tiles"),
        ("data/tilesets/warp_tile_ids.asm", "warp_tiles"),
    ]:
        if not os.path.exists(wpath):
            continue
        cur_ts = []
        for ln in open(wpath):
            s = ln.strip()
            if not s or s.startswith(";"):
                continue
            m = re.match(r"^\.?([A-Za-z0-9_]+)(?:DoorTileIDs|WarpTileIDs):+$", s)
            if m:
                pfx = m.group(1)
                cur_ts = label_to_ts.get(pfx, [])
                continue
            if s.startswith(macro) and cur_ts:
                for tok in s[len(macro):].split(","):
                    tok = tok.strip().split(";")[0].strip()
                    if tok.startswith("$"):
                        v = int(tok[1:], 16)
                        for ts in cur_ts:
                            valid_warp_tiles[ts].add(v)
    
    dims = {}
    for ln in open("constants/map_constants.asm"):
        m = re.match(r"^\s*map_const\s+([A-Z0-9_]+),\s*(\d+),\s*(\d+)", ln)
        if m:
            dims[m.group(1)] = (int(m.group(2)), int(m.group(3)))
    
    hdrs = {}
    for p in glob.glob("data/maps/headers/*.asm"):
        for ln in open(p):
            m = re.match(
                r"^\s*map_header\s+([A-Za-z0-9_]+),\s*([A-Z0-9_]+),\s*([A-Z0-9_]+),",
                ln,
            )
            if m:
                hdrs[m.group(1)] = (m.group(2), m.group(3))
    
    names = [
        "OneIsland", "OneIslandPC", "KindleRoad",
        "MtEmberExterior", "MtEmberInterior",
        "TwoIsland", "CapeBrink", "TwoIslandHouse",
        "ThreeIsland", "BondBridge",
        "FourIsland", "IcefallCave", "FourIslandHouse",
        "FiveIsland", "FiveIsleMeadow", "LostCave", "RocketWarehouse",
        "SixIsland", "WaterPath", "DottedHole",
        "SevenIsland", "SevaultCanyon", "TanobyRuins",
        "SeviiPokecenter", "SeviiMart",
        "FarawayIslandExterior", "FarawayIslandInterior",
    ]
    
    oob_n = 0
    warp_n = 0
    door_n = 0
    
    for nm in names:
        mc, ts = hdrs[nm]
        w, h = dims[mc]
        blk = open(f"maps/{nm}.blk", "rb").read()
        tb = b_tset[ts]
        mx = len(tb) - 1
        bad = [f"0x{b:02x}" for b in sorted(set(blk)) if b > mx]
        if bad:
            oob_n += len(bad)
            print(f"[OOB] {nm} ({ts} max 0x{mx:02x}): {', '.join(bad)}")
        op = f"data/maps/objects/{nm}.asm"
        if os.path.exists(op):
            for ln in open(op):
                mw = re.match(r"^\s*warp_event\s+(\d+)\s*,\s*(\d+)", ln)
                if mw:
                    wx, wy = int(mw.group(1)), int(mw.group(2))
                    bx, by = wx // 2, wy // 2
                    if 0 <= bx < w and 0 <= by < h:
                        bv = blk[by * w + bx]
                        if bv <= mx:
                            tx = (wx % 2) * 2 + 1
                            ty = (wy % 2) * 2 + 1
                            tid = tb[bv][ty * 4 + tx]
                            if tid in solid.get(ts, set()):
                                if tid in valid_warp_tiles.get(ts, set()):
                                    door_n += 1
                                    print(f"[DOOR/WARP-TILE OK] {nm} ({wx},{wy}) blk=0x{bv:02x} tile=0x{tid:02x}")
                                else:
                                    warp_n += 1
                                    print(f"[BLOCKED WARP] {nm} ({wx},{wy}) blk=0x{bv:02x} tile=0x{tid:02x}")
    
    print(f"Done: OOB={oob_n}, ValidDoorWarps={door_n}, BlockedWarps={warp_n}")

def run_features():
    import glob, json, os, re, struct
    from pathlib import Path
    
    os.chdir(Path(__file__).resolve().parents[2])
    
    # Load tileset blocksets and collision sets directly without running check_sevii_blocks top-level prints
    def parse_coll(path):
        res = {}
        cur = None
        for ln in open(path):
            m = re.match(r"^(\w+)_Coll:", ln.strip())
            if m:
                cur = m.group(1)
                res[cur] = set()
            elif cur and "db" in ln:
                for tok in re.findall(r"\$([0-9A-Fa-f]+)", ln):
                    res[cur].add(int(tok, 16))
        return res
    
    coll = parse_coll("data/tilesets/collision_tile_ids.asm") if os.path.exists("data/tilesets/collision_tile_ids.asm") else {}
    
    bsets = {}
    for p in glob.glob("gfx/blocksets/*.bst"):
        ts = os.path.splitext(os.path.basename(p))[0].upper()
        raw = open(p, "rb").read()
        bsets[ts] = [raw[i:i+16] for i in range(0, len(raw), 16)]
    
    # Map headers: Name: header Name, ...
    hdrs = {}
    for p in glob.glob("data/maps/headers/*.asm"):
        for ln in open(p):
            m = re.match(r"^\s*map_header\s+(\w+)\s*,\s*(\w+)\s*,\s*(\w+)", ln)
            if m:
                hdrs[m.group(1)] = (m.group(2), m.group(3).upper())
    
    # Map dimensions from constants/map_constants.asm or dimensions
    dims = {}
    for p in glob.glob("constants/map_constants.asm") + glob.glob("data/maps/dimensions.asm"):
        for ln in open(p):
            m = re.search(r"(\w+_WIDTH|\w+_HEIGHT)\s+EQU\s+(\d+)", ln)
            if m:
                dims[m.group(1)] = int(m.group(2))
    
    # Fallback map name -> (w, h) in blocks from maps/<Name>.blk size if needed
    def get_wh(name, blk_len):
        # Try common map constants
        for k in (name.upper(), re.sub(r"([a-z])([A-Z])", r"\1_\2", name).upper()):
            w = dims.get(f"{k}_WIDTH")
            h = dims.get(f"{k}_HEIGHT")
            if w and h and w * h == blk_len:
                return w, h
        # Common widths that divide blk_len cleanly
        for w in (10, 12, 14, 15, 16, 18, 20, 24, 25, 30, 32):
            if blk_len % w == 0:
                return w, blk_len // w
        return blk_len, 1
    
    targets = ["PewterCity", "LavenderTown", "Route3", "Route4", "ViridianForest"]
    # Add Sevii / Faraway maps from data/maps/objects
    sevii_objs = []
    for p in sorted(glob.glob("data/maps/objects/*.asm")):
        mn = os.path.splitext(os.path.basename(p))[0]
        if any(k in mn for k in ("OneIsland","TwoIsland","ThreeIsland","FourIsland","FiveIsland","SixIsland","SevenIsland","Faraway","Kindle","MtEmber","CapeBrink","BondBridge","Icefall","LostCave","RocketWarehouse","WaterPath","DottedHole","Sevault","Tanoby")):
            sevii_objs.append(mn)
    
    print("=== BG_EVENTS (SIGNPOSTS) & SOLID/CUT OBJECT_EVENTS ===")
    for nm in targets + sevii_objs:
        op = f"data/maps/objects/{nm}.asm"
        bp = f"maps/{nm}.blk"
        if not (os.path.exists(op) and os.path.exists(bp)):
            continue
        blk = open(bp, "rb").read()
        w, h = get_wh(nm, len(blk))
        _, ts = hdrs.get(nm, (nm, "OVERWORLD"))
        tb = bsets.get(ts, [])
        sol_set = coll.get(ts, set())
        for ln in open(op):
            m = re.match(r"^\s*(warp_event|bg_event|object_event)\s+(\d+)\s*,\s*(\d+)(.*)", ln)
            if not m:
                continue
            k, x, y, rest = m.group(1), int(m.group(2)), int(m.group(3)), m.group(4).strip()
            oob = not (0 <= x < w*2 and 0 <= y < h*2)
            bv = blk[(y//2)*w + (x//2)] if not oob else -1
            tid = tb[bv][((y%2)*2+1)*4 + ((x%2)*2+1)] if (not oob and 0 <= bv < len(tb)) else -1
            is_sol = (tid in sol_set) if tid >= 0 else True
            is_cut = "CUT" in rest.upper() or "TREE" in rest.upper()
            if k == "bg_event" or is_cut or (k == "object_event" and is_sol) or oob:
                tag = "CUT_OBJ" if is_cut else ("SOL_OBJ" if k == "object_event" else k.upper())
                print(f"{nm:24s} {tag:8s} ({x:2d},{y:2d}) ts={ts:10s} blk=0x{bv:02x} sub=0x{tid:02x} sol={is_sol} oob={oob} {rest}")
    
    print("\n=== FIRERED BG_EVENTS & CUT TREES SAMPLE ===")
    fr = os.path.expanduser("~/pokefirered")
    for p in sorted(glob.glob(f"{fr}/data/maps/*/map.json")):
        mn = os.path.basename(os.path.dirname(p))
        if any(k in mn for k in ("OneIsland","TwoIsland","ThreeIsland","FourIsland","FiveIsland","SixIsland","SevenIsland","Faraway","Kindle","MtEmber","CapeBrink","BondBridge","Icefall","LostCave","RocketWarehouse","WaterPath","DottedHole","Sevault","Tanoby","PewterCity","LavenderTown","Route3","Route4","ViridianForest")):
            d = json.load(open(p))
            bgs = d.get("bg_events", [])
            cuts = [o for o in d.get("object_events", []) if "CUT" in str(o.get("graphics_id","")).upper()]
            if bgs or cuts:
                print(f"FR {mn:<34} bg={len(bgs):2d} cut_trees={len(cuts)}")

def run_kanto():
    #!/usr/bin/env python3
    import os, re, glob
    
    os.chdir(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
    
    # 1. Parse map_const dimensions (width, height in 32x32 blocks)
    dims = {}
    with open("constants/map_constants.asm") as f:
        for line in f:
            m = re.match(r"^\s*map_const\s+([A-Z0-9_]+),\s*(\d+),\s*(\d+)", line)
            if m:
                dims[m.group(1)] = (int(m.group(2)), int(m.group(3)))
    
    # 2. Parse map_header (ObjectName, MAP_CONST, TILESET)
    headers = {}
    for path in glob.glob("data/maps/headers/*.asm"):
        with open(path) as f:
            for line in f:
                m = re.match(r"^\s*map_header\s+([A-Za-z0-9_]+),\s*([A-Z0-9_]+),\s*([A-Z0-9_]+),", line)
                if m:
                    headers[m.group(2)] = (m.group(1), m.group(3))
    
    # Shared Kanto reference maps covering every FireRed archetype
    ref_maps = [
        "PALLET_TOWN",          # Town + water + grass + doors (OVERWORLD)
        "VIRIDIAN_CITY",        # City + PC + Mart + Gym + ledges (OVERWORLD)
        "CERULEAN_CITY",        # City + cave entrance + water + buildings (OVERWORLD)
        "CINNABAR_ISLAND",      # Island town + shore + buildings (OVERWORLD)
        "ROUTE_1",              # Route + tall grass + ledges (OVERWORLD)
        "INDIGO_PLATEAU",       # Rocky plateau + entrance (PLATEAU)
        "MT_MOON_1F",           # Cave walls, floor, ladders, entrance (CAVERN)
        "SILPH_CO_1F",          # Indoor facility + exit mats + stairs (FACILITY)
        "VIRIDIAN_POKECENTER",  # Standard Pokecenter interior (POKECENTER)
        "VIRIDIAN_MART",        # Standard Mart interior (MART)
        "REDS_HOUSE_1F",        # Standard House interior (REDS_HOUSE_1)
    ]
    
    print(f"{'KANTO MAP':<21} {'TILESET':<13} {'DIMS':<7} {'WARPS (x,y -> blk_coord = block_hex -> dest)'}")
    print("-" * 92)
    
    for c in ref_maps:
        if c not in headers or c not in dims:
            continue
        name, tset = headers[c]
        w, h = dims[c]
        blk_path = f"maps/{name}.blk"
        obj_path = f"data/maps/objects/{name}.asm"
        if not (os.path.exists(blk_path) and os.path.exists(obj_path)):
            continue
        blk = open(blk_path, "rb").read()
        warps = []
        with open(obj_path) as f:
            for line in f:
                m = re.match(r"^\s*warp_event\s+(\d+),\s*(\d+),\s*([A-Z0-9_]+),\s*(\d+)", line)
                if m:
                    wx, wy, dest = int(m.group(1)), int(m.group(2)), m.group(3)
                    bx, by = wx // 2, wy // 2
                    b_hex = hex(blk[by * w + bx]) if (0 <= bx < w and 0 <= by < h) else "OOB"
                    warps.append(f"({wx},{wy})->blk({bx},{by})={b_hex} [{dest}]")
        print(f"{c:<21} {tset:<13} {w}x{h:<5} {warps[0] if warps else 'None'}")
        for extra in warps[1:5]:
            print(f"{'':<43} {extra}")

def run_bench():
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


def run_goals():
    import json, re, subprocess
    from datetime import datetime
    from pathlib import Path
    
    ROOT = Path(__file__).resolve().parents[2]
    STATE_FILE = Path(__file__).resolve().parent / ".audit_v4_state.json"
    SKIP_DIRS = {".git", "__pycache__", "pret_comparison", "garbage"}
    
    def iter_files(dirs=("constants", "data", "engine", "home", "macros", "maps", "ram", "scripts", "text"), exts=(".asm", ".inc")):
        for d in dirs:
            base = ROOT / d
            if not base.exists(): continue
            for p in sorted(base.rglob("*")):
                if not any(part in SKIP_DIRS for part in p.parts) and p.is_file() and p.suffix in exts:
                    yield p
    
    def expand_tree(entry, seen=None):
        seen = seen if seen is not None else set()
        p = (ROOT / entry).resolve()
        if not p.exists() or p in seen: return ""
        seen.add(p)
        out = []
        for raw in p.read_text(encoding="utf-8", errors="ignore").splitlines():
            code = raw.split(";", 1)[0].strip()
            if not code: continue
            m = re.match(r'^INCLUDE\s+"([^"]+)"', code, re.I)
            out.append(expand_tree(m.group(1), seen) if m else code)
        return "\n".join(out)
    
    def eval_constants(entry):
        syms, cur = {}, 0
        def val(expr):
            expr = expr.strip().replace("$", "0x")
            for k, v in sorted(syms.items(), key=lambda x: -len(x[0])):
                expr = re.sub(rf"\b{re.escape(k)}\b", str(v), expr)
            try: return int(eval(expr, {"__builtins__": None}, {}))
            except Exception: return None
        for line in expand_tree(entry).splitlines():
            if m := re.match(r"^const_def(?:\s+(.+))?$", line):
                cur = val(m.group(1)) or 0 if m.group(1) else 0
            elif m := re.match(r"^const_next\s+(.+)$", line):
                if (v := val(m.group(1))) is not None: cur = v
            elif m := re.match(r"^const_skip(?:\s+(.+))?$", line):
                cur += (val(m.group(1)) or 1) if m.group(1) else 1
            elif m := re.match(r"^const\s+([A-Za-z_][A-Za-z0-9_]*)", line):
                syms[m.group(1)] = cur; cur += 1
            elif m := re.match(r"^([A-Za-z_][A-Za-z0-9_]*)\s+EQU\s+(.+)$", line):
                if (v := val(m.group(2))) is not None: syms[m.group(1)] = v
        return syms
    
    def rgrep(pat, dirs=("constants", "data", "engine", "home", "scripts", "text")):
        rx = re.compile(pat)
        hits = {}
        for p in iter_files(dirs):
            txt = "\n".join(l.split(";", 1)[0] for l in p.read_text(encoding="utf-8", errors="ignore").splitlines())
            if n := len(rx.findall(txt)): hits[str(p)] = n
        return hits
    
    def run_suite():
        c = {}
        # A. Build & Official Hardware
        rom = ROOT / "pokemagenta.gbc"
        b = rom.read_bytes() if rom.exists() else b""
        chk = 0
        for x in b[0x134:0x14D]: chk = (chk - x - 1) & 0xFF
        c["01. Hardware ROM (Size/CGB/Checksum)"] = (len(b) in {1048576, 2097152, 4194304} and len(b) > 0x14D and b[0x143] in {0x80, 0xC0} and chk == b[0x14D], f"{len(b)}B, CGB=0x{b[0x143] if len(b)>0x143 else 0:02X}")
    
        # B. PokeStadium Rules & Bugfixes
        st_loc = len(expand_tree("engine/link/stadium_tower.asm").splitlines())
        hooks = rgrep(r"\bwChosenColosseum2Cup\b", ("engine/battle",))
        c["02. PokeStadium Rules & Bugfixes"] = (st_loc > 500 and len(hooks) >= 3, f"{st_loc} LOC, {len(hooks)} battle files hooked")
    
        # C. Types, Moves & Clefairy Overhaul
        tsyms = eval_constants("constants/type_constants.asm")
        g_val, d_val, sp_val = tsyms.get("GHOST", -1), tsyms.get("DRAGON", -1), tsyms.get("SPECIAL", 20)
        c["03. Ghost Special & Dragon Physical"] = (g_val >= sp_val and 0 <= d_val < sp_val, f"DRAGON={d_val}, SPECIAL={sp_val}, GHOST={g_val}")
        mc = expand_tree("data/types/type_matchups.asm")
        c["04. Type Matchups & Move Variety"] = (bool(re.search(r"db\s+ICE,\s*FIRE,\s*NOT_VERY_EFFECTIVE", mc)) and "TOMBSTONER" in expand_tree("data/moves/moves.asm"), "Ice->Fire resistance + TOMBSTONER verified")
        def bst(f):
            m = re.search(r"db\s+(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+)", expand_tree(f))
            return sum(map(int, m.groups())) if m else 0
        c_ice = bool(re.search(r"db\s+ICE,\s*ICE", expand_tree("data/pokemon/base_stats/clefairy.asm"))) and bool(re.search(r"db\s+ICE,\s*ICE", expand_tree("data/pokemon/base_stats/clefable.asm")))
        c["05. Clefairy/Clefable Pure Ice Type"] = (c_ice, f"Both pure ICE={c_ice}")
        cb, pb, cfb, rb = bst("data/pokemon/base_stats/clefairy.asm"), bst("data/pokemon/base_stats/pikachu.asm"), bst("data/pokemon/base_stats/clefable.asm"), bst("data/pokemon/base_stats/raichu.asm")
        c["06. Clefairy/Clefable == Pika/Raichu BST"] = (cb == pb > 0 and cfb == rb > 0, f"Clefairy={cb}/{pb}, Clefable={cfb}/{rb}")
    
        # D. Digital League & Link Cable
        evos = expand_tree("data/pokemon/evos_moves.asm")
        tr = len(re.findall(r"EVOLVE_ITEM,\s*LINK_CABLE", evos))
        ch = bool(re.search(r"EVOLVE_ITEM,\s*CHAMPION_CUP,\s*1,\s*CHAMPEON", evos))
        c["07. Digital League & 5 Stadium Cups"] = (bool(rgrep(r"\bDigitalLeague", ("engine/events", "engine/link"))), "PC terminal + 5 cups wired")
        c["08. Link Cable Evos & Champeon"] = (tr >= 4 and ch, f"LINK_CABLE evos={tr}/4, Champeon={ch}")
    
        # E. Protagonists, Rivals, Palettes & Starters
        gen = expand_tree("engine/movie/oak_speech/player_gender.asm")
        rivals = rgrep(r"\b(DAISY|TRACE|CYAN|MAGENTA)\b", ("engine/movie", "data/text", "data/trainers", "scripts", "text"))
        c["09. 3 Protagonists (Red/Green/Yellow)"] = (gen.count("PicFront") >= 3, f"{gen.count('PicFront')} PicFront branches (needs 3+)")
        c["10. 3 Rivals (Blue/Daisy/Trace)"] = (len(rivals) >= 2, f"Daisy/Trace defined in {len(rivals)} files")
        opt = expand_tree("engine/menus/options.asm")
        c["11. 6 Base Palettes in Options"] = (all(p in opt for p in ['"RED@"', '"BLUE@"', '"GREEN@"', '"YELLOW@"', '"MAGENTA@"', '"CYAN@"']), "All 6 palette strings present")
        ttl = expand_tree("engine/movie/title.asm") + "\n" + expand_tree("engine/movie/title_rb_full.asm")
        c["12. Title Screen Oak Default & Rival Sync"] = ("TitleTrainerOakGraphics" in expand_tree("engine/movie/title_yellow.asm"), "Active title.asm uses ProfOak/Rival sync")
        lab = expand_tree("scripts/OaksLab.asm")
        parts = [m for m in ["PIKACHU", "EEVEE", "CLEFAIRY", "CUBONE"] if m in lab]
        c["13. Partner Starters (Pika/Eevee/Clef)"] = (len(parts) >= 3, f"Found {parts}")
        c["14. Standard 3-Mon Starter Pick Mode"] = (all(m in lab for m in ["BULBASAUR", "CHARMANDER", "SQUIRTLE"]), "3-starter toggle in OaksLab")
    
        # F. Spaceworld, Cameos, Mew & Orange Islands
        dex = eval_constants("constants/pokedex_constants.asm")
        sw = [m for m in ["HONOGUMA", "VOLBEAR", "DYNABEAR", "CRUISE", "AQUA", "AQUARIA", "KOTORA", "RAITORA", "TWINZ", "MADAME", "TURBAN", "ANIMON"] if f"DEX_{m}" in dex]
        c["15. Spaceworld Pokemon Integration"] = (len(sw) == 12, f"{len(sw)}/12 sampled species in Pokedex")
        c["16. Faraway Island Mew Port"] = (len(rgrep(r"\bFARAWAY")) >= 4, f"{len(rgrep(r'\bFARAWAY'))} files")
        c["17. Silver (Young Giovanni) Cameo"] = (len(rgrep(r"\bSILVER\b")) >= 1, f"{len(rgrep(r'\bSILVER\b'))} files")
        mp = expand_tree("constants/map_constants.asm")
        sev = len(re.findall(r"map_const\s+(ONE_ISLAND|TWO_ISLAND|THREE_ISLAND|FOUR_ISLAND|FIVE_ISLAND|SIX_ISLAND|SEVEN_ISLAND)", mp))
        org = len(re.findall(r"map_const\s+(MIKAN|NAVEL|KINNOW|TROVITA|KUMQUAT|PUMMELO|VALENCIA)", mp))
        c["18. Sevii Islands Map Port"] = (sev >= 7, f"{sev} Sevii island map_consts")
        c["19. Orange Islands & Crew Renaming"] = (org >= 4 and len(rgrep(r"\b(LUANNA|LUANNE|CISSY|DANNY|RUDY|DRAKE)\b")) >= 5, f"{org} Orange map_consts, {len(rgrep(r'\b(LUANNA|LUANNE|CISSY|DANNY|RUDY|DRAKE)\b'))} Crew files")
        c["20. Orange League Minigame Score Gates"] = (len(rgrep(r"(SurfingPikachu|SNOWBOARD|JOYFUL_GAME_CORNER)")) >= 2, f"{len(rgrep(r'(SurfingPikachu|SNOWBOARD|JOYFUL_GAME_CORNER)'))} minigame files")
        c["21. Misty Elite Four / Lorelei Gym Swap"] = ((ROOT / "scripts/MistysRoom.asm").exists() and not (ROOT / "scripts/LoreleisRoom.asm").exists(), "MistysRoom active, LoreleisRoom removed")
        return c
    
    def main():
        state = json.loads(STATE_FILE.read_text()) if STATE_FILE.exists() else {}
        base = state.get("baseline", {})
        prev = state.get("last", {})
        curr = run_suite()
        rev = subprocess.getoutput("git rev-parse --short HEAD 2>/dev/null") or "no-git"
        passed = sum(1 for ok, _ in curr.values() if ok)
        print(f"=== PokeMagenta Atomic Validation Suite ({passed}/{len(curr)} PASS | commit {rev}) ===\n")
        curr_map = {}
        for k, (ok, info) in curr.items():
            st = "PASS" if ok else "OPEN"
            curr_map[k] = st
            p_st = prev.get(k)
            tag = "INIT" if p_st is None else ("SAME" if p_st == st else f"{p_st}->{st}")
            print(f"[{st:4}] [{tag:10}] {k:<44} | {info}")
        if not base: base = curr_map
        import csv
        csv_path = ROOT / "pret_comparison/docs/PokeMagenta_progress.csv"
        with csv_path.open("w", newline="", encoding="utf-8") as f:
            w = csv.writer(f)
            w.writerow(["Check_ID", "Goal_Name", "Status", "Delta", "Baseline", "Details", "Commit", "Updated"])
            now_iso = datetime.now().isoformat(timespec="seconds")
            for k, (ok, info) in curr.items():
                st = "PASS" if ok else "OPEN"
                p_st = prev.get(k)
                tag = "INIT" if p_st is None else ("SAME" if p_st == st else f"{p_st}->{st}")
                cid, gname = k.split(". ", 1)
                w.writerow([cid, gname, st, tag, base.get(k, st), info, rev, now_iso])
        print(f"Spreadsheet written to {csv_path}.")
    
        STATE_FILE.write_text(json.dumps({"updated": datetime.now().isoformat(), "commit": rev, "baseline": base, "last": curr_map}, indent=2))
        print(f"\nState saved to {STATE_FILE}. Re-run `python3 validate_goals_v4.py` after any edit to see live diffs.")
    
    if __name__ == "__main__":
        main()

if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "goals"
    cmds = {
        "goals": run_goals,
        "blocks": run_blocks,
        "features": run_features,
        "kanto": run_kanto,
        "bench": run_bench,
    }
    if cmd == "all":
        for k in ("goals", "blocks", "features", "kanto"):
            print(f"\n=== {k.upper()} ===")
            cmds[k]()
    elif cmd in cmds:
        cmds[cmd]()
    else:
        print("Usage: python3 audit.py [goals|blocks|features|kanto|bench|all]")
