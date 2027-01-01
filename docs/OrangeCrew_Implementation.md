# Orange Crew in Sevii — Refined Implementation Spec

This document refines the original five-bullet Orange Crew concept for the
**PokeColours** codebase (RGBDS `pokeyellow` disassembly, 2 MiB CGB ROM).

## Design rule (inherited from `PokeColours_Project_Summary.md`)

There is no separate Orange Archipelago map set. All Orange Crew venues are
**existing, wired Sevii Islands maps** (`ONE_ISLAND`, `SUMMER_BEACH_HOUSE`,
`TWO_ISLAND`, `GAME_CORNER`, `ICEFALL_CAVE`, `FIVE_ISLAND`, `TRAINER_TOWER`).
The map-ID budget is exhausted (`NUM_MAPS=251`, `LAST_MAP=$FF`), so no new
`CAPE_BRINK`, `RESORT_GORGEOUS` or `ORANGE_TOWER` map constants
are created (TREASURE_BEACH is not a map constant: Treasure Beach is part of
the One Island overworld). Player-facing names are carried by map signage and dialogue; the
internal constant `TRAINER_TOWER` is retained for save compatibility.

## Final Crew table

| # | Crewmember | Minigame | Venue (internal map / player-facing name) | Gate to challenge | Ace |
|---|------------|----------|-------------------------------------------|-------------------|-----|
| 1 | **Cissy** | Surfing Pikachu (`SurfingClefairyMinigame`, score ≥ `$28` BCD) | `ONE_ISLAND` (overworld, incl. Treasure Beach) + `SUMMER_BEACH_HOUSE` (a house on Treasure Beach) | **Available straight away** (no badge/flag gate) | `LEVIATHORN` |
| 2 | **Rudy** | Joyful Game Corner target trial (`OrangeCrewMinigame_Rudy`, score ≥ `$60` BCD) | `GAME_CORNER` / **Joyful Game Corner**; battle at `TWO_ISLAND` **Cape Brink house** | `EVENT_SEVII_RESCUED_LOSTELLE` + `EVENT_ORANGE_MINIGAME_RUDY` | `ALAKAZAM` (Psychic) |
| 3 | **Danny** | Snowboarding run (`OrangeCrewMinigame_Danny`, score ≥ `$50` BCD) | `ICEFALL_CAVE` / **Icefall Cave** (replaces Lorelei and the removed daycare) | `EVENT_ORANGE_MINIGAME_DANNY` | `WARWULF` |
| 4 | **Luana** | Picross parlour puzzle (`OrangeCrewMinigame_Luana`, 5×5 puzzle solved) | `FIVE_ISLAND` / **Resort Gorgeous parlour** | `EVENT_ORANGE_MINIGAME_LUANA` | `CLEFABLE` / `RAPIDASH` |
| 5 | **Drake** | Orange Tower gauntlet (`OrangeCrewMinigame_Drake`, 4 escalating rounds, score ≥ `$40` BCD) | `TRAINER_TOWER` / **Orange Tower** (player-facing rename of Trainer Tower) | all four `EVENT_BEAT_ORANGE_*` + all four `EVENT_ORANGE_MINIGAME_*` | `DRAGONITE` |

### Why these placements

* **Cissy / Treasure Beach:** Treasure Beach is part of the `ONE_ISLAND`
  overworld; `SUMMER_BEACH_HOUSE` is a house on Treasure Beach, wired from
  `ONE_ISLAND` via warp `(5,11)` (like the Pokecenter interior).
  `SurfingClefairyMinigame` is the real, already-compiled surfing
  Pikachu/Clefairy minigame. It is the direct fit for
  "Surfing Pikachu at the Summer Beach House, available straight away". On exit,
  `OrangeCrewMinigame_CissyScoreCheck` mirrors `wSurfingMinigameTotalScore` into
  `wMinigameScore` and sets `EVENT_ORANGE_MINIGAME_CISSY` once the score reaches
  `$28` BCD (40 points). No new Water Gun minigame is needed.
