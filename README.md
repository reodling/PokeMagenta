# Pokémon Colours

Pokémon Colours is an in-development Game Boy / Game Boy Color ROM hack by [`reodling`](https://github.com/reodling), built on the [`pret/pokeyellow`](https://github.com/pret/pokeyellow) disassembly. It is a fan-made, non-commercial project: it is not an official Pokémon release, and no copyrighted ROMs, sprites, or audio are distributed here.

`make` assembles a **2 MiB** (`2,097,152` bytes) ROM with the internal title `POKEMON COLOURS`, CGB flag `0x80` (CGB-enhanced, DMG-compatible), `MBC5+RAM+BATTERY` (`0x1B`), 32 KiB cartridge RAM (`0x03`), and SGB support (`0x03`).

## Features

### Battle system and mechanics

- Pokémon Stadium battle rules integrated into the Gen 1 battle engine (`engine/battle/core.asm`, `engine/battle/effects.asm`, `engine/link/stadium_tower.asm`): 1–3 turn sleep, 10% Blizzard freeze chance, Substitute blocking secondary status, and no recharge turn when the target is KO'd.
- Fixes for several Gen 1 bugs: the 1/256 move-miss glitch, the Focus Energy critical-hit division bug, and Toxic/Leech Seed counter stacking.
- Physical/Special split adjustments (`DRAGON` physical, `GHOST` special) and a type-matchup update where Ice resists Fire.
- Ghost-type TM move **TOMBSTONER** (90 power, 85% accuracy, 15 PP, sleep side effect; `data/moves/moves.asm`, `constants/item_constants.asm`). Its battle animation works like Rock Slide, dropping the Pokémon Tower tombstone tile (`gfx/battle/tombstone.2bpp`) instead of a rock (`TombstonerAnim` and `Subanim_0TombstoneDrop`; `data/moves/animations.asm`, `data/battle_anims/subanimations.asm`, `engine/battle/animations.asm`).

### Roster and species

- **174 species in the Pokédex data**: the 151 Kanto species, Porygon's `PORYHACK` evolution **Omnigon** (#138), Eevee's `CHAMPION_CUP` Fighting-type evolution **Champeon** (#153), and **21 Spaceworld '97 demo species** (#154–174, e.g. `TWINZ`, `WARWULF`, `ANIMON`), with base stats, Pokédex entries, evolutions, learnsets, sprites, and cries. Omnigon reuses Porygon's sprite.
- **Clefairy and Clefable** reworked as pure Ice-types, balanced to Pikachu/Raichu base-stat totals (260 / 395), with new Clefairy emotion portraits.
- **Link Cable** evolution support for Haunter, Kadabra, Machoke, and Graveler. **Champion Cup** is a reusable key item awarded for clearing all five Digital League cups and evolves Eevee into Champeon.
- Custom trainer sprites, protagonist/rival portraits, and unique party-menu mini-icons.

### Characters and Kanto changes

- Four selectable protagonists — **Red, Green, Yellow, and Cyan** — chosen during Oak's intro, with default name presets including `ELAINE` for Yellow. Rivals are paired to the protagonist choice: Blue (Red), Daisy/Magenta (Green), and Trace (Yellow and Cyan) (`engine/movie/oak_speech/intro_sequence.asm`, `data/player/names.asm`).
- Oak's intro offers two journey styles: **Classic Starters** (choose Bulbasaur, Charmander, or Squirtle in Oak's Lab) and **Partner Pokémon** (choose Pikachu, Clefairy, Eevee, or a random partner).
- Background palette option with six named palettes in the Options menu (Red, Blue, Green, Yellow, Magenta, Cyan). The source defines a seventh internal constant, `BG_PALETTE_BROWNMON`, used during intro/default palette setup (`constants/ram_constants.asm`). Protagonist choice sets this palette; in the overworld it applies only to **Pallet Town** (and indoor maps whose last map is Pallet Town), while every other area keeps its own `PAL_*` palette (`GetOverworldPaletteID` in `engine/gfx/palettes.asm`).
- Sevii Islands music (`data/maps/songs.asm`): the seven island towns and their two remaining houses use `MUSIC_UNUSED_SONG` (adapted from the unused two-channel trade song); Berry Forest and Pattern Bush use Viridian Forest's theme (`MUSIC_DUNGEON2`); caves use the standard Kanto cave themes (`MUSIC_DUNGEON1`/`MUSIC_DUNGEON3`), with Rocket Warehouse keeping `MUSIC_YELLOW_UNUSED_SONG`; routes and remaining outdoor areas use standard Kanto route themes (`MUSIC_ROUTES3`, plus `MUSIC_ROUTES1` for Drake's Gym). Vestigial Sevii map shells (Dotted Hole, empty One/Three/Four Island houses) and unwired Colosseum/Trade Center maps were removed; Dotted Hole's Gideon/Sapphire content, Braille text, and wild species were folded into Ruin Valley.
- Kanto roster changes: **Misty** takes an Elite Four slot, **Lorelei** moves to Cerulean Gym, and the **Orange Crew** trainer classes (Cissy, Danny, Rudy, Luana, Drake) have names and parties defined in `constants/trainer_constants.asm` and `data/trainers/parties.asm`. Per the project's Sevii/Orange design, Orange Islands content is integrated into Sevii Islands maps and events rather than separate Orange maps; the Orange Crew gym/event scripts are not yet wired.

