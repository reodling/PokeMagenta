# Sevii trainer art assignments and implementation

This document records the art-match audit for **all Sevii trainer battles in
`pret/pokefirered`** and the runtime roster implemented in PokeMagenta. The
source snapshot audited was
`ce6406d8c2eaf46d543c8a2606de0c3cb1951982`.

The fixed roster is the union of map-object trainer events and scripted
`trainerbattle` commands, including the Three Island biker scene and the Mt.
Ember grunts that are not marked as trainer objects. It contains **99 distinct
fixed trainer IDs in 23 map folders**. Trainer Tower has a separate dynamic
roster: **60 stored trainer records representing 48 distinct name/class
identities**; paired identities are kept as pairs. Ordinary non-battle NPCs are
out of scope.

PokeMagenta implements **99 non-Tower battles** on the merged Sevii maps
(97 existing fixed encounters plus named Gideon and Silver); four
generic Orange Tower challengers, the Orange Crew leaders, and Drake are
additional battles. The two fixed FireRed Tower psychics and the rest of the
dynamic Tower roster are not ported.

## Selection rules

1. Keep existing Yellow portraits and overworld sprites for Kanto content.
   Use those assets for Sevii roles when they are a reasonable match.
2. Use Officer Jenny for female Ranger roles where the dialogue is about
   protecting or patrolling; use the Yellow Guard sprite for male Rangers.
3. Use the Soldier portrait and Guard sprite for every Ruin Maniac except the
   single General boss, Stanly, who uses the General portrait and Hiker sprite.
4. Do not borrow the Orange Crew's custom `SPRITE_ARTIST`, `SPRITE_LADY`, or
   `SPRITE_EXPLORER` for generic FireRed painters, ladies, or rangers: those
   slots currently carry Drake, Luana, and Danny art. Use Yellow alternatives
   instead.

`Pic` names are the runtime trainer-class portrait pointers from
`data/trainers/pic_pointers_money.asm`. Spaceworld-derived portraits are
compiled and connected to their classes. Cissy uses a class-specific `CissyPic`
compiled from the same female-swimmer artwork as `SwimmerFPic`.

## Portrait and sprite key

Each FireRed class in the roster tables inherits the pairing below. For paired
classes, each named person gets the corresponding individual portrait and
sprite.

