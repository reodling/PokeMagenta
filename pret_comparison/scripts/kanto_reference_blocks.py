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
