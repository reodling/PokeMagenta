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
- Kanto roster changes: **Misty** takes an Elite Four slot, **Lorelei** moves to Cerulean Gym, and the **Orange Crew** trainer classes (Cissy, Danny, Rudy, Luana, Drake) have names, parties, battles, and Sevii map hooks. Spaceworld character portraits and overworld sprites are assigned to Danny, Rudy, Luana, and Drake; Cissy uses the `swimmer_f` portrait and overworld sprite. Orange Islands content is integrated into Sevii Islands maps and events rather than separate Orange maps.

### Post-game and expansions (in progress)

- **Digital League** PC terminal / Colosseum menu with five Stadium modes (`engine/link/stadium_tower.asm`, `engine/menus/link_menu.asm`, `engine/events/hidden_events/pokecenter_pc.asm`): Cleffa Cup, Petit Cup, Poke Cup, Gym Leader Castle, and Prime Cup, with 8/8/8/13/8 rounds, BP rewards, trophy bits, and the Champion Cup reward for clearing all five.
- **Sevii Islands expansion (including Orange Islands content)** is in progress. **Orange Islands content is not a separate map set: all Orange Islands locations, characters, and events are integrated into existing Sevii Islands maps, scripts, and events.** `constants/map_constants.asm` defines 246 map IDs, and `maps.asm` includes all 246 map headers. The Vermilion City sailor provides travel to One Island and Sevii town ferries return to Vermilion City; completing Celio's Ruby/Sapphire and GS Ball quest sets the Old Sea Map event and unlocks Faraway Island. The Summer Beach House is reachable from One Island and hosts the surfing minigame. The fixed Sevii roster includes 97 non-Tower trainer battles, and Orange Tower has four generic challengers plus the existing Drake boss; teams scale from One Island's SS Anne range to late-game Sevii areas. Moltres, Faraway Island/Mew, the Celio quest, Silver's Rocket Warehouse cameo, and Orange Crew trainer hooks/minigames are wired. The Berry Forest rescue, several Sevii-only stories, Pinkan and Crystal Onix events, and some optional encounters remain incomplete.
- **Spaceworld '97** assets are staged under `gfx/spaceworld_snow/`. The ROM uses dedicated Orange Crew minigame code in `engine/minigames/orange_crew_minigames.asm`; the separate staged sources under `engine/minigames/spaceworld/` are not required by the build.

## Current status

This is a work in progress, not a finished ROM. As of **December 31, 2026** (project history December 1–31, 2026):

- The 105-goal tracker in [`PokeColours_progress_105_goals.csv`](PokeColours_progress_105_goals.csv) records **93 PASS, 3 PENDING, 9 OPEN**. See [`PokeColours_Project_Summary.md`](PokeColours_Project_Summary.md) for the expansion roadmap and remaining work.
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

| File | Description | SHA-1 (`roms.sha1`) |
| --- | --- | --- |
| `pokecolours.gbc` | Standard build | `85a23a7a9d41efd0251e4436ca5a5af86dbd2e7e` |
| `pokecolours_debug.gbc` | Debug build (`-D _DEBUG`) | `2d41c4237554850cef776f307a8f76b1a59eafd2` |

Useful commands:

- `make -j$(nproc)` — parallel build.
- `make DEBUG=1` — also generate assembler debug info.
- `make clean` — remove build artifacts and generated graphics/audio intermediates.
- `make tools` — build the helper utilities in `tools/`.
- `run_bgb.sh` — WSL helper that builds and launches `bgb.exe` found under `/mnt/c`.
- `.github/workflows/build.yml` — CI builds `make` on push/PR to `main` and uploads the ROM artifact.

`roms.sha1` records checksums for the standard and debug PokeColours builds.
`make compare` remains an upstream comparison target; the recorded hashes
change whenever the local ROMs change.

## Documentation

- [**INSTALL.md**](INSTALL.md) — toolchain setup and build instructions.
- [**docs/CREDITS.md**](docs/CREDITS.md) — attributions for the base disassembly, assets, and tutorial code.
- [**docs/NOTICE**](docs/NOTICE) — licensing and rights notice.
- [**docs/bugs_and_glitches.md**](docs/bugs_and_glitches.md) — known upstream bugs and their current status in this project.
- [**docs/Sevii_Trainer_Art_Assignments.md**](docs/Sevii_Trainer_Art_Assignments.md) — complete FireRed Sevii trainer portrait/sprite assignment audit.
- [**PokeColours_Project_Summary.md**](PokeColours_Project_Summary.md) — findings, fixes, and phased expansion plan (December 2026).
- [**PokeColours_progress_105_goals.csv**](PokeColours_progress_105_goals.csv) — 105-goal implementation tracker.
- [**gfx/spaceworld_snow/README.md**](gfx/spaceworld_snow/README.md) — staged Spaceworld '97 winter/boarding assets.
- [**repo_tree_appendix.md**](repo_tree_appendix.md) — partial generated snapshot of selected tracked repository files.

## Credits and legal notice

Pokémon Colours is maintained by `reodling` and stands on the work of `pret`, Nintendo / Creatures Inc. / GAME FREAK inc., and the individual pixel artists and ROM-hacking tutorial authors listed in [**docs/CREDITS.md**](docs/CREDITS.md).

This repository does **not** declare a project-wide license; see [**docs/NOTICE**](docs/NOTICE). All Pokémon names, characters, graphics, music, and other third-party material remain the property of their respective owners.
