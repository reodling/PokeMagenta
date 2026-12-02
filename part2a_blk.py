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