### Post-game and expansions (in progress)

- **Digital League** PC terminal / Colosseum menu with five Stadium modes (`engine/link/stadium_tower.asm`, `engine/menus/link_menu.asm`, `engine/events/hidden_events/pokecenter_pc.asm`): Cleffa Cup, Petit Cup, Poke Cup, Gym Leader Castle, and Prime Cup, with 8/8/8/13/8 rounds, BP rewards, trophy bits, and the Champion Cup reward for clearing all five.
- **Sevii Islands expansion (including Orange Islands content)** is partially staged. **Orange Islands content is not a separate map set: all Orange Islands locations, gyms, minigames, characters, and events are being added to existing Sevii Islands maps, scripts, and events.** `constants/map_constants.asm` defines 249 maps and `maps/` contains 264 `.blk` grids, while `maps.asm` includes 250 of the 271 map-header files (with 250 matching `_Blocks` labels). Twenty-one headers (including Faraway Island, Navel Rock, Birth Island, Cape Brink, Bond Bridge, Water Path, Tanoby Ruins, and several Sevii houses) are not included in the build, and most Sevii scripts are basic text scripts. The Vermilion City sailor offers a Seagallop trip to One Island (the dialogue calls it Mikan Island), and Sevii town ferries return to Vermilion City, but there is no multi-island route menu. Summer Beach House (Surfing minigame) is included in `maps.asm` but has no overworld warp to it, and Orange Crew parties exist without Sevii gym/event scripts; legendary events, Sevii gym/event scripts, and minigame gates remain incomplete.
- **Spaceworld '97** snow/boarding assets (`gfx/spaceworld_snow/`) and minigame sources (`engine/minigames/spaceworld/`) are staged for the Orange Islands content integrated into the Sevii Islands. The Spaceworld minigame sources are not included in the ROM build; only `engine/minigames/sevii_prize_exchange.asm` is included from `engine/minigames/`.

## Current status

This is a work in progress, not a finished ROM. As of **December 31, 2026** (project history December 1–31, 2026):

