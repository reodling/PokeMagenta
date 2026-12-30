# PokeMagenta Action Plan & Expansion Summary (December 2026)

This document provides the comprehensive project findings, test results across the 105 defined project goals, bug fixes applied, and a rigorous, sensible action plan for completing the Sevii and Orange Archipelago expansions and remaining unfinished functionality in **PokeMagenta**.

---

## 1. Executive Summary & Verification Audit

PokeMagenta is a 2MB (`CGB=0x80`, MBC5+RAM+BATTERY) Game Boy Color ROM hack based on the `pret/pokeyellow` disassembly. It features:
- **Competitive Gen 1 / Stadium battle mechanics**, fixed Gen 1 bugs (1/256 miss glitch, Focus Energy critical hit division bug, Toxic/Leech Seed counter separation).
- **Physical/Special split adjustments** (`DRAGON=8` Physical, `GHOST=26` Special, `SPECIAL=20`), and Ice resisting Fire.
- **Spaceworld '97 beta roster & mechanics**, Link Cable evolution items, Eevee's Dragon evolution **Champeon**, and pure Ice-type **Clefairy/Clefable** scaled to Pikachu/Raichu BST parity (`260` / `395`).
- **Multi-protagonist** (Red, Green, Elaine) and **Multi-rival** (Blue, Daisy, Trace) systems, Partner starter options (`PIKACHU`, `EEVEE`, `CLEFAIRY`), and 6 base color palettes in the Options menu.
- **Post-Game Expansion**: Digital League (PC Terminal with 5 Stadium Cups), Sevii Islands archipelago (10 map constants, 140 `.blk` grids, wild encounter tables, Faraway Island Mew), and Orange Islands regional stubs.

---

## 2. Goal Testing & Bug Fix Findings

We audited and tested the 105 project goals against the current source code and compiled ROM binary (`pokemagenta.gbc`). 

### Key Findings & Fixes Applied:
1. **ROM Build & Assets (`PASS` / Fixed):**
   - Fixed missing graphical assets (`tombstone.2bpp` and `blue.png` overworld sprite links) that previously caused build interruptions during `make clean && make`.
   - Verified 2MB ROM size, correct CGB header (`0x80`), and valid header checksums.
2. **Battle Engine & Mechanics (`PASS`):**
   - Verified that `CriticalHitTest` correctly multiplies base speed instead of dividing (Focus Energy crit fix).
   - Verified MoveHitTest cap removal (1/256 miss glitch fix).
   - Verified Toxic/Leech Seed status separation and Type Matchup table (Ice resisting Fire, Ghost Special, Dragon Physical).
3. **Open & Pending Priorities (The Expansion Roadmap):**
   - **Sevii Islands (Goals 047–065):** Map constants, block grids (`.blk`), and wild encounters are generated and integrated. Indoor/outdoor warps, ferry scripts (Vermilion Seagallop), legendary encounters (Moltres, Ho-Oh, Lugia, Deoxys), and Celio network questline require final scripting in respective map assembly files.
   - **Orange Islands & Minigames (Goals 066–085):** Valencia, Mikan, Navel, Trovita, Kumquat, and Pummelo Stadium maps need complete block grids and gym scripts. Spaceworld snow/boarding graphics (`ec1517e`) and minigames need WRAM score persistence (`wMinigameScore`) to gate Orange Crew Gym battles (Cissy, Danny, Rudy, Luana, Drake).
   - **Starters & Cameos (Goals 034, 088):** Standard 3-Mon Starter Pick toggle in `OaksLab` and Silver (Young Giovanni) cameo event script/party need wiring.

---

## 3. Sensible Action Plan for Completing Sevii & Orange Expansions

To achieve 100% completion of PokeMagenta, execute the following phased development plan:

### Phase 1: Core Map Warps & Sevii Island Event Scripting (Goals 047–065)
1. **Vermilion Port & Seagallop Ferry:** Wire `VermilionDock.asm` warp event to One Island, activating the Sevii post-game transit.
2. **Legendary Encounters & Questlines:**
   - **Moltres:** Populate `MtEmberSummit.asm` with static level 50 Moltres and `EVENT_BEAT_MT_EMBER_MOLTRES`.
   - **Berry Forest:** Finalize Lostelle rescue event and Hypno encounter in `BerryForest.asm`.
   - **Dotted Hole & Ruin Valley:** Implement Braille/Cut door puzzle and Scientist Gideon event in `DottedHole.asm`.
   - **Navel Rock & Birth Island:** Wire MysticTicket / AuroraTicket checks for Lugia, Ho-Oh, and Deoxys puzzle.
   - **Celio Network:** Complete Ruby & Sapphire delivery state machine in `OneIslandPokemonCenter.asm`.

### Phase 2: Orange Archipelago & Gym Roster Integration (Goals 066–085)
1. **Map Constants & Block Grids:** Expand `constants/map_constants.asm` to include Valencia, Mikan, Navel, Trovita, Kumquat, and Pummelo Stadium. Generate corresponding `.blk` map layouts.
2. **Orange Crew Gym Leaders:**
   - **Cissy (Mikan Island):** Water-type team + Water Gun target minigame score gate.
   - **Danny (Navel Island):** Ice/Mountain team + Spaceworld snowboarding sledding minigame score gate.
   - **Rudy (Trovita Island):** Target shooting minigame + Spike Shell badge.
   - **Luana (Kumquat Island):** Obstacle/maze trial + Jade Star badge.
   - **Supreme Leader Drake (Pummelo Stadium):** Dragonite boss team gated by 4 Orange Crew badges.
3. **Special Events:** Implement Prof. Ivy GS Ball event on Valencia Island, Pinkan Island pink Pokémon variants, and Sunburst Island Crystal Onix encounter.

### Phase 3: Final Polish, Starters & QA Audit (Goals 034, 088, 095–105)
1. **Standard Starter Toggle:** Add the toggle in `OaksLab` for choosing Bulbasaur/Charmander/Squirtle alongside Partner Pikachu/Eevee/Clefairy.
2. **Silver (Young Giovanni) Cameo:** Implement overworld sprite, dialogue, and trainer party in Viridian/Silph Co without flag conflicts.
3. **Automated QA Validation:** Run full audit suite (`audit.py` / `validate_goals_v4.py`), verify bidirectional warp pairs, map connection symmetry, event flag uniqueness, and save file SRAM integrity.
