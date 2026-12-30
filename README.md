# Pokémon Magenta Version

Pokémon Magenta Version is an in-development Game Boy / Game Boy Color ROM hack by [`reodling`](https://github.com/reodling), built on the [`pret/pokeyellow`](https://github.com/pret/pokeyellow) disassembly. It is a fan-made, non-commercial project: it is not an official Pokémon release, and no copyrighted ROMs, sprites, or audio are distributed here.

`make` assembles a **2 MiB** (`2,097,152` bytes) ROM with the internal title `POKEMON MAGENTA`, CGB flag `0x80` (CGB-enhanced, DMG-compatible), `MBC5+RAM+BATTERY` (`0x1B`), 32 KiB cartridge RAM (`0x03`), and SGB support (`0x03`).

## Features

### Battle system and mechanics

- Pokémon Stadium battle rules integrated into the Gen 1 battle engine (`engine/battle/core.asm`, `engine/battle/effects.asm`, `engine/link/stadium_tower.asm`): 1–3 turn sleep, 10% Blizzard freeze chance, Substitute blocking secondary status, and no recharge turn when the target is KO'd.
- Fixes for several Gen 1 bugs: the 1/256 move-miss glitch, the Focus Energy critical-hit division bug, and Toxic/Leech Seed counter stacking.
- Physical/Special split adjustments (`DRAGON` physical, `GHOST` special) and a type-matchup update where Ice resists Fire.
- New move `TOMBSTONER`.

### Roster and species

- **174 Pokédex entries**: the original 151 species, Eevee's Fighting-type evolution **Champeon** (#152), and **22 unreleased 1997 Spaceworld Gold/Silver demo species** (#153–174, e.g. `TWINZ`, `HONOGUMA`, `WARWOLF`, `WOLFMAN`, `ANIMON`) with base stats, Pokédex entries, evolutions, learnsets, sprites, and cries.
- **Clefairy and Clefable** reworked as pure Ice-types, balanced to Pikachu/Raichu base-stat totals (260 / 395), with new Clefairy emotion portraits.
- **Link Cable** evolution stone support for Haunter, Kadabra, Machoke, and Graveler.
- Custom trainer sprites, protagonist/rival portraits, and unique party-menu mini-icons.

### Characters and Kanto changes

- Four selectable protagonists — **Red, Green, Yellow, and Cyan** — with paired rival routes (**Blue, Daisy/Magenta, and Trace**) and default name presets including `ELAINE` (`engine/movie/oak_speech/intro_sequence.asm`, `data/player/names.asm`).
- Three partner starter choices in Oak's Lab: **Pikachu, Eevee, and Clefairy**, plus a standard three-starter toggle (work in progress).
- Six selectable background palettes in the Options menu.
- Kanto roster changes: **Misty** takes an Elite Four slot, **Lorelei** moves to Cerulean Gym, and the **Orange Crew** trainer classes (Cissy, Danny, Rudy, Luana, Drake) are defined in `constants/trainer_constants.asm`.

### Post-game and expansions (in progress)

- **Digital League** PC terminal with five Stadium modes (`engine/link/stadium_tower.asm`, `engine/events/hidden_events/pokecenter_pc.asm`): Cleffa Cup, Petit Cup, Poke Cup, Gym Leader Castle, and Prime Cup.
- **Sevii Islands** map constants, block grids, and wild encounter tables, including Faraway Island Mew and the Orange Crew links.
- **Spaceworld '97** snow/boarding graphics (`gfx/spaceworld_snow/`) and minigame sources (`engine/minigames/spaceworld/`) are staged for the Orange Islands content; most of these files are not yet included in the ROM build.

## Current status

This is a work in progress, not a finished ROM. As of **December 30, 2026** (190 commits, Dec 1–30 2026):

- The 105-goal audit in [`PokeMagenta_progress_105_goals.csv`](PokeMagenta_progress_105_goals.csv) records **53 PASS, 42 PENDING, 10 OPEN**. See [`PokeMagenta_Project_Summary.md`](PokeMagenta_Project_Summary.md) for the expansion roadmap and remaining work (ferry/warp scripting, legendary encounters, Orange Islands minigame score gates, QA audits).
- The in-game title screen graphics are still inherited from Pokémon Yellow (`engine/movie/title.asm` calls `LoadYellowTitleScreenGFX`); a Magenta title logo has not been finished yet. The ending staff roll now opens with `"MAGENTA VERSION"`, `"HACK BY REODLING"`, and `"BASED ON POKEYELLOW"`, labels the Clefairy voice credit as `"CLEFAIRY VOICE"`, and retains the original Yellow staff credits below (`data/credits/credits_order.asm`, `data/credits/credits_text.asm`).
- Some notes in the goal CSV lag behind the current source; for example, CSV goal 040 names "Pika/Master Cups" while `engine/link/stadium_tower.asm` currently defines Cleffa Cup, Petit Cup, Poke Cup, Gym Leader Castle, and Prime Cup. Source files are authoritative.

## Building

Requires **RGBDS 1.0.4** (see [`.rgbds-version`](.rgbds-version)), `make`, `gcc`/`clang`, and `git`. Full platform setup instructions are in [**INSTALL.md**](INSTALL.md).

```bash
git clone https://github.com/reodling/PokeMagenta.git
cd PokeMagenta
make
```

This produces two 2 MiB ROMs:

| File | Description | SHA-1 (current local build) |
| --- | --- | --- |
| `pokemagenta.gbc` | Standard build | `fb50edf5d5c79dbdc75a499ce80f422b7ab8753c` |
| `pokemagenta_debug.gbc` | Debug build (`-D _DEBUG`) | `066b9c19fecd7f141d2118719266a71a5f86d388` |

Useful commands:

- `make -j$(nproc)` — parallel build.
- `make DEBUG=1` — also generate assembler debug info.
- `make clean` — remove build artifacts and generated graphics/audio intermediates.
- `make tools` — build the helper utilities in `tools/`.
- `run_bgb.sh` — WSL helper that builds and launches `bgb.exe` found under `/mnt/c`.
- `.github/workflows/build.yml` — CI builds `make` on push/PR to `main` and uploads the ROM artifact.

Note: `roms.sha1` still contains the upstream `pret/pokeyellow` checksums (`pokeyellow.gbc`, `pokeyellow_debug.gbc`, `pokeyellow.patch`); `make compare` is an upstream comparison target, not a checksum check of the Magenta ROMs. The SHA-1s above come from the current local build and will change as development continues.

## Documentation

- [**INSTALL.md**](INSTALL.md) — toolchain setup and build instructions.
- [**docs/CREDITS.md**](docs/CREDITS.md) — attributions for the base disassembly, assets, and tutorial code.
- [**docs/NOTICE**](docs/NOTICE) — licensing and rights notice.
- [**docs/bugs_and_glitches.md**](docs/bugs_and_glitches.md) — known upstream bugs and their current status in this project.
- [**PokeMagenta_Project_Summary.md**](PokeMagenta_Project_Summary.md) — findings, fixes, and phased expansion plan (December 2026).
- [**PokeMagenta_progress_105_goals.csv**](PokeMagenta_progress_105_goals.csv) — 105-goal implementation tracker.
- [**gfx/spaceworld_snow/README.md**](gfx/spaceworld_snow/README.md) — staged Spaceworld '97 winter/boarding assets.
- [**repo_tree_appendix.md**](repo_tree_appendix.md) — generated repository tree snapshot.

## Credits and legal notice

Pokémon Magenta Version is maintained by `reodling` and stands on the work of `pret`, Nintendo / Creatures Inc. / GAME FREAK inc., and the individual pixel artists and ROM-hacking tutorial authors listed in [**docs/CREDITS.md**](docs/CREDITS.md).

This repository does **not** declare a project-wide license; see [**docs/NOTICE**](docs/NOTICE). All Pokémon names, characters, graphics, music, and other third-party material remain the property of their respective owners.
