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
