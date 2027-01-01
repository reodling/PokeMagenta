# PokeColours Action Plan & Expansion Summary (December 2026)

This document provides the comprehensive project findings, test results across the 105 defined project goals, bug fixes applied, and a rigorous, sensible action plan for completing the Sevii Islands expansion—which also carries all Orange Archipelago content—and remaining unfinished functionality in **PokeColours**.

**Design rule:** The Orange Islands are not a separate region or map set. All Orange Islands locations, gyms, minigames, characters, and events are being added to the existing Sevii Islands maps, scripts, and events.

## Sevii Islands Design Goals

This rom adds a demake version of the sevii islands from firered, almost exclusively using vanilla gen i mechanics. to tie into the anime additions made to kanto in yellow, the sevii islands also have prof ivy and the orange crew. celio is ivy's assistant. they want to find the gs ball and send it to 'a colleague in Johto' which is why the network quests are narratively important. rather than later gen mons, spaceworld beta mons are included. orange crew challenges are essentially a side feature unlocked as the sevii story progresses, each also requiring doing well enough in a minigame to challenge. due to constants limitations, many sevii maps have been merged into bigger single maps. anything that exclusively relates to later gen mons has been cut (so no navel rock or egg daycare). finishing network quest and orange crew allows travel to Faraway Island to catch mew. all mutually exclusive, version exclusive and permanently missible mons from Kanto are in suitable sevii routes.

---

## 1. Executive Summary & Verification Audit

