# PokeColours Project Summary

This document summarizes the verified code structure and the remaining Sevii/Orange expansion work in **PokeColours**. The ROM source and `PokeColours_progress_105_goals.csv` are the authoritative implementation references; source files should take precedence over historical prose.

**Design rule:** The Orange Islands are not a separate region or map set. All Orange Islands locations, gyms, minigames, characters, and events are being added to the existing Sevii Islands maps, scripts, and events.

## Sevii Islands Design Goals

This rom adds a demake version of the sevii islands from firered, almost exclusively using vanilla gen i mechanics. to tie into the anime additions made to kanto in yellow, the sevii islands also have prof ivy and the orange crew. celio is ivy's assistant. the ruby and sapphire power celio's network machine, which traces the gs ball signal to the rocket warehouse; recovering the gs ball there leads ivy to the old sea map and opens the ferry route to faraway island. rather than later gen mons, spaceworld beta mons are included. orange crew challenges are essentially a side feature unlocked as the sevii story progresses, each also requiring doing well enough in a minigame to challenge. due to constants limitations, many sevii maps have been merged into bigger single maps. anything that exclusively relates to later gen mons has been cut (so no navel rock or egg daycare). all mutually exclusive, version exclusive and permanently missible mons from kanto are in suitable sevii routes.

---

## 1. Executive Summary & Verified Structure

