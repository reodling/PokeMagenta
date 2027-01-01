# PokeColours Sevii Islands Population Report

> **Reconciliation note:** This report is retained as an implementation/history record.
> The current source of truth is `constants/map_constants.asm`, `maps.asm`,
> `PokeColours_progress_105_goals.csv`, and the live audit. The current build
> has 246 map IDs and 246 headers in `maps.asm`; 249 `.blk` files exist, with
> 246 corresponding to wired headers and the remaining 3 not active.

## Objective
Populate PokeColours's Sevii Islands maps with FireRed-equivalent NPCs,
dialogue, and progression-balanced trainer battles, and identify elements that
cannot be built this way.

## Current trainer implementation

The current runtime includes 99 non-Tower Sevii trainer battles (97 existing
fixed encounters plus named Gideon and Silver), four generic Orange
Tower challengers, and the existing Drake boss. Rocket Admins Ariana and Archer also use their names in
battle. The two fixed
FireRed Trainer Tower psychics and the rest of its dynamic roster are
intentionally omitted. One Island and Kindle Road teams are level 20–21;
later areas scale through levels 29–50, Stanly's General boss team is level
52, Orange Tower challengers are level 54, and Drake remains level 65. Trainers
use generic class-style names and shared dialogue except for the named Gideon,
Silver, Ariana, Archer, Orange Crew, and Drake encounters. Selected teams use Spaceworld-derived
Pokémon.

## Maps Populated

The following wired Sevii maps have been populated with FireRed-equivalent NPCs and dialogue:

### OneIsland
- **NPCs**: Sailor (ferry), Girl, Cool Trainer M, Super Nerd (Bill), Super Nerd (Old Man)
- **Signs**: "ONE ISLAND Sign", "Expanding the POKéMON World! POKéMON NET CENTER"
- **Dialogue**: Bill intro, Old Man welcome, MT. EMBER towers warning
- **Script**: OneIslandT1 (ferry choice), OneIslandT2 (welcome text), OneIslandT3 (MT. EMBER sign), OneIslandT4 (Bill text), OneIslandT5 (Old Man text)
- **Build**: ✅ Success

### TwoIsland
- **NPCs**: Sailor, Middle-Aged Man, Clerk, Woman (Girl sprite), Beauty, Sailor (alternate), Hiker (Poké Maniac sprite), Item Ball, Boy
- **Signs**: "TWO ISLAND SIGN: Boon Island for Two", "JOYFUL GAME CORNER: Skip and Chomp!", "FAST CURRENT SIGN: Danger! Fast Current!"
- **Dialogue**: Ferry return, Clerk shop intro, Woman cottage, Beauty jumping game, Sailor ferry, Poké Maniac brother, Joyful sign, Fast Current warning
- **Script**: TwoIslandT1-T9 with sign text pointers
- **Build**: ✅ Success

### ThreeIsland
- **NPCs**: Sailor, Biker (Anti-Bikers), Cool Trainer M, Super Nerd (Anti-Biker 1, Anti-Biker 2), Biker (Lone, Group), Little Boy
- **Signs**: "THREE ISLAND SIGN: Kin Island of Family Bonding"
- **Dialogue**: Anti-Biker dispute, Biker arguments, Woman greeting, Little Boy compliment
- **Script**: ThreeIslandT1-T7
- **Build**: ✅ Success

### FourIsland
- **NPCs**: Old Man (Daycare Man), Old Woman, Fat Man, Little Girl, Extra NPC
- **Dialogue**: Daycare Man instructions, Old Woman MT. EMBER eruption, Fat Man Pokémon Mania, Little Girl doll request
- **Sign**: Not implemented (bg_event text IDs conflict resolution)
- **Script**: FourIslandT1-T5
- **Build**: ✅ Success

### FiveIsland
- **NPCs**: Fisher, Bug Catcher (Hiker sprite substitute)
- **Signs**: "FIVE ISLAND: Chrono Island: Where Time Goes"
- **Dialogue**: Fisher busy times, Bug Catcher meadow access denied
- **Script**: FiveIslandT1-T2
- **Build**: ✅ Success