| FireRed class | Runtime portrait | Runtime overworld sprite | Matching basis |
|---|---|---|---|
| Aroma Lady, Beauty, Lady | `BeautyPic` | `SPRITE_BEAUTY` | Yellow beauty art; perfume, breeze, resort and pool dialogue fit. |
| Biker | `BikerPic` | `SPRITE_BIKER` | Exact Yellow class match. |
| Bird Keeper | `BirdKeeperPic` | `SPRITE_COOLTRAINER_M` | Yellow bird-keeper portrait; Yellow has no bird-keeper person sprite. |
| Black Belt | `BlackbeltPic` | `SPRITE_HIKER` | Yellow dojo battles already use the Hiker sprite for Black Belts. |
| Bug Catcher | `BugCatcherPic` | `SPRITE_YOUNGSTER` | Yellow bug-catcher battles use the Youngster overworld sprite. |
| Burglar | `BurglarPic` | `SPRITE_GAMBLER` | Kanto criminal portrait and closest Yellow adult-male sprite. |
| Camper | `YoungsterPic` | `SPRITE_YOUNGSTER` | Young outdoorsman; dialogue mentions camping and the outdoors. |
| Cool Couple | `CooltrainerMPic` + `CooltrainerFPic` | `SPRITE_COOLTRAINER_M` + `SPRITE_COOLTRAINER_F` | Preserve both members of each adult pair. |
| Cooltrainer M/F | `CooltrainerMPic` / `CooltrainerFPic` | `SPRITE_COOLTRAINER_M` / `SPRITE_COOLTRAINER_F` | Exact Yellow class match. |
| Crush Girl | `CooltrainerFPic` | `SPRITE_COOLTRAINER_F` | Female trainer art; dialogue explicitly mentions training and conditioning. |
| Crush Kin | `BlackbeltPic` + `CooltrainerFPic` | `SPRITE_HIKER` + `SPRITE_COOLTRAINER_F` | Older brother and younger sister; dialogue calls out their combination. |
| Cue Ball | `CueBallPic` | `SPRITE_BIKER` | Exact Yellow portrait; biker sprite is the matching Kanto person sprite. |
| Engineer | `EngineerPic` | `SPRITE_SCIENTIST` | Existing Kanto Engineer portrait; closest Yellow technical-worker sprite. |
| Fisherman | `FisherPic` | `SPRITE_FISHER` | Exact Yellow class match. |
| Gentleman | `GentlemanPic` | `SPRITE_GENTLEMAN` | Exact Yellow class match. |
| Hiker | `HikerPic` | `SPRITE_HIKER` | Exact Yellow class match. |
| Juggler | `JugglerPic` | `SPRITE_ROCKER` | Existing Yellow map convention for performers. |
| Lass | `LassPic` | `SPRITE_GIRL` | Yellow female-trainer portrait and person sprite. |
| Painter | `CooltrainerFPic` | `SPRITE_COOLTRAINER_F` | Female Yellow trainer art; dialogue identifies the painting role. Do not reuse Drake's custom Artist art. |
| Picnicker | `JrTrainerFPic` | `SPRITE_GIRL` | Kanto female trainer art; picnic/exercise dialogue. |
| Pokémon Breeder | `JrTrainerFPic` | `SPRITE_COOLTRAINER_F` | Female Kanto trainer pairing; dialogue centers on raising and ecology. |
| Pokémon Maniac | `PokemaniacPic` | `SPRITE_SUPER_NERD` | Yellow uses this sprite pairing for Poké Maniac battles. |
| Pokémon Ranger (F) | `OfficerPic` | `SPRITE_OFFICER_JENNY` | Patrol, protection, and enforcement dialogue; intentional Officer analogue. |
| Pokémon Ranger (M) | `CooltrainerMPic` | `SPRITE_GUARD` | Male Kanto portrait with the Yellow uniformed Guard sprite. |
| Psychic (F) | `PsychicPic` | `SPRITE_COOLTRAINER_F` | Yellow Psychic portrait with a gender-matched Kanto person sprite. |
| Psychic (M) | `SuperNerdPic` | `SPRITE_COOLTRAINER_M` | Gender-matched Yellow portrait/sprite where Yellow has no male Psychic class art. |
| Rocker | `RockerPic` | `SPRITE_ROCKER` | Exact Yellow class match. |
| Rocker / music fan | `RockerPic` | `SPRITE_ROCKER` | Tower dialogue is music-themed; direct Yellow match. |
| Ruin Maniac | `SoldierPic` (Stanly: `GeneralPic`) | `SPRITE_GUARD` (Stanly: `SPRITE_HIKER`) | Soldiers use the Guard sprite; the lone General boss has a distinct sprite. |
| Sailor | `SailorPic` | `SPRITE_SAILOR` | Exact Yellow class match. |
| Scientist | `ScientistPic` | `SPRITE_SCIENTIST` | Exact Yellow class match. |
| Sister & Brother | `JrTrainerFPic` + `YoungsterPic` | `SPRITE_COOLTRAINER_F` + `SPRITE_LITTLE_BOY` | Older sister and younger brother; preserve the two roles. |
| Super Nerd | `SuperNerdPic` | `SPRITE_SUPER_NERD` | Exact Yellow class match. |
| Swimmer (M) | `SwimmerPic` | `SPRITE_SWIMMER` | Yellow swimmer portrait and sprite. |
| Swimmer (F) | `SwimmerFPic` | `SPRITE_SWIMMER_F` | Compiled Spaceworld-derived female-swimmer portrait and sprite. |
| Tamer | `TamerPic` | `SPRITE_ROCKER` | Existing Yellow Tamer portrait and map-sprite convention. |
| Team Rocket Grunt | `RocketPic` | `SPRITE_ROCKET` | Exact Yellow Rocket pairing; preserves Kanto art. |
| Team Rocket Admin (F/M) | `AdminFPic` / `AdminMPic` | `SPRITE_ROCKET` | Compiled role-specific portraits; keep the Yellow Rocket sprite. |
| Tuber | `JrTrainerFPic` | `SPRITE_LITTLE_GIRL` | Child swimmer; FireRed dialogue mentions a float ring and a parent. |
| Twins | `JrTrainerFPic` for both | `SPRITE_LITTLE_GIRL` for both | Yellow child sprites and matching young female portraits. |
| Young Couple | `JrTrainerMPic` + `JrTrainerFPic` | `SPRITE_COOLTRAINER_M` + `SPRITE_COOLTRAINER_F` | Younger pair; dialogue is explicitly about partnering. |
| Youngster | `YoungsterPic` | `SPRITE_YOUNGSTER` | Exact Yellow class match. |

