# Credits & Attribution — Pokémon Colours

This document lists the known sources for the base code, assets, and tutorial routines used in Pokémon Colours. For the licensing and rights notice, see [NOTICE](NOTICE).

## Project authorship

* **reodling** ([`reodling/PokeColours`](https://github.com/reodling/PokeColours)) — Pokémon Colours adaptation, feature integration, ROM builds, and documentation (project history: December 1–30, 2026).

## Base disassembly and tooling

* **pret** (`pret/pokeyellow`, `pret/pokered`, `pret/gb-asm-tools`) — Pokémon Yellow source/disassembly used as the project base, Pokémon Red/Blue disassembly references, build system (`rgbds` toolchain scripts in `tools/`), and documentation.
* **gbdev / RGBDS contributors** — `rgbasm`, `rgblink`, `rgbfix`, and `rgbgfx` (version 1.0.4, pinned in `.rgbds-version`), used to assemble the ROM.

## Clefairy assets & inspiration

* **Artsy-Theo** — Base pixel-art Clefairy emotion portraits.
* **JcFerggy** (`JcFerggy/pokepink`) — *Pokémon Pink Version: Special Clefairy Edition* Clefairy emotion portrait set and reference implementation.

## Official assets & audio

* **Nintendo / Creatures Inc. / GAME FREAK inc.** — Original Pokémon Yellow & Red/Blue engine, sprites, music, and *Pokémon Channel*, *Pokémon Stadium*, and *Super Smash Bros.* Clefairy/Cleffa voice clips.
* **Nintendo / Creatures Inc. / GAME FREAK inc.** — Pokémon FireRed-derived map/game data used for the Sevii Islands expansion (which also carries all Orange Islands content), Seagallop Ferry, and Faraway Island content.
* **Nintendo / Creatures Inc. / GAME FREAK inc.** — Unreleased Pokémon designs and game data from the 1997 *Pokémon Gold and Silver* Spaceworld demo, adapted for this project (21 beta species, Pokédex #154–174, plus staged snow/boarding graphics in `gfx/spaceworld_snow/`).
* **pret/pokegold-spaceworld** — Source of the staged Spaceworld '97 snow/skateboard/particle graphics documented in `gfx/spaceworld_snow/README.md` and Orange Crew character art.

## Custom trainer sprites

* **Brandon James Greer (`@brandonjamesgreer` / `bjgpixel`)** — Gen 1-style Officer Jenny battle sprite reference.
* **alt** (`romhacking.net/hacks/4264`) — Base protagonist sprite assets (edited for Colours).
* **yesilovenachos** (The Spriters Resource `#228623`) — Protagonist hat sprite reference.

## Party menu sprite icons

* **Blue Emerald, Chamber_, Soloo993, et al.** (via `pret/pokered` wiki) — Unique 151 Pokémon party menu mini sprite icons.

## Gameplay & engine tutorials

* **Rangi** (via `pret/pokered` wiki) — Turn-to-face-enemy-trainers routine (`FaceEnemyTrainer`).
* **kagnusdev** (via `pret/pokered` wiki) — Multiple moves learned at the same level (`LearnMoveFromLevelUp`).
* **DannyE33** (via `pret/pokered` wiki) — Animated in-battle EXP bar (`engine/gfx/exp_bar.asm`).
* **Daniel Harding** (via `pret/pokered` wiki) — Remove artificial save delay (`SaveMenu`).
* **sabra55** (via `pret/pokered` wiki) — Remove redundant Card Key function (`ItemUseCardKey`).
* **kagnusdev, MechanicalPen, rjd1922, YakiNeen, Engezerstorung** (via `pret/pokered` wiki) — Oak's Lab custom starter Dex display (`StarterDex`), Rival victory speeches, Elite Four battle music, and Pokédex AREA memory optimization.
* **YakiNeen** (via `pret/pokered` wiki) — Left shore wild encounters, Dakuten/Handakuten cleanup, blank Gym Leader name cleanup, and unused fishing rod tile removal.
* **JoJoBear13 & Sharpie** (via `pret/pokered` wiki) — Remove redundant Japanese move grammar functions (`GetMoveGrammar`).

## Note on the in-game credits sequence

The ending staff roll in `data/credits/credits_order.asm` and `data/credits/credits_text.asm` opens with `"POKéMON COLOURS"`, `"HACK BY REODLING"`, and `"BASED ON POKEYELLOW"`, and labels the Clefairy voice credit as `"CLEFAIRY VOICE"` (the `CRED_CLEFAIRY_VOICE` constant). The original Pokémon Yellow staff names and localisation credits are preserved below that, since this project builds on their engine, audio, and graphics. The credits sequence has been adapted with Colours attribution lines; the title uses custom protagonist-specific wordmark logos (`gfx/title/pokemon_logo_*.png`). This file is the authoritative attribution for the hack's own sources and contributors.

## Attribution limits

The project history does not record the specific extraction authors or original source URLs for the FireRed-derived or Spaceworld-demo material. These credits identify the underlying works and rights holders, not the individual extraction or adaptation contributors. No license is granted for third-party Pokémon material; see [NOTICE](NOTICE).