PokeColours is a 2MB (`CGB=0x80`, MBC5+RAM+BATTERY) Game Boy Color ROM hack based on the `pret/pokeyellow` disassembly. It features:
- **Competitive Gen 1 / Stadium battle mechanics**, fixed Gen 1 bugs (1/256 miss glitch, Focus Energy critical hit division bug, Toxic/Leech Seed counter separation).
- **Physical/Special split adjustments** (`DRAGON=8` Physical, `GHOST=26` Special, `SPECIAL=20`), and Ice resisting Fire.
- **TOMBSTONER** is a Ghost-type TM move (90 power, 85% accuracy, 15 PP, sleep side effect) whose animation mirrors Rock Slide while dropping the Pokémon Tower tombstone tile (`gfx/battle/tombstone.2bpp`) instead of a rock.
- **Expanded species roster**: 174 species total, including the 151 Kanto species, Porygon's `PORYHACK` evolution **Omnigon** (#138), Eevee's `CHAMPION_CUP` Fighting-type evolution **Champeon** (#153), and 21 Spaceworld '97 demo species (#154–174). Includes Link Cable evolutions and pure Ice-type **Clefairy/Clefable** scaled to Pikachu/Raichu BST parity (`260` / `395`).
- **Four protagonists** (Red, Green, Yellow, Cyan) and **rivals** (Blue, Daisy/Magenta, Trace), Classic Starters vs Partner Pokémon mode (`PIKACHU`, `CLEFAIRY`, `EEVEE`, or random partner), and six named background palettes in the Options menu (seven palette constants internally, including `BG_PALETTE_BROWNMON`).
- **Post-Game Expansion (in progress)**: Digital League provides five Stadium modes. The current build has 246 map IDs, 246 wired map headers, and 249 `.blk` grids in `maps/` (three extra grids are not represented by a wired map header). Sevii and Orange content is integrated into existing maps. The runtime has 99 non-Tower Sevii trainer battles (97 existing fixed encounters plus named Gideon and Silver); Rocket Admins Ariana and Archer are named in battle. Orange Tower has four generic challengers and the existing Drake boss. Orange Crew trainer hooks and minigames are wired, while other Sevii stories, optional encounters, and some legendary events remain incomplete.

---

## 2. Goal Testing & Bug Fix Findings

We audited the 105 project goals against the current source tree and compiled ROM binary (`pokecolours.gbc`). The tracker currently records **93 PASS, 3 PENDING, and 9 OPEN**.

### Key Findings & Fixes Applied:
1. **ROM Build & Assets (`PASS`):**
   - Current local build produces 2 MiB `pokecolours.gbc` and `pokecolours_debug.gbc` with CGB flag `0x80`, title `POKEMON COLOURS`, and header checksums accepted by RGBDS 1.0.4.
   - A clean rebuild was run for this documentation update; both standard and debug ROMs build successfully.
2. **Battle Engine & Mechanics (`PASS`):**
   - Verified that `CriticalHitTest` correctly multiplies base speed instead of dividing (Focus Energy crit fix).
   - Verified MoveHitTest cap removal (1/256 miss glitch fix).
   - Verified Toxic/Leech Seed status separation and Type Matchup table (Ice resisting Fire, Ghost Special, Dragon Physical).
3. **Open & Pending Priorities (The Expansion Roadmap):**
   - **Sevii Islands (Goals 047–065):** All 246 headers are included in `maps.asm`. One Island, Four/Five/Six/Seven Island, Kindle Road, Mt. Ember, Berry Forest, caves, Ruin Valley, and Sevault Canyon have map/script/wild-data integration. Moltres, the Ruby/Sapphire/GS Ball/Old Sea Map progression to Faraway Island/Mew, and the Rocket Warehouse/Silver storyline are wired. A general multi-island route menu and several optional story/legendary events remain open.
   - **Orange Islands & Minigames (Goals 066–085):** Orange Crew classes, parties, trainer hooks, score variables, and four custom/retrofit minigame implementations are wired through existing Sevii maps. Cissy is on One Island, Rudy on Two Island with the Joyful Game Corner Spaceworld card-matching trial, Danny in Icefall Cave, Luana on Five Island, and Drake in the repurposed Orange Tower. All five use matching Spaceworld character/class portraits and overworld sprites; Cissy uses Swimmer F art. Existing Kanto Yellow art is not replaced; the added Soldier class uses its Spaceworld portrait with the Yellow Guard sprite, while the Power Plant Officer reuses the Yellow Officer Jenny sprite. Staged Spaceworld snow assets remain separate from the runtime minigame.
   - **Sevii trainer roster:** The 97 existing fixed encounters use progression-scaled parties; Gideon, Silver, and Rocket Admins Ariana and Archer have named trainer identities, for 99 non-Tower battles. Four generic Orange Tower challengers precede the existing Drake boss. The two fixed FireRed Tower psychics and the rest of the dynamic FireRed Tower roster are intentionally excluded.
   - **Starters & Cameos (Goals 034, 088):** Classic Starters vs Partner Pokémon mode is implemented in `engine/movie/oak_speech/intro_sequence.asm` and `scripts/OaksLab.asm`, with emulator validation still limited. Silver (Young Giovanni) is implemented in Rocket Warehouse with a custom portrait, battle, five-state dialogue/event flow, and a Nugget reward.

---

## 3. Sensible Action Plan for Completing Sevii & Orange Expansions

To achieve 100% completion of PokeColours, execute the following phased development plan:

### Phase 1: Sevii Story and Transit (Goals 047–065)
1. **Map and Ferry Structure:** Preserve the 246-ID map structure and consolidated/merged map layout. Extend the existing Vermilion/Sevii ferry implementation into a complete multi-island route if more than the One Island round trip is required.
2. **Legendary Encounters & Questlines:**
   - **Berry Forest:** Add the Lostelle rescue state and TWINZ adaptation as playable story content.
   - **Navel Rock & Birth Island:** These remain intentionally de-scoped; use merged/repurposed Sevii locations rather than new map IDs.
   - **Celio Network:** Ruby and Sapphire recovery now leads into the GS Ball mystery; completing that investigation sets the Old Sea Map event and unlocks Faraway Island travel.

### Phase 2: Orange Archipelago Theming via Sevii Island Integration & Adaptation
1. **Orange Islands Theming Framework:** Orange locations, characters, and encounters stay on existing Sevii maps. Do not add standalone Valencia/Mikan/Navel/Trovita/Kumquat/Pummelo or Orange Tower map IDs.
2. **Exemplar Encounters & Locations:**
   - **Summer Beach House & Surfing:** Cissy's surfing challenge is reachable from One Island and currently wired.
   - **Orange Crew Locations:** Cissy, Rudy, Danny, Luana, and Drake each have existing map hooks and battle definitions. Complete player-facing progression and presentation consistency.
   - **Resort Gorgeous & Joyful Game Corner:** Luana uses Five Island; Rudy's Joyful Game Corner card trial is on Two Island, with no Celadon `GAME_CORNER` dependency or separate map constants.
   - **Spaceworld Pokémon:** Use implemented beta species where appropriate, but do not infer that staged assets constitute a complete runtime minigame or encounter system.
3. **Special Events:** Complete Prof. Ivy/GS Ball presentation, Pinkan-style encounter mechanics, and the Crystal Onix event only as integrated Sevii map events if the design remains within scope.

### Phase 3: Final Polish, Starters & QA Audit (Goals 034, 088, 095–105)
1. **Classic Starter Mode QA (Goal 034):** Classic Starters (Bulbasaur/Charmander/Squirtle) and Partner Pokémon (Pikachu/Clefairy/Eevee/Random Partner) modes are already implemented; validate edge cases, rival starter selection, and Oak's Lab Poke Ball visibility in emulator testing.
2. **Silver (Young Giovanni) Expansion:** The Rocket Warehouse battle/cameo is wired; optional Viridian/Silph Co presentation can be added without changing the existing event flag.
3. **Automated QA Validation:** Continue using `audit.py` and `validate_goals_v4.py`, and keep the tracker synchronized with source and build results.