### SixIsland
- **NPCs**: Boy (Little Boy sprite), Hiker
- **Signs**: "SIX ISLAND: Fortune Island of Aged Wisdom"
- **Dialogue**: Boy night sky, Hiker Ruin Valley access
- **Script**: SixIslandT1-T2
- **Build**: ✅ Success

### SevenIsland
- **NPCs**: Scientist (Youngster substitute), Old Woman, Cool Trainer M (Swords Dance tutor)
- **Signs**: "SEVII ISLANDS" (via sign text)
- **Dialogue**: Scientist untouched island, Old Woman seven days, Swords Dance tutorial
- **Script**: SevenIslandT1-T3
- **Build**: ✅ Success

### KindleRoad
- **NPCs**: Maria (Girl sprite), Abigail (Girl sprite), Finn (Fisher), Sharon (Cool Trainer F), Tanya (Cool Trainer F), Shea (Youngster), Hugh (Youngster), Bryce (Youngster), Claire (Cool Trainer F), Kia (Girl sprite)
- **Signs**: Not individually signed (combined into map atmosphere)
- **Battles**: 12 generic class-style trainers at SS Anne-range levels, plus Maria as a non-battle NPC
- **Dialogue**: Generic trainer dialogue; the existing map NPC text remains
- **Script**: KindleRoadT1-T10
- **Build**: ✅ Success

### WaterLabyrinth
- **NPCs**: Gentleman (Egg Man), Middle-Aged Woman (Alize)
- **Dialogue**: Egg Man greeting/check flavor, Alize breeding environment line (FireRed text adapted)
- **Build**: ✅ Success

### OutcastIsland
- **NPCs**: Fisher (Tylor), Swimmer (Mymo), Swimmer (Nicole), Swimmer (Ava), Swimmer (Geb), Rocket
- **Battles**: Fisher, Junior Trainer F, female/male Swimmers, and Rocket with later-game parties
- **Dialogue**: Shared generic trainer dialogue
- **Build**: ✅ Success

### RuinValley
- **Battles**: Hiker, Poké Maniac, two Soldiers, one General boss, and Water Path trainers
- **Dialogue**: Shared generic trainer dialogue; Stanly is the single General
- **Build**: ✅ Success

## Maps with existing minimal/placeholder population (already wired)
These wired Sevii maps already contained placeholder NPCs/text before this pass and still need fuller FireRed-equivalent expansion where feasible:
- MtEmberExterior, MtEmberInterior
- IcefallCave, LostCave
- DottedHole, RocketWarehouse
- SevaultCanyon
- BerryForest, PatternBush
- SummerBeachHouse (special scripted map; left intact)

## Target Sevii layout plan (design intent)

Main map slots (exteriors/routes merged into these where sensible; keep 1-3 layouts as previously implemented and use them as the guide for others):
- 1 Island (Treasure Beach in overworld)
- Kindle Road
- Mt. Ember Exterior & Summit
- Mt. Ember Interior & Ruby Path
- Two Island & Cape Brink
- Three Island town/port & half Bond Bridge
- Berry Forest & other half (Bond Bridge)
- Four Island
- Icefall Cave
- Five Island & Meadow (& Memorial Pillar area)
- Resort Gorgeous & Water Labyrinth
- Six Island & Green Path
- Ruin Valley
- Pattern Bush
- Water Path / Green Path area (merged with Six Island side as needed)
- Seven Island
- Sevault Canyon
- Tanoby Ruins
- Tower (not Trainer Tower)

All other exteriors/routes are split or merged between these main maps in ways that make sense (no separate Bond Bridge / Cape Brink / Water Path / Five Isle Meadow / Tanoby Ruins / Sevii Pokecenter map IDs). Keep layouts from 1-3 that were implemented before this week; use them as a guide for the others.

Use freed-up map slots for as many interiors as practical. If necessary, house interiors can be segments of a larger shared interior map (Celadon-mansion style), or some NPCs can be placed on porches in front of doors to save slots. All functionality relating to interacting with other players (including rooms) can be safely dropped, so Colosseum and Trade Center can go.

