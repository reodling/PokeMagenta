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
