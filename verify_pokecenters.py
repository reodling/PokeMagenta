import glob
import os
import re
from PIL import Image

POKECENTERS = [
    "VIRIDIAN_POKECENTER",
    "PEWTER_POKECENTER",
    "CERULEAN_POKECENTER",
    "VERMILION_POKECENTER",
    "LAVENDER_POKECENTER",
    "CELADON_POKECENTER",
    "FUCHSIA_POKECENTER",
    "SAFFRON_POKECENTER",
    "CINNABAR_POKECENTER",
    "ROCK_TUNNEL_POKECENTER",
    "MT_MOON_POKECENTER",
]

failures = []
passes = 0

def check(cond, msg):
    global passes
    if cond:
        passes += 1
    else:
        failures.append(msg)

# 1. Tileset check (gfx/tilesets/pokecenter.png)
pc_img = Image.open("gfx/tilesets/pokecenter.png").convert("L")
check(pc_img.size == (128, 48), f"pokecenter.png size expected (128, 48), got {pc_img.size}")

custom_tiles = [
    0x02, 0x03, 0x12, 0x13,  # Linked GB emblem
    0x44, 0x45, 0x4e, 0x4f,  # C-CLUB sign
    0x37, 0x41,              # ( and ) borders
    0x2c, 0x2d, 0x2e, 0x2f, 0x5e,  # Stool tiles
    0x3d, 0x3e, 0x3f, 0x40,  # Left-facing consoles
    0x43,                    # Mirrored pillar base
    0x52, 0x56,              # Bill's PC base
]
for tid in custom_tiles:
    tx, ty = (tid % 16) * 8, (tid // 16) * 8
    tile = pc_img.crop((tx, ty, tx + 8, ty + 8))
    extrema = tile.getextrema()
    check(extrema[0] < 255, f"Tile 0x{tid:02x} in pokecenter.png is completely blank white")

# 2. Blockset check (gfx/blocksets/pokecenter.bst)
bst = open("gfx/blocksets/pokecenter.bst", "rb").read()
expected_blocks = {
    0x03: "2828102928281029010b1029111b1029",
    0x06: "370203443712134e4246010b5256111b",
    0x07: "454128284f412828010b010b111b111b",
    0x16: "010b010b111b111b2c2d3d3e5e2f3f40",
    0x1b: "360b010b1a1b111b010b010b111b111b",
    0x22: "0808084318191819010b010b111b111b",
}
for b_idx, hex_str in expected_blocks.items():
    actual = bst[b_idx * 16 : (b_idx + 1) * 16].hex()
    check(actual == hex_str, f"Block 0x{b_idx:02x} mismatch: got {actual}, expected {hex_str}")

# 3. Collision check (data/tilesets/collision_tile_ids.asm)
coll_txt = open("data/tilesets/collision_tile_ids.asm").read()
m_coll = re.search(r"Pokecenter_Coll::\s*coll_tiles\s+([^\n]+)", coll_txt)
check(m_coll is not None, "Could not find Pokecenter_Coll:: in collision_tile_ids.asm")
if m_coll:
    tiles_line = m_coll.group(1)
    for req in ["$2c", "$2d", "$2e", "$2f", "$5e"]:
        check(req in tiles_line, f"Pokecenter_Coll missing passable tile {req}")

# 4. Map .blk layout check (maps/*Pokecenter*.blk)
blk_files = sorted(glob.glob("maps/*Pokecenter*.blk"))
check(len(blk_files) >= 11, f"Expected at least 11 Pokecenter .blk files, found {len(blk_files)}")
for p in blk_files:
    b = open(p, "rb").read()
    check(len(b) == 28, f"{p}: expected 28 bytes, got {len(b)}")
    check(b[:7].hex() == "20100102030607", f"{p}: Row 0 mismatch ({b[:7].hex()})")
    check(b[7:14].hex() == "27040504220f16", f"{p}: Row 1 mismatch ({b[7:14].hex()})")
    check(b[20] == 0x16, f"{p}: Row 2 Col 6 expected 0x16, got 0x{b[20]:02x}")
    check(b[21] == 0x1b, f"{p}: Row 3 Col 0 expected 0x1b, got 0x{b[21]:02x}")
    check(b[27] == 0x16, f"{p}: Row 3 Col 6 expected 0x16, got 0x{b[27]:02x}")
    stray_06 = [i for i, val in enumerate(b) if val == 0x06 and i != 5]
    check(not stray_06, f"{p}: stray Block 0x06 at indices {stray_06}")

# 5. Object & NPC coordinate check (data/maps/objects/*Pokecenter.asm)
obj_files = sorted(glob.glob("data/maps/objects/*Pokecenter.asm"))
for p in obj_files:
    txt = open(p).read()
    check("COLOSSEUM" not in txt, f"{p}: leftover COLOSSEUM warp found")
    check(
        re.search(r"object_event\s+8,\s+1,\s+SPRITE_LINK_RECEPTIONIST", txt) is not None,
        f"{p}: SPRITE_LINK_RECEPTIONIST not at (8, 1)"
    )
    for m_obj in re.finditer(r"object_event\s+(\d+),\s+(\d+),\s+(\w+)", txt):
        ox, oy, spr = int(m_obj.group(1)), int(m_obj.group(2)), m_obj.group(3)
        check(ox < 10, f"{p}: {spr} at x={ox}, y={oy} overlaps net-cafe aisle/booths")

# 6. Hidden events check (data/events/hidden_events.asm)
he_txt = open("data/events/hidden_events.asm").read()
for center in POKECENTERS:
    m_sec = re.search(rf"hidden_events_for\s+{center}\b(.*?)db -1", he_txt, re.S)
    check(m_sec is not None, f"hidden_events.asm missing section for {center}")
    if m_sec:
        sec = m_sec.group(1)
        check("hidden_event 10,  1, OpenPokemonCenterPC, SPRITE_FACING_UP" in sec,
              f"{center}: missing OpenPokemonCenterPC at (10, 1)")
        check("hidden_event 13,  3, OpenPokemonCenterPC" not in sec,
              f"{center}: old OpenPokemonCenterPC at (13, 3) still present")
        for by in (3, 5, 7):
            check(f"hidden_event 13,  {by}, DigitalLeaguePC, ANY_FACING" in sec,
                  f"{center}: missing DigitalLeaguePC at (13, {by})")

# 7. Compiled ROM check
check(os.path.exists("pokemagenta.gbc") and os.path.getsize("pokemagenta.gbc") > 0,
      "pokemagenta.gbc missing or empty")

print(f"=== Pokecenter Verification: {passes} passed, {len(failures)} failed ===")
if failures:
    for f_msg in failures:
        print("FAIL:", f_msg)
    raise SystemExit(1)
else:
    print("ALL CHECKS PASSED across all 11 Pokemon Centers!")
