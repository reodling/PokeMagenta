# PokeMagenta Sevii Islands Population Report

## Objective
Populate PokeMagenta's Sevii Islands maps with FireRed-equivalent NPCs and dialogue, and identify elements that cannot be built this way.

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
- **Dialogue**: 10 NPCs covering swimmers, fisher, crush girls, black belts, campers, picnicker
- **Script**: KindleRoadT1-T10
- **Build**: ✅ Success

### WaterLabyrinth
- **NPCs**: Gentleman (Egg Man), Middle-Aged Woman (Alize)
- **Dialogue**: Egg Man greeting/check flavor, Alize breeding environment line (FireRed text adapted)
- **Build**: ✅ Success

### OutcastIsland
- **NPCs**: Fisher (Tylor), Swimmer (Mymo), Swimmer (Nicole), Swimmer (Ava), Swimmer (Geb), Rocket
- **Dialogue**: Adapted from FireRed Outcast Island trainer/NPC lines (dialogue-only, no trainer battles)
- **Build**: ✅ Success

### RuinValley
- **NPCs**: Scientist, 4x Hiker, Hiker (Hector role)
- **Dialogue**: Adapted from FireRed Ruin Valley NPC lines (dialogue-only)
- **Build**: ✅ Success

## Maps with existing minimal/placeholder population (already wired)
These wired Sevii maps already contained placeholder NPCs/text before this pass and still need fuller FireRed-equivalent expansion where feasible:
- MtEmberExterior, MtEmberInterior
- IcefallCave, LostCave
- DottedHole, RocketWarehouse
- SevaultCanyon
- BerryForest, PatternBush
- SummerBeachHouse (special scripted map; left intact)

## Missing/Unbuildable Elements

### Maps without .blk/wiring in PokeMagenta
These FireRed Sevii maps exist but have no corresponding PokeMagenta `.blk` file or map constant, making them unbuildable without creating new maps:

- **CapeBrink** - No .blk or map constant
- **BondBridge** - No .blk or map constant
- **WaterPath** - No .blk or map constant
- **TanobyRuins** - No .blk or map constant
- **NavelRock** - No .blk or map constant
- **BirthIsland** - No .blk or map constant
- **FarawayIslandExterior/Interior** - No .blk or map constant
- **FiveIsleMeadow** - No .blk or map constant

### Maps with files/blk but excluded from maps.asm/constants
These have FireRed data but are excluded from PokeMagenta's official map list:

- **SeviiHouse1-7** - Have files/blk but excluded from `maps.asm`/`constants`
- **SeviiMart** - Has files/blk but excluded from `maps.asm`/`constants`
- **SeviiPokecenter** - Has files/blk but excluded from `maps.asm`/`constants`
- **OneIslandHouse2** - Has files/blk but excluded from `maps.asm`/`constants`
- **Colosseum** - Has files/blk but excluded from `maps.asm`/`constants`
- **TradeCenter** - Has files/blk but excluded from `maps.asm`/`constants`

### Missing mechanics/systems
- **Trainer battle machinery**: Requires trainer constants/parties/events in `data/trainers` and `EVENT_BEAT_*` flags; dialogue-only conversion was preferred
- **BILL/CELIO sprites**: FireRed-specific sprites not available in PokeMagenta sprite set; closest substitutes used
- **DODUO sprite**: FireRed-specific; used `SPRITE_BIRD` as substitute in FourIsland
- **CRUSH_GIRL sprite**: FireRed-specific; handled via Cool Trainer F sprite in KindleRoad
- **Trainer parties/events**: Not implemented; dialogue-only conversion chosen as sufficient for NPC/dialogue goal

### Map-specific issues
- **FourIsland Lorelei's House**: bg_event sign text ID conflict resolution needed; sign not fully implemented
- **OneIslandPC**: const stale (7×4 blocks vs 10×4 `.blk`); verified coordinates work in 48×120 tile map
- **RocketWarehouse**: warp at 17,18 in 10×10 blocks = 40×40 tiles; special warp handling
- **SummerBeachHouse**: Full Yellow surfing minigame/printer scripts; existing script preserved, no overworld warp from OneIsland

## Build Verification
- All populated maps build successfully with `make -j$(nproc)`
- Output: `pokemagenta.gbc`, `pokemagenta_debug.gbc`
- Incremental `make -j$(nproc)` is fast; `make clean` not required
- Unrelated dirty files preserved (audio cries, bugs_and_glitches, battle files, etc.)

## Next Steps
- Continue populating remaining wired Sevii maps (IcefallCave, LostCave, DottedHole, etc.)
- Write final diff evidence of all changes
- Document any additional missing elements discovered during further population