The Ruin Maniac assignments are based on dialogue and site role. Only Stanly
is the General boss; all other Ruin Maniacs are Soldiers:

| Trainer | PokeMagenta class and sprite | Dialogue/site cue |
|---|---|---|
| Lawson | Soldier / `SPRITE_GUARD` | Lost Cave; surprised by ghosts in the supposed ancient ruin. |
| Brandon | Soldier / `SPRITE_GUARD` | Tanoby Ruins; directly investigates the stone chamber. |
| Benjamin | Soldier / `SPRITE_GUARD` | Tanoby Ruins; watches the chamber associated with a sleeping mystic Pokémon. |
| Layton | Soldier / `SPRITE_GUARD` | Pattern Bush; notices something unusual about the surrounding area. |
| Foster | Soldier / `SPRITE_GUARD` | Ruin Valley; questions the visitor's reason for coming to the ruins. |
| Larry | Soldier / `SPRITE_GUARD` | Ruin Valley; investigates the island's mysterious stones. |
| Stanly | General boss / `SPRITE_HIKER` | Ruin Valley; talks about unresolved secrets. |

## Runtime roster and progression

Most fixed Sevii challengers use generic class-style names and shared battle
dialogue. The named exceptions include Gideon, Silver, Rocket Admins Ariana
and Archer, the Orange Crew, and Drake. Silver uses his dedicated trainer
portrait; Gideon and the Admins use their Scientist/Admin portraits. Teams use
the matching Yellow class portraits/sprites or the compiled Spaceworld-derived
assets above, and selected teams include Spaceworld-derived Pokémon.

| Area / progression | Party levels | Implementation notes |
|---|---:|---|
| One Island and Kindle Road | 20–21 | SS Anne-range challengers. |
| Mt. Ember exterior | 29; Rocket guards 50 | Keep the lower route moderate and the later Rocket post high-level. |
| Three Island and Icefall Cave | 29–34 | Mid-game challengers and cave Rocket. |
| Five Island resort and Lost Cave | 34–37 | Resort trainers and Lost Cave encounters. |
| Rocket Warehouse | 39–40 | Grunts, Scientist, and Admin classes. |
| Water Labyrinth, Outcast Island, Pattern Bush | 43–44 | Later island exploration. |
| Ruin Valley, Water Path, Sevault Canyon, Tanoby Ruins | 48 | Late-game teams; Stanly's General team is level 52. |
| Orange Tower | 54; Drake 65 | Four generic challengers precede the existing Drake boss. |

## Fixed Sevii battles

Names in each row are FireRed trainer identities; each inherits the pairing
for the class in parentheses from the key above. Dialogue clues are
paraphrased from the trainer's pre-battle text.