PokeColours is a 2MB (`CGB=0x80`, MBC5+RAM+BATTERY) Game Boy Color ROM hack based on the `pret/pokeyellow` disassembly. It features:
- **Competitive Gen 1 / Stadium battle mechanics**, fixed Gen 1 bugs (1/256 miss glitch, Focus Energy critical hit division bug, Toxic/Leech Seed counter separation).
- **Physical/Special split adjustments** (`DRAGON=8` Physical, `GHOST=26` Special, `SPECIAL=20`), and Ice resisting Fire.
- **TOMBSTONER** is a Ghost-type TM move (90 power, 85% accuracy, 15 PP, sleep side effect) whose animation mirrors Rock Slide while dropping the Pokémon Tower tombstone tile (`gfx/battle/tombstone.2bpp`) instead of a rock.
- **Expanded species roster**: 174 species total, including the 151 Kanto species, Porygon's `PORYHACK` evolution **Omnigon** (#138), Eevee's `CHAMPION_CUP` Fighting-type evolution **Champeon** (#153), and 21 Spaceworld '97 demo species (#154–174). Includes Link Cable evolutions and pure Ice-type **Clefairy/Clefable** scaled to Pikachu/Raichu BST parity (`260` / `395`).
- **Four protagonists** (Red, Green, Yellow, Cyan) and **rivals** (Blue, Daisy/Magenta, Trace), Classic Starters vs Partner Pokémon mode (`PIKACHU`, `CLEFAIRY`, `EEVEE`, or random partner), and six named background palettes in the Options menu (seven palette constants internally, including `BG_PALETTE_BROWNMON`).
- **Post-Game Expansion (in progress)**: Digital League (PC terminal with five Stadium cups), plus partially staged Sevii Islands map, script, and wild-encounter data. Orange Islands content is being integrated into these Sevii Islands maps and events rather than separate Orange maps. 249 map constants and 264 `.blk` grids exist in the tree; 21 map headers (including Faraway Island, Navel Rock, Birth Island, Cape Brink, Bond Bridge, Water Path, Tanoby Ruins, and several Sevii houses) are not yet included in `maps.asm`, and Orange Islands gym/minigame content is not wired yet.

---

## 2. Goal Testing & Bug Fix Findings

We audited and tested the 105 project goals against the current source code and compiled ROM binary (`pokecolours.gbc`). The current tracker in `PokeColours_progress_105_goals.csv` records **35 PASS, 61 PENDING, and 9 OPEN**.

### Key Findings & Fixes Applied:
1. **ROM Build & Assets (`PASS`):**
   - Current local build produces 2 MiB `pokecolours.gbc` and `pokecolours_debug.gbc` with CGB flag `0x80`, title `POKEMON COLOURS`, and header checksums accepted by RGBDS 1.0.4.
   - `make` currently reports the build is up to date; no full clean rebuild was run for this documentation update.
2. **Battle Engine & Mechanics (`PASS`):**
   - Verified that `CriticalHitTest` correctly multiplies base speed instead of dividing (Focus Energy crit fix).
   - Verified MoveHitTest cap removal (1/256 miss glitch fix).
   - Verified Toxic/Leech Seed status separation and Type Matchup table (Ice resisting Fire, Ghost Special, Dragon Physical).
3. **Open & Pending Priorities (The Expansion Roadmap):**
   - **Sevii Islands (Goals 047–065):** Map constants, `.blk` grids, and many wild encounter tables are present in the tree, but integration is partial; all 246 map headers are wired in `maps.asm` (3 extra `.blk` files are unused). Most Sevii scripts are basic text/NPC scripts. The Vermilion City sailor already offers a Seagallop warp to One Island, and Sevii town ferries return to Vermilion City, but multi-island route selection, Treasure Beach is part of the One Island overworld; the Summer Beach House is a house on Treasure Beach, an interior accessible from One Island (warp (5,11), like the Pokecenter), legendary encounters (Moltres, Ho-Oh, Lugia, Deoxys), and the Celio network questline still need wiring.
   - **Orange Islands & Minigames (Goals 066–085):** Orange Islands content is being implemented through existing Sevii Islands maps and events, not separate Orange maps. Orange Crew trainer classes, names, and parties are defined, but their gym/event scripts have not been linked into Sevii locations, dedicated sprites are not wired (only `gfx/trainers/mikan.png` is staged; portrait pointers reuse existing trainer graphics), and Spaceworld minigame score gates are not wired. Spaceworld snow/boarding PNGs (`ec1517e`) and minigame sources under `engine/minigames/spaceworld/` are staged but not included in the ROM build; minigame score persistence (`wMinigameScore`) and gym gating remain to be implemented.
   - **Starters & Cameos (Goals 034, 088):** Classic Starters vs Partner Pokémon mode is implemented in `engine/movie/oak_speech/intro_sequence.asm` and `scripts/OaksLab.asm`, but goal 034 still needs emulator validation. The Silver (Young Giovanni) cameo event script/party is not implemented.

---

## 3. Sensible Action Plan for Completing Sevii & Orange Expansions

To achieve 100% completion of PokeColours, execute the following phased development plan:

### Phase 1: Core Map Warps & Sevii Island Event Scripting (Goals 047–065)
1. **Map Wiring & Seagallop Routes:** Include the remaining 21 map headers in `maps.asm`, finish Sevii block/script integration, add an overworld entrance for Summer Beach House, and expand the existing Vermilion City ⇄ One Island Seagallop warp into multi-island route selection. Note that the current Vermilion City sailor offers the trip unconditionally (its `wNumHoFTeams` branch falls through to the same label) and the dialogue calls the destination Mikan Island.
2. **Legendary Encounters & Questlines:**
   - **Moltres:** Populate `MtEmberSummit.asm` with static level 50 Moltres and `EVENT_BEAT_MT_EMBER_MOLTRES`.
   - **Berry Forest:** Currently a basic text-only script with a standard wild encounter table; finish the rescue event and plan the TWINZ adaptation described in Phase 2.
   - **Dotted Hole & Ruin Valley:** Implement Braille/Cut door puzzle and Scientist Gideon event in `DottedHole.asm`.
   - **Navel Rock & Birth Island:** Wire MysticTicket / AuroraTicket checks for Lugia, Ho-Oh, and Deoxys puzzle.
   - **Celio Network:** Complete Ruby & Sapphire delivery state machine in `OneIslandPokemonCenter.asm`.

### Phase 2: Orange Archipelago Theming via Sevii Island Integration & Adaptation
1. **Orange Islands Theming Framework:** Orange Islands locations and encounters will be implemented by adding to or adapting existing Sevii Island locations, scripts, and encounters. Do not create a separate Orange map set or standalone Valencia/Mikan/Navel/Trovita/Kumquat/Pummelo map constants unless this design changes.
2. **Exemplar Encounters & Locations:**
   - **Summer Beach House & Surfing Minigame:** The existing `SummerBeachHouse` map and `SurfingClefairyMinigame` script are compiled but unreachable because no map warp enters it. Plan to connect it to the One Island beach area and use a high enough surfing score as the prerequisite for challenging **Cissy**, who prominently uses Spaceworld water Pokémon.
   - **Orange Crew Leaders & Sevii Links:** Each Orange Crew leader will be linked to a Sevii location, with **Drake's Gym** replacing Trainer Tower. Dedicated Orange Crew sprites (including the staged `gfx/trainers/mikan.png`) will replace the currently reused trainer portraits.
   - **Resort Gorgeous & Minigames:** **Resort Gorgeous** will include **Luana** and a Spaceworld card or picross minigame. The **Joyful Game Corner** will be similarly adapted as a minigame venue.
   - **Spaceworld Pokémon Adaptations:** Plan to use suitable implemented Spaceworld Pokémon such as **TWINZ** for the Berry Forest event instead of the Lostelle Hypno encounter, and adapt other beta designs where data exists.
3. **Special Events:** Implement Prof. Ivy's GS Ball event, Pinkan Island encounters, the Crystal Onix event, and Orange transit as Sevii Islands map events rather than standalone Orange maps.

### Phase 3: Final Polish, Starters & QA Audit (Goals 034, 088, 095–105)
1. **Classic Starter Mode QA (Goal 034):** Classic Starters (Bulbasaur/Charmander/Squirtle) and Partner Pokémon (Pikachu/Clefairy/Eevee/Random Partner) modes are already implemented; validate edge cases, rival starter selection, and Oak's Lab Poke Ball visibility in emulator testing.
2. **Silver (Young Giovanni) Cameo:** Implement overworld sprite, dialogue, and trainer party in Viridian/Silph Co without flag conflicts.
3. **Automated QA Validation:** Add or restore automated QA tooling (the `audit.py` and `validate_goals_v4.py` files referenced by older notes are not present in the current tree), then verify bidirectional warp pairs, map connection symmetry, event flag uniqueness, and save file SRAM integrity.