* **Rudy / Joyful Game Corner + Cape Brink:** `TWO_ISLAND` already contains the
  `JOYFUL GAME CORNER` sign, `CAPE BRINK` sign and the cottage on the cape.
  Rudy's trainer object moves from `THREE_ISLAND` to the Cape Brink cottage on
  `TWO_ISLAND`; the Joyful Game Corner attendant on `GAME_CORNER` runs his
  target-shooting trial. `EVENT_SEVII_RESCUED_LOSTELLE` gates the challenge, so
  the Berry Forest rescue must be completed first.
* **Danny / Icefall Cave:** Lorelei was already relocated to Cerulean Gym
  (goal 087) and the daycare was removed by user decision (goal 054), leaving
  `ICEFALL_CAVE` free. Danny's trainer object and snowboarding run move here;
  his party is re-themed to Ice/Spaceworld with `WARWULF` as the ace.
* **Luana / Resort Gorgeous parlour:** `FIVE_ISLAND` carries the Resort Gorgeous
  signage. Rather than porting the unwired 1,912-line Spaceworld Picross engine
  (which needs a full separate GFX/OAM set), the parlour runs a compact 5×5
  Picross puzzle on the standard tilemap with the same score/HUD helpers.
* **Drake / Orange Tower:** `TRAINER_TOWER` is repurposed in player-facing text
  as **ORANGE TOWER** (formerly "Drake's Gym"). The 8-badge-only gate is replaced
  with the Orange Crew completion gate: all four prior Crew defeats *and* all
  four minigame clears; Drake then runs a four-round gauntlet before his battle.

## Event flags & WRAM

Five new event flags (appended to `constants/event_constants.asm`):

* `EVENT_ORANGE_MINIGAME_CISSY`
* `EVENT_ORANGE_MINIGAME_RUDY`
* `EVENT_ORANGE_MINIGAME_DANNY`
* `EVENT_ORANGE_MINIGAME_LUANA`
* `EVENT_ORANGE_MINIGAME_DRAKE`

Existing battle flags are reused: `EVENT_BEAT_ORANGE_CISSY`,
`EVENT_BEAT_ORANGE_RUDY`, `EVENT_BEAT_ORANGE_DANNY`,
`EVENT_BEAT_ORANGE_LUANA`, `EVENT_BEAT_ORANGE_DRAKE`, plus
`EVENT_SEVII_RESCUED_LOSTELLE`.

Shared score vars in `ram/wram.asm`: `wMinigameScore` (little-endian BCD),
`wMinigameHighScore`, `wSurfingMinigameHiScore`, plus seven 1-byte scratch vars
`wOrangeCrewMinigame{Pos,Coord,Dir,Timer,Hits,Shots,Frame}` carved out of the
existing `ds 20` padding (no WRAM shifts, SRAM layout unchanged).

`engine/minigames/orange_crew_minigames.asm` lives in its own ROMX section
(`"Orange Crew Minigames"` in `main.asm`, placed in ROMX bank `$48` by
`layout.link`), entered via `farcall` from map scripts.

## Play order

1. Ferry to One Island → Summer Beach House (a house on Treasure Beach) → surf with
   Pikachu/Clefairy → score ≥ 40 → talk to **Cissy** (ace `LEVIATHORN`).
2. Ferry to Two Island → Berry Forest rescue (sets
   `EVENT_SEVII_RESCUED_LOSTELLE`) → Joyful Game Corner target trial → talk to
   **Rudy** at the Cape Brink house.
3. Four Island → Icefall Cave → snowboarding run → talk to **Danny** (ace
   `WARWULF`).
4. Five Island → Resort Gorgeous parlour Picross → talk to **Luana**.
5. With all four Crew battles and trials cleared, enter Orange Tower on Two
   Island → clear Drake's gauntlet → battle **Drake**.

## Goal tracker mapping

* 068–072: Orange Crew trainer hooks & aces (updated locations).
* 073: Orange League 4-Crew gate on Drake.
* 075–079: Wired minigames (surfing, Joyful target, snowboarding, Picross,
  gauntlet).
* 076–079 score gates now backed by `EVENT_ORANGE_MINIGAME_*` flags.

## Verification

* `make clean && make -j$(nproc)` (RGBDS, zero warnings/overflows).
* `python3 audit.py --all` (T02 bank space, T05 trainer parties, T07 warps,
  T09 event flag uniqueness, T10 trainer tables, T12 minigame score wiring,
  T20 merged-map state).
* Headless boot smoke test (PyBoy, 600 frames).