| FireRed map area | Trainers and classes | Dialogue clues used |
|---|---|---|
| One Island — Kindle Road | Hugh, Shea (Black Belt); Bryce (Camper); Sharon, Tanya (Crush Girl); Mik & Kia (Crush Kin); Tommy (Fisherman); Claire (Picnicker); Abigail, Maria (Swimmer F); Finn, Garrett (Swimmer M) | Training, outdoor food, fishing, picnic exercise, sunburn, swimming, and the view of Mt. Ember. |
| One Island — Treasure Beach | Amara (Swimmer F) | Relaxes with the waves. |
| Mt. Ember — Exterior | Jocelyn (Crush Girl); Beth (Pokémon Ranger F); Logan (Pokémon Ranger M); Rocket Grunts 43–44 | Training and volcano/cave knowledge; the grunts are startled during the encounter. |
| Three Island — town | Biker Goons 1–3; Paxton (Cue Ball) | The goons are driven off; Paxton agrees to leave the island. |
| Three Island — Bond Bridge | Nikki, Violet (Aroma Lady); Tisha (Swimmer F); Alexis, Amira (Tuber); Joy & Meg (Twins) | Sea air, swimming, float-ring childhood, and favorite Pokémon. |
| Four Island — Icefall Cave back | Rocket Grunt 45 | Team Rocket reacts to the interruption. |
| Five Island — Lost Cave | Lawson (Ruin Maniac); Laura (Psychic F); Selphy (Lady) | Ancient ruins/ghosts, mysterious power, and Selphy's concern about being harmed. |
| Five Island — Meadow | Rocket Grunts 49–51 | Off-limits area and Warehouse security. |
| Five Island — Memorial Pillar | Milo, Chaz, Harold (Bird Keeper) | The Bird Brothers describe the beak, wings, and down. |
| Five Island — Resort Gorgeous | Gillian, Jacki (Lady); Celina, Daisy, Rayna (Painter); Toby (Swimmer M); Destin (Youngster) | Resort/pool plans, painting and composition, marine life, and running. |
| Five Island — Rocket Warehouse | Gideon (Scientist); Ariana (Admin F), Archer (Admin M); Rocket Grunts 42, 47, 48; Silver (post-clear battle) | Sapphire sale, loyalty to Giovanni, and the warehouse operation. |
| Five Island — Water Labyrinth | Alize (Pokémon Breeder) | Raising Pokémon in a suitable environment. |
| Six Island — Green Path | Jaclyn (Psychic F) | Mistakenly teleports while envisioning home. |
| Six Island — Outcast Island | Tylor (Fisherman); Ava & Geb (Sister & Brother); Nicole (Swimmer F); Mymo (Swimmer M); Rocket Grunt 46 | Fishing, sibling teamwork, swimming, and frustration at finding no rare Pokémon. |
| Six Island — Pattern Bush | Garret, Jonah, Vance (Bug Catcher); Riley (Camper); Dalia, Joana (Lass); Marcy (Picnicker); Allison, Bethany (Pokémon Breeder); Layton (Ruin Maniac); Cordell, Nash (Youngster) | Local Bug Pokémon, camping, fresh air, ecology/raising Pokémon, and the ground's unusual patterns. |
| Six Island — Ruin Valley | Daryl (Hiker); Hector (Pokémon Maniac); Foster, Larry, Stanly (Ruin Maniac) | High ground, familiarity with the land, hidden secrets, and mysterious stones. |
| Six Island — Water Path | Rose (Aroma Lady); Earl (Hiker); Edward (Juggler); Denise (Swimmer F); Samir (Swimmer M); Miu & Mia (Twins) | Breeze, mountain directions, secret practice, swimming, and playful twins. |
| Seven Island — Sevault Canyon | Leroy (Cooltrainer M); Michelle (Cooltrainer F); Lex & Nya (Cool Couple); Cyndy (Crush Girl); Jackson (Pokémon Ranger M); Katelyn (Pokémon Ranger F); Evan (Tamer) | Strength/education, partnership, conditioning, environmental protection, and Pokémon skill. |
| Seven Island — Sevault Canyon entrance | Miah (Aroma Lady); Mason (Juggler); Madeline (Pokémon Ranger F); Nicolas (Pokémon Ranger M); Eve & Jon (Young Couple) | Effort, fan-club performance, Pokémon protection, patrol, and teamwork. |
| Seven Island — Tanoby Ruins | Clifford (Gentleman); Edna (Painter); Benjamin, Brandon (Ruin Maniac) | A lesson and painting at the chamber; questions about the stone chamber and its legend. |
| Seven Island — Trainer Tower (fixed battles) | Dario (Psychic M); Rodette (Psychic F) | Sensing an approach and sleeping, unusual Pokémon. |

