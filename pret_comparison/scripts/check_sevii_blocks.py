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