**Pokecenter policy (implemented):** `ONE_ISLAND_PC` is kept distinct for One Island (Celio's connection lab + nurse). Other Sevii islands use a single shared `SEVII_POKECENTER` map (one map ID, reused via `LAST_MAP` return warp) to save slots.

## Map-ID / merge design (intentional)

To conserve the 255-map-ID limit (`LAST_MAP EQU $ff` / `NUM_MAPS`), several FireRed Sevii sub-areas are intended to be **merged into existing parent maps** rather than added as separate map IDs. Content from the following was merged into parent maps (no new map IDs consumed):

- **BondBridge** → merged into **ThreeIsland** (Lostelle/Little Girl + Cooltrainer F NPCs + sign; BerryForest warp already present on ThreeIsland).
- **CapeBrink** → merged into **TwoIsland** (Cooltrainer F NPC + sign).
- **WaterPath** → merged into **SixIsland** (Hiker + Cooltrainer F NPCs + sign; PatternBush/DottedHole warps already present on SixIsland).
- **FiveIsleMeadow** → merged into **FiveIsland** (Rocket + Cooltrainer F NPCs + sign; RocketWarehouse warp already present on FiveIsland).
- **TanobyRuins** → merged into **SevaultCanyon** (Scientist + boulder NPCs + sign).
- **SeviiPokecenter** → re-wired as a **shared Sevii pokecenter** (single map ID) used by the other islands (Four/Five/Six/Seven Island, KindleRoad). **OneIslandPC remains distinct** for One Island (Celio's connection lab + nurse), per the plan.

**Not physically block-merged (separate IDs retained):** `MtEmberExterior` and `MtEmberInterior` remain separate map IDs in the current layout (true block/map-layout consolidation would require map editing). Other large Sevii areas (e.g. KindleRoad, SevaultCanyon, WaterLabyrinth, OutcastIsland, RuinValley) likewise remain their own maps.

## Missing/Unbuildable Elements

### Maps without .blk/wiring in PokeColours
These FireRed Sevii maps exist but have no corresponding PokeColours `.blk` file or map constant. Adding them as new IDs is blocked by the 255-map cap; they should be merged/repurposed into existing maps instead:

- **NavelRock** - No .blk or map constant
- **BirthIsland** - No .blk or map constant
- **FarawayIslandExterior/Interior** - Replaced by the combined `FARAWAY_ISLAND` map, which is wired and has a single `.blk`

### Maps with files/blk but excluded from maps.asm/constants
These files may remain as draft or vestigial data. They are not part of the
active map set and should not be documented as wired locations:

- **SeviiHouse1-7** - Have files/blk but excluded from `maps.asm`/`constants`
- **SeviiMart** - Has files/blk but excluded from `maps.asm`/`constants`
- **OneIslandHouse2** - Has files/blk but excluded from `maps.asm`/`constants`
- **Colosseum** - Has files/blk but excluded from `maps.asm`/`constants`
- **TradeCenter** - Has files/blk but excluded from `maps.asm`/`constants`

### Remaining mechanics/systems
- **Trainer battle machinery**: The Sevii encounters use normal trainer-object events, class party tables, and shared generic dialogue. Named Rocket battles include Gideon, Silver, Ariana, and Archer. Orange Tower keeps four generic challengers and the existing Drake boss rather than the full FireRed Tower roster.
- **BILL/CELIO sprites**: FireRed-specific sprites not available in PokeColours sprite set; closest substitutes used
- **DODUO sprite**: FireRed-specific; used `SPRITE_BIRD` as substitute in FourIsland
- **CRUSH_GIRL sprite**: FireRed-specific; handled via Cool Trainer F sprite in KindleRoad

### Map-specific issues
- **FourIsland Lorelei's House**: bg_event sign text ID conflict resolution needed; sign not fully implemented
- **OneIslandPC**: const stale (7×4 blocks vs 10×4 `.blk`); verified coordinates work in 48×120 tile map
- **RocketWarehouse**: warp at 17,18 in 10×10 blocks = 40×40 tiles; special warp handling
- **SummerBeachHouse**: Full Yellow surfing minigame/printer scripts; wired from One Island via warp (5,11) (a house on Treasure Beach, which is part of the One Island overworld)

## Build Verification

- **Command**: `make clean && make -j$(nproc)`
- **Result**: `pokecolours.gbc` and `pokecolours_debug.gbc` build successfully as 2,097,152-byte ROMs.

## Files Modified (this merge pass)

- `data/maps/objects/ThreeIsland.asm`, `scripts/ThreeIsland.asm`, `text/ThreeIsland.asm` (BondBridge content merged in)
- `data/maps/objects/TwoIsland.asm`, `scripts/TwoIsland.asm`, `text/TwoIsland.asm` (CapeBrink content merged in)
- `data/maps/objects/SixIsland.asm`, `scripts/SixIsland.asm`, `text/SixIsland.asm` (WaterPath content merged in)
- `data/maps/objects/FiveIsland.asm`, `scripts/FiveIsland.asm`, `text/FiveIsland.asm` (FiveIsleMeadow content merged in)
- `data/maps/objects/SevaultCanyon.asm`, `scripts/SevaultCanyon.asm`, `text/SevaultCanyon.asm` (TanobyRuins content merged in)
- `text.asm` (removed includes for the 6 standalone sub-area text files; merged labels live in parent text files)
- `constants/map_constants.asm`, `data/maps/songs.asm`, `data/maps/map_header_pointers.asm`, `data/maps/map_header_banks.asm`, `data/wild/grass_water.asm`, `maps.asm` (re-wired `SEVII_POKECENTER` as shared pokecenter map ID)
- `data/maps/objects/{FourIsland,FiveIsland,SixIsland,SevenIsland,KindleRoad}.asm` (warps point to shared `SEVII_POKECENTER`; OneIsland keeps `ONE_ISLAND_PC`)

## Notes
- No new map IDs/constants were added; the 6 sub-areas were merged into parents to preserve map-ID space.
- The fixed Sevii roster has trainer parties and battle events; only the selected four generic challengers are used in Orange Tower.
- FR story flags/systems (RUBY/SAPPHIRE key items, Celio network machine state, etc.) were not ported because equivalent event/flag systems do not exist in this codebase.
- `git stash`/`git checkout` were not used to discard unrelated dirty files; a broken in-progress WIP stash was kept locally (`stash@{0}: broken-wip-sevii`) for reference.

## Sevii dimension comparison: PokeColours vs FireRed (Kanto baseline)

### Baseline derived from shared Kanto
Comparing the 34 shared Kanto town/city/route maps (PokeColours `constants/map_constants.asm` vs FireRed `data/layouts/layouts.json`) gives an almost exact linear compression factor:

| Axis | PM / FR (median) | Meaning |
|---|---|---|
| Width | `5/12` = 0.417 | FR width × 5/12 |
| Height | `9/20` = 0.450 | FR height × 9/20 |
| Area | `3/16` = 0.1875 | FR tiles × 3/16 is the "should-be" size |

32 of 34 Kanto maps hit exactly `0.417 × 0.450`; intentional outliers are `SaffronCity` (0.099), `Route5` (0.094) and `Route22` (0.156). So `expected_PC_tiles = FR_tiles × 0.1875` is the baseline for how big a Sevii area "should" be in PokeColours.

### Method: walkably connected wholes
Maps joined by seamless walkable border connections (`connections` in FireRed `data/maps/*/map.json`, `connection` in PokeColours `data/maps/headers/*.asm`) are treated as **one larger whole** before comparing sizes. Dungeon interiors belonging to the same named cave are also summed as one whole. This avoids penalising FireRed for splitting a continuous stretch of land across several map IDs (and PokeColours for already merging some of it into a single `.blk`).

### Exterior walkable wholes (tiles)

| Whole (FR constituent maps → PM constituent maps) | FR tiles | Expected PM (FR × 0.1875) | PM tiles | PM/FR | vs baseline |
|---|---:|---:|---:|---:|---:|
| 1 Island (incl. Treasure Beach) + Kindle Road + Mt Ember Exterior → `ONE_ISLAND` + `KINDLE_ROAD` + `MT_EMBER_EXTERIOR` (border-connected in PM) | 4,800 + 3,078 = 7,878 | 1,477 | 360 + 720 + 880 = 1,960 | 0.249 | 1.33× |
| Two Island + Cape Brink → `TWO_ISLAND` | 960 + 960 = 1,920 | 360 | 720 | 0.375 | 2.00× |
| Three Island + Bond Bridge + Port → `THREE_ISLAND` | 960 + 1,920 + 960 = 3,840 | 720 | 784 | 0.204 | 1.09× |
| Berry Forest → `BERRY_FOREST` | 2,679 | 502 | 840 | 0.314 | 1.67× |
| Four Island → `FOUR_ISLAND` | 1,920 | 360 | 480 | 0.250 | 1.33× |
| Five Island + Meadow + Memorial Pillar + Water Labyrinth + Resort Gorgeous → `FIVE_ISLAND` + `WATER_LABYRINTH` | 480 + 960 + 1,440 + 1,440 + 1,440 = 5,760 | 1,080 | 1,292 + 1,200 = 2,492 | 0.433 | 2.31× |
| Six Island + Water Path + Green Path + Ruin Valley + Outcast Island → `SIX_ISLAND` + `RUIN_VALLEY` + `OUTCAST_ISLAND` | 720 + 2,400 + 1,440 + 1,920 + 1,920 = 8,400 | 1,575 | 1,200 + 480 + 1,260 = 2,940 | 0.350 | 1.87× |
| Pattern Bush → `PATTERN_BUSH` | 1,920 | 360 | 224 | 0.117 | 0.62× |
| Seven Island + Trainer Tower + Canyon Entrance + Sevault Canyon + Tanoby Ruins → `SEVEN_ISLAND` + `SEVAULT_CANYON` | 480 + 4,800 + 960 + 1,920 + 2,880 = 11,040 | 2,070 | 1,287 + 1,290 = 2,577 | 0.233 | 1.24× |
| **Total exterior wholes** | **45,357** | **8,504** | **13,017** | **0.287** | **1.53×** |

FireRed has 10 border-connected exterior Sevii wholes (45,357 tiles); PokeColours's equivalent wholes occupy 13,017 tiles — 53% *larger* than the Kanto baseline predicts. In particular the Five Island cluster (2.31×), Two Island (2.00×) and Six Island cluster (1.87×) already have generous space to absorb merged sub-area NPCs/signs without any new map IDs. Only `PATTERN_BUSH` (0.62×) is noticeably tighter than baseline.

### Interior / dungeon wholes (tiles)

| Whole | FR tiles | Expected PM (FR × 0.1875) | PM tiles | PM/FR | vs baseline |
|---|---:|---:|---:|---:|---:|
| Mt Ember Interior + Ruby Path (1F–B5F + stairs) + Summit + Summit Paths (1F–3F) → `MT_EMBER_INTERIOR` | 5,334 | 1,000 | 552 | 0.103 | 0.55× |
| Icefall Cave (Entrance + 1F + B1F + Back) → `ICEFALL_CAVE` | 2,610 | 489 | 270 | 0.103 | 0.55× |
| Lost Cave (Entrance + 14 rooms) → `LOST_CAVE` | 1,815 | 340 | 850 | 0.468 | 2.50× |
| Rocket Warehouse → `ROCKET_WAREHOUSE` | 783 | 147 | 100 | 0.128 | 0.68× |
| Dotted Hole (1F–B4F + Sapphire Room) → `DOTTED_HOLE` | 988 | 185 | 480 | 0.486 | 2.59× |
| **Total interior wholes** | **11,530** | **2,162** | **2,252** | **0.195** | **1.04×** |

Interior totals match the Kanto baseline overall, but the budget is uneven: Mt Ember's interior/summit paths and Icefall Cave are condensed to ~55% of expected size, while Lost Cave and Dotted Hole are ~2.5× baseline. Consolidating sub-areas into the generous exterior wholes (as done for BondBridge/CapeBrink/WaterPath/FiveIsleMeadow/TanobyRuins) is therefore the right direction, and any freed interior slots are best spent on houses/pokecenter segments rather than growing already-oversized caves.

## OneIsland dock exterior & building stamp (replicated on Sevii dock maps)

Visual reference: `PokeColours_OneIsland_Comparison.pdf` (FireRed OneIsland dock: wooden pier flanked by water/whirlpools and sandy beach cove) and the PokeColours OneIsland `.blk` rendered with `gfx/blocksets/overworld.bst` + `gfx/tilesets/overworld.png`.

### Tile/block semantics (OVERWORLD; `WaterTile db $14` in `data/tilesets/water_tilesets.asm`)
- `$43` = deep water (tile `$14` ×16), `$2c` = checkered grass (tile `$11` ×16), `$31` = light dotted grass/sand (tile `$39` ×16)
- `$01` = wooden plank path (tile `$23` ×14 + `$39` ×2), `$7b` = plank/deck edge (tiles `$30` + `$39`)
- `$28`, `$29`, `$57`, `$24`, `$25`, `$2a`, `$2b`, `$3e`, `$3f`, `$3b`, `$9a`, `$9b`, `$9f` = shore/foam/diagonal water transitions (used throughout OneIsland's dock and coastline)
- `$0f` = 4-tree cluster; `$1d`, `$1f`, `$14`, `$19`, `$94`, `$80` = tree/foliage variants; `$0b` = flowers; `$44`, `$48` = fence corners
- `$0c`, `$0d`, `$0e` = roof; `$10`, `$3a`, `$00` = wall, doorway, facade (OneIsland PC building)

### Exact dock exterior stamp (11×8 blocks)
Copied verbatim from `maps/OneIsland.blk` rows 22–29, cols 0–10:

```
31 31 01 7b 01 01 77 77 3e 3b
31 31 01 01 01 31 31 3e 2c 29
31 01 31 01 31 7b 01 28 2c 29
3e 3b 01 31 7b 01 31 28 2c 29
2c 29 7b 01 31 01 7b 28 2c 9f
2c 2c 3b 31 31 3e 3f 2c 2c 2c
2c 2c 2c 3f 3f 2c 2c 2c 2c 2c
2c 2c 2c 2c 2c 2c 2c 2c 2c 2c
```

This stamp is applied byte-for-byte at the bottom-center waterfront of every Sevii island map with a dock that was not already bespoke:
- `FourIsland` (24x20) at (6,12)
- `FiveIsland` (34x38) at (11,30)
- `SixIsland` (24x50) at (6,42)
- `SevenIsland` (39x33) at (14,25)

The OneIsland PC building stamp (`0c 0d 0e` roof over `10 3a 00` wall/door/facade) is placed at the primary ferry/PC warp of each stamped island map. All warp/object/sign tile coordinates (divided by 2 for 32x32 block space) are verified to remain on walkable blocks; no coordinates were changed.

### Resulting block diversity (vs placeholder baseline)
| Map | Before (placeholder) | After (stamped + shore/paths/trees) |
|---|---|---|
| FourIsland | 4 unique / 71.9% dominant | **61 unique / 28.7% dominant** (hand-authored tile-by-tile: two buildings, central fenced plaza, sign, pond, varied tree groves, shorelines + exact dock stamp) |
| FiveIsland | 5 unique / 51.3% dominant | **61 unique / 41.0% dominant** (hand-authored tile-by-tile: PC building, paths, pond, scattered groves, shorelines + exact dock stamp) |
| SixIsland | 5 unique / 35.8% dominant | 30 unique / 39.0% dominant |
| SevenIsland | 5 unique / 45.8% dominant | 33 unique / 44.0% dominant |
| WaterLabyrinth | 4 unique / 40.2% dominant | 23 unique / 38.8% dominant |
| OutcastIsland | 5 unique / 44.6% dominant | 22 unique / 44.3% dominant |
| RuinValley | 4 unique / 61.3% dominant | 22 unique / 32.9% dominant |
| PatternBush | 5 unique / 39.7% dominant | 23 unique / 44.6% dominant |

### Additional hand-authored interiors
- `TrainerTower` (8x8, LOBBY tileset): 1 unique / 100% dominant → **18 unique / 35.9% dominant** (walls, counters, tables, chairs, signage, walkable exit warp at tile (2,7)).
- `IcefallCave` (15x18, CAVERN tileset): 14 unique / 73.3% dominant → **21 unique / 13.7% dominant** (varied ice/rock walls, crystalline floor, ice patches, verified walkable exit warp at tile (11,23) and NPC tile (4,5)).
