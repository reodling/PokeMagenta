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
    
    