- The 105-goal tracker in [`PokeColours_progress_105_goals.csv`](PokeColours_progress_105_goals.csv) records **35 PASS, 61 PENDING, 9 OPEN**, with entries that overclaimed unfinished Sevii/Orange wiring or referenced removed helper scripts corrected to match the current source. See [`PokeColours_Project_Summary.md`](PokeColours_Project_Summary.md) for the expansion roadmap and remaining work (multi-island ferry/warp scripting, legendary encounters, Orange Islands minigame score gates, QA audits).
- The title screen shows a custom beveled `"POKéMON <VERSION>"` wordmark that changes with the selected protagonist: `POKéMON RED`, `POKéMON GREEN`, `POKéMON YELLOW`, or `POKéMON CYAN` when a save exists, and `POKéMON COLOURS` with Professor Oak and the Magenta palette on a fresh game. All five 128x56 4-shade logos (`gfx/title/pokemon_logo_*.png` -> `.2bpp`) share `gfx/title/pokemon_logo.tilemap` and live in `"Title Logo Graphics"` (ROMX bank $46); `LoadYellowTitleScreenGFX` picks one from `wPlayerGender`/`wTitleScreenNoSave`. With a save, the selected background palette colors the title and `TitlePaletteMons` picks the matching RGBYMC mon (Charmander/Squirtle/Bulbasaur/Pikachu/Eevee/Clefairy, plus Cubone for the brown fallback); no-save shows Eevee. `gfx/title/protagonist_prototype.png` is an unwired 7x7 protagonist prototype, not logo art. Intro presentation fixes ensure the Red protagonist uses Red's back/overworld/bike sprites, the displayed Yellow default names match the names actually assigned, and Oak's Trace dialogue uses the correct pronoun. The ending staff roll opens with `"POKéMON COLOURS"`, `"HACK BY REODLING"`, and `"BASED ON POKEYELLOW"`, labels the Clefairy voice credit as `"CLEFAIRY VOICE"`, and retains the original Yellow staff credits below (`data/credits/credits_order.asm`, `data/credits/credits_text.asm`).
- Some entries in the goal CSV describe planned or partially implemented work; source files are authoritative where they differ.

## Building

Requires **RGBDS 1.0.4** (see [`.rgbds-version`](.rgbds-version)), `make`, `gcc`/`clang`, and `git`. Full platform setup instructions are in [**INSTALL.md**](INSTALL.md).

```bash
git clone https://github.com/reodling/PokeColours.git
cd PokeColours
make
```

This produces two 2 MiB ROMs:

| File | Description | SHA-1 (current local build, December 31, 2026) |
| --- | --- | --- |
| `pokecolours.gbc` | Standard build | `63784355288c57dda7dcbd50c27db059467e3601` |
| `pokecolours_debug.gbc` | Debug build (`-D _DEBUG`) | `a80e0b18e3ef9274ecd42d9a07845cdc01576411` |

Useful commands:

- `make -j$(nproc)` — parallel build.
- `make DEBUG=1` — also generate assembler debug info.
- `make clean` — remove build artifacts and generated graphics/audio intermediates.
- `make tools` — build the helper utilities in `tools/`.
- `run_bgb.sh` — WSL helper that builds and launches `bgb.exe` found under `/mnt/c`.
- `.github/workflows/build.yml` — CI builds `make` on push/PR to `main` and uploads the ROM artifact.

Note: `roms.sha1` still contains the upstream `pret/pokeyellow` checksums (`pokeyellow.gbc`, `pokeyellow_debug.gbc`, `pokeyellow.patch`); `make compare` is an upstream comparison target, not a checksum check of the Colours ROMs. The SHA-1s above come from the current local build and will change as development continues.

## Documentation

- [**INSTALL.md**](INSTALL.md) — toolchain setup and build instructions.
- [**docs/CREDITS.md**](docs/CREDITS.md) — attributions for the base disassembly, assets, and tutorial code.
- [**docs/NOTICE**](docs/NOTICE) — licensing and rights notice.
- [**docs/bugs_and_glitches.md**](docs/bugs_and_glitches.md) — known upstream bugs and their current status in this project.
- [**PokeColours_Project_Summary.md**](PokeColours_Project_Summary.md) — findings, fixes, and phased expansion plan (December 2026).
- [**PokeColours_progress_105_goals.csv**](PokeColours_progress_105_goals.csv) — 105-goal implementation tracker.
- [**gfx/spaceworld_snow/README.md**](gfx/spaceworld_snow/README.md) — staged Spaceworld '97 winter/boarding assets.
- [**repo_tree_appendix.md**](repo_tree_appendix.md) — partial generated snapshot of selected tracked repository files.

## Credits and legal notice

Pokémon Colours is maintained by `reodling` and stands on the work of `pret`, Nintendo / Creatures Inc. / GAME FREAK inc., and the individual pixel artists and ROM-hacking tutorial authors listed in [**docs/CREDITS.md**](docs/CREDITS.md).

This repository does **not** declare a project-wide license; see [**docs/NOTICE**](docs/NOTICE). All Pokémon names, characters, graphics, music, and other third-party material remain the property of their respective owners.