## FireRed Trainer Tower dynamic opponents (reference roster)

These names come from FireRed's separate challenge data, not map object
events. The roster below is retained as source-reference material, not as an
implementation target. PokeMagenta selects only the Hiker, Psychic, Black Belt,
and Scientist classes for its four generic Orange Tower challengers; their
runtime dialogue does not display entrant names.

| Facility class | Entrant name(s) | Easy Chat speech cue |
|---|---|---|
| Aroma Lady | Natalia | Sweet Scent and whether the opponent likes it. |
| Beauty | Maura | Group-leader boast. |
| Biker | Ernest, Jordy | Teasing and toughness. |
| Black Belt | Nicolas | A challenge about where the opponent will stop. |
| Bug Catcher | Brandon | Poison and bug-themed battle talk. |
| Burglar | Jac | Identifies as a thief and asks for something. |
| Camper | Joey | Describes his Pokémon as scary and strong. |
| Cool Couple | Geb & Megan; Isac & Mag; Jos & Anne; Nia & Carl | Paired strategies, an opponent/foe, and partner banter. |
| Cooltrainer F | Allyson, Kathleen | Confidence about not losing. |
| Cooltrainer M | Albert | Wants an exciting battle. |
| Crush Girl | Rebecca | Determined to win. |
| Crush Kin | Jo & Haley; Ric & Rene | Paired strategy and sibling confidence. |
| Cue Ball | Gabriel | Boisterous challenge. |
| Engineer | Camden, Flint | Singing/electric-power wordplay and an eccentric title. |
| Fisherman | Kaden | Fishing and fashion. |
| Gentleman | Emanuel | Asks whether the opponent is skilled. |
| Hiker | Mike | Pokémon full of power. |
| Juggler | Jarrett | An Explosion-themed party. |
| Lady | Charlotte | Introduces herself as a Pokémon Lady. |
| Lass | Mikaela | Claims to be the number-one trainer. |
| Picnicker | Camryn | Invites a battle and promises not to lose. |
| Pokémon Breeder | Lily | Wants something involving Return. |
| Pokémon Ranger F | Chelsea | Says the green world is important. |
| Pokémon Ranger M | Trenton | Protect and the green world. |
| Psychic F | Mily | Pokémon power and Superpower. |
| Psychic M | Lorenzo | Says the power is complete. |
| Rocker | Ben | Singing about electric power. |
| Sailor | Alberto, Brennan | Immediate action and taking things easy. |
| Scientist | Zackery | Singing about electric power. |
| Sister & Brother | Axe & Ren; Kat & Kipp | Sibling teamwork, cold, and Swift Swim. |
| Super Nerd | Owen | Thunder Wave and Wrap. |
| Swimmer F | Shania | A Pokémon heroine. |
| Swimmer M | Braden | Happy with his toughness. |
| Tuber | Priscilla | Introduces herself as a Pokémon girl. |
| Twins | Jen & Kira; Lisa & Leah | Twin teamwork and determination. |
| Young Couple | Emy & Alek; Kati & Geb | Lovey-dovey partner talk. |
| Youngster | Cole | A taunt about not getting away. |

## Readiness and source notes

- Female-swimmer, General, and Rocket Admin portraits are compiled and linked
  to trainer classes. Female-swimmer artwork is also used for Cissy.
- One Island has a dedicated overworld sprite set for its Sailor, Super Nerd,
  and female-swimmer objects; Kanto Yellow sprite sets remain unchanged.
- All Ruin Maniacs except Stanly use the Soldier portrait and Guard sprite.
  Stanly is the only General boss and uses the General portrait with Hiker art.
- The existing Kanto Officer and Soldier battles are intentional exceptions;
  Officer uses Officer Jenny, while Soldier uses Guard.
- Source files audited in FireRed: `data/maps/*/map.json`, map-local
  `scripts.inc` and `text.inc`, shared `data/scripts/trainers.inc`,
  `src/trainer_tower_sets.c`, and `data/scripts/trainer_tower.inc`.
