import os
import pathlib, re

os.chdir(pathlib.Path(__file__).resolve().parents[2])

mc = pathlib.Path("constants/map_constants.asm").read_text()
th = pathlib.Path("data/tilesets/tileset_headers.asm").read_text()
bst_map = dict(re.findall(r"tileset (\w+),\s*(\w+)_Block", th))
SEVII = ("OneIsland","TwoIsland","ThreeIsland","FourIsland","FiveIsland","SixIsland","SevenIsland","TreasureBeach","KindleRoad","MtEmber","CapeBrink","BondBridge","BerryForest","IcefallCave","FiveIsleMeadow","MemorialPillar","LostCave","ResortGorgeous","WaterLabyrinth","RocketWarehouse","WaterPath","RuinValley","DottedHole","PatternBush","SevaultCanyon","TanobyRuins","NavelRock","BirthIsland","FarawayIsland","Sevii")
for hp in sorted(pathlib.Path("data/maps/headers").glob("*.asm")):
 m = hp.stem
 if not m.startswith(SEVII): continue
 _, cid, ts, _ = re.search(r"map_header (\w+),\s*(\w+),\s*(\w+),\s*(\w+)", hp.read_text()).groups()
 w, h = map(int, re.search(rf"map_const {cid},\s*(\d+),\s*(\d+)", mc).groups())
 blk = pathlib.Path(f"maps/{m}.blk").read_bytes()
 bname = bst_map.get(ts, ts).lower()
 bst = pathlib.Path(f"gfx/blocksets/{bname}.bst").read_bytes()
 maxb, nblk = max(blk), len(bst)//16
 flag = "OK" if len(blk)==w*h and maxb<nblk else f"ERR(len={len(blk)}/{w*h},max={maxb}/{nblk})"
 print(f"{m:22} {ts:18} {w:2}x{h:2} {flag}")
