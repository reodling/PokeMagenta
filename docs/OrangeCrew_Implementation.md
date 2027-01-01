# Orange Crew in Sevii — Refined Implementation Spec

This document refines the original five-bullet Orange Crew concept for the
**PokeColours** codebase (RGBDS `pokeyellow` disassembly, 2 MiB CGB ROM).

## Design rule (inherited from `PokeColours_Project_Summary.md`)

There is no separate Orange Archipelago map set. All Orange Crew venues are
**existing, wired Sevii Islands maps** (`ONE_ISLAND`, `SUMMER_BEACH_HOUSE`,
`TWO_ISLAND`, `ICEFALL_CAVE`, `FIVE_ISLAND`, `ORANGE_TOWER`).
The available map-ID budget is controlled by `NUM_MAPS=246` (`LAST_MAP=$FF`), so no new
`CAPE_BRINK`, `RESORT_GORGEOUS` or `ORANGE_TOWER` map constants
are created (TREASURE_BEACH is not a map constant: Treasure Beach is part of
the One Island overworld). Player-facing names are carried by map signage and dialogue; the
internal constant `ORANGE_TOWER` is used; `TRAINER_TOWER` remains as a save-compatible alias.

## Final Crew table

| # | Crewmember | Minigame | Venue (internal map / player-facing name) | Gate to challenge | Ace |
|---|------------|----------|-------------------------------------------|-------------------|-----|
| 1 | **Cissy** | Surfing Pikachu (`SurfingClefairyMinigame`, score ≥ `$28` BCD) | `ONE_ISLAND` (overworld, incl. Treasure Beach) + `SUMMER_BEACH_HOUSE` (a house on Treasure Beach) | **Available straight away** (no badge/flag gate) | `LEVIATHORN` |
| 2 | **Rudy** | Joyful Game Corner Spaceworld card-matching trial (`OrangeCrewMinigame_Rudy`, match all 4 pairs) | `TWO_ISLAND` / **Joyful Game Corner** | `EVENT_SEVII_RESCUED_LOSTELLE` + `EVENT_ORANGE_MINIGAME_RUDY` | `ALAKAZAM` (Psychic) |
| 3 | **Danny** | Snowboarding run (`OrangeCrewMinigame_Danny`, score ≥ `$50` BCD) | `ICEFALL_CAVE` / **Icefall Cave** (replaces Lorelei and the removed daycare) | `EVENT_ORANGE_MINIGAME_DANNY` | `WARWULF` |
| 4 | **Luana** | Picross parlour puzzle (`OrangeCrewMinigame_Luana`, 5×5 puzzle solved) | `FIVE_ISLAND` / **Resort Gorgeous parlour** | `EVENT_ORANGE_MINIGAME_LUANA` | `CLEFABLE` / `RAPIDASH` |
| 5 | **Drake** | Orange Tower gauntlet (`OrangeCrewMinigame_Drake`, 4 escalating rounds, score ≥ `$40` BCD) | `ORANGE_TOWER` / **Orange Tower** | all four `EVENT_BEAT_ORANGE_*` + all four `EVENT_ORANGE_MINIGAME_*` | `DRAGONITE` |

Each Crewmember's battle party includes at least one Spaceworld Pokémon:
Cissy (`LEVIATHORN`), Danny (`FROSTWULF` and `WARWULF`), Rudy (`RAITORA`),
Luana (`MDAME`), and Drake (`WARWULF`).

### Crew portraits and overworld sprites

The crew portraits and overworld assignments were checked against
`pret/pokegold-spaceworld` at commit `61a5471`. The four named character
portraits and their paired overworld sheets match that source:

| Crewmember | Battle portrait | Overworld sprite | Assignment |
|------------|-----------------|------------------|------------|
| **Cissy** | `cissy.png` / Swimmer F portrait (`swimmer_f.png`) | `swimmer_f.png` / `SPRITE_SWIMMER_F` | Water-leader presentation |
| **Danny** | `danny.png` / Spaceworld Tsukushi | `danny.png` / Spaceworld Tsukushi (`DannySprite`, `SPRITE_EXPLORER`) | Outdoors/expedition theme |
| **Rudy** | `rudy.png` / Spaceworld Enoki | `rudy.png` / Spaceworld Enoki (`RudySprite`, `SPRITE_ACE`) | Ace-style leader |
| **Luana** | `luana.png` / Spaceworld Mikan | `luana.png` / Spaceworld Mikan (`LuanaSprite`, `SPRITE_LADY`) | Resort host |
| **Drake** | `drake.png` / Spaceworld Hayato | `drake.png` / Spaceworld Hayato (`DrakeSprite`, `SPRITE_ARTIST`) | Mature captain |

The portraits and overworld sheets now use Orange Crew names under
`gfx/trainers/` and `gfx/sprites/`, respectively, and compile through the
normal graphics rules.

Spaceworld character art is assigned to Sevii/Orange Crew trainers. No existing
Kanto Yellow assets are replaced. The new Soldier trainer is an
intentional exception and uses the Spaceworld Soldier portrait with the Yellow
Guard overworld sprite (pret has no Soldier overworld sheet). The Power Plant
Officer uses the existing `SPRITE_OFFICER_JENNY`, matching Cerulean Gym, and
keeps the Yellow Officer battle portrait. The Power Plant Rocker and Engineer
also retain their Yellow sprites and portraits.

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
  `TWO_ISLAND`; the Joyful Game Corner attendant on `TWO_ISLAND` runs his
  Spaceworld card-matching trial. `EVENT_SEVII_RESCUED_LOSTELLE` gates the challenge, so
  the Berry Forest rescue must be completed first.
* **Danny / Icefall Cave:** Lorelei was already relocated to Cerulean Gym
  (goal 087) and the daycare was removed by user decision (goal 054), leaving
  `ICEFALL_CAVE` free. Danny's trainer object and snowboarding run move here;
  his party is re-themed to Ice/Spaceworld with `WARWULF` as the ace.
* **Luana / Resort Gorgeous parlour:** `FIVE_ISLAND` carries the Resort Gorgeous
  signage. Rather than porting the unwired 1,912-line Spaceworld Picross engine
  (which needs a full separate GFX/OAM set), the parlour runs a compact 5×5
  Picross puzzle on the standard tilemap with the same score/HUD helpers.
* **Drake / Orange Tower:** `ORANGE_TOWER` is repurposed as Drake's final challenge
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
   `EVENT_SEVII_RESCUED_LOSTELLE`) → Joyful Game Corner Spaceworld card match → talk to
   **Rudy** at the Cape Brink house.
3. Four Island → Icefall Cave → snowboarding run → talk to **Danny** (ace
   `WARWULF`).
4. Five Island → Resort Gorgeous parlour Picross → talk to **Luana**.
5. With all four Crew battles and trials cleared, enter Orange Tower on Two
   Island → clear Drake's gauntlet → battle **Drake**.

## Goal tracker mapping

* 068–072: Orange Crew trainer hooks & aces (updated locations).
* 073: Orange League 4-Crew gate on Drake.
* 075–079: Wired minigames (surfing, Joyful Spaceworld cards, snowboarding, Picross,
  gauntlet).
* 076–079 score gates now backed by `EVENT_ORANGE_MINIGAME_*` flags.

## Verification

* `make clean && make -j$(nproc)` (RGBDS, zero warnings/overflows).
* `python3 audit.py --all` (T02 bank space, T05 trainer parties, T07 warps,
  T09 event flag uniqueness, T10 trainer tables, T12 minigame score wiring,
  T20 merged-map state).
* Headless boot smoke test (PyBoy, 600 frames).
