#!/usr/bin/env python3
import os, re

os.chdir(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))

# 1. Parse map dimensions from constants/map_constants.asm
dims = {}
with open("constants/map_constants.asm") as f:
    for line in f:
        m = re.match(r"\s*map_const\s+([A-Z0-9_]+),\s*(\d+),\s*(\d+)", line)
        if m:
            dims[m.group(1)] = (int(m.group(2)), int(m.group(3)))

# 2. Parse tilesets from data/maps/headers/*.asm
headers = {}
for fn in os.listdir("data/maps/headers"):
    if not fn.endswith(".asm"):
        continue
    with open(os.path.join("data/maps/headers", fn)) as f:
        for line in f:
            m = re.match(r"\s*map_header\s+([A-Za-z0-9_]+),\s*([A-Z0-9_]+),\s*([A-Z0-9_]+),", line)
            if m:
                headers[m.group(2)] = (m.group(1), m.group(3))

sevii_consts = [
    "ONE_ISLAND", "ONE_ISLAND_PC", "KINDLE_ROAD", "MT_EMBER_EXTERIOR", "MT_EMBER_INTERIOR",
    "TWO_ISLAND", "CAPE_BRINK", "TWO_ISLAND_HOUSE", "THREE_ISLAND", "BOND_BRIDGE",
    "FOUR_ISLAND", "ICEFALL_CAVE", "FOUR_ISLAND_HOUSE", "FIVE_ISLAND", "FIVE_ISLE_MEADOW",
    "LOST_CAVE", "ROCKET_WAREHOUSE", "SIX_ISLAND", "WATER_PATH", "DOTTED_HOLE",
    "SEVEN_ISLAND", "SEVAULT_CANYON", "TANOBY_RUINS", "SEVII_POKECENTER", "SEVII_MART",
    "FARAWAY_ISLAND_EXTERIOR", "FARAWAY_ISLAND_INTERIOR"
]

print(f"{'MAP CONSTANT':<26} {'TILESET':<11} {'DIMS':<8} {'BYTES':<7} {'UNIQ':<5} {'STATUS'}")
print("-" * 78)

for c in sevii_consts:
    if c not in headers or c not in dims:
        print(f"{c:<26} MISSING HEADER OR CONST")
        continue
    name, tset = headers[c]
    w, h = dims[c]
    expected = w * h
    blk_path = f"maps/{name}.blk"
    if not os.path.exists(blk_path):
        print(f"{c:<26} {tset:<11} {w}x{h:<5} {'MISSING':<7} {'-':<5} BLK MISSING")
        continue
    data = open(blk_path, "rb").read()
    actual = len(data)
    uniq = len(set(data))
    status = "OK" if actual == expected else f"SIZE MISMATCH (exp {expected})"
    if uniq <= 2:
        status += " [STUB/NEAR-EMPTY]"
    print(f"{c:<26} {tset:<11} {w}x{h:<5} {actual:<7} {uniq:<5} {status}")
