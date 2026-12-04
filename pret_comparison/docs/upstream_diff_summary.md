# Upstream Pret Comparison Summary

## 1. vs. pret/pokeyellow Diff Stats

```text
.github/checkdiff.sh                               |    0
 .gitignore                                         |   35 +-
 CREDITS.md                                         |   31 +
 Makefile                                           |   53 +-
 NOTICE                                             |    5 +
 __pycache__/_fr.cpython-314.pyc                    |  Bin 0 -> 2278 bytes
 __pycache__/_npc.cpython-314.pyc                   |  Bin 0 -> 2287 bytes
 _fr.py                                             |   30 +
 audio.asm                                          |    2 +
 audio/headers/musicheaders4.asm                    |    8 +-
 audio/music/surfingpikachu.asm                     |    6 +-
 audio/music/unusedsong.asm                         |  168 ++-
 audio/pikachu_cries.asm                            |   26 +-
 audio/pikachu_cries/pikachu_cry_1.pcm              |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_1.wav              |  Bin 18668 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_10.pcm             |  Bin 0 -> 4952 bytes
 audio/pikachu_cries/pikachu_cry_10.wav             |  Bin 65580 -> 39654 bytes
 audio/pikachu_cries/pikachu_cry_11.pcm             |  Bin 0 -> 1930 bytes
 audio/pikachu_cries/pikachu_cry_11.wav             |  Bin 14636 -> 15478 bytes
 audio/pikachu_cries/pikachu_cry_12.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_12.wav             |  Bin 27692 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_13.pcm             |  Bin 0 -> 4123 bytes
 audio/pikachu_cries/pikachu_cry_13.wav             |  Bin 39980 -> 33026 bytes
 audio/pikachu_cries/pikachu_cry_14.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_14.wav             |  Bin 50412 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_15.pcm             |  Bin 0 -> 4038 bytes
 audio/pikachu_cries/pikachu_cry_15.wav             |  Bin 42028 -> 32344 bytes
 audio/pikachu_cries/pikachu_cry_16.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_16.wav             |  Bin 42220 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_17.pcm             |  Bin 0 -> 2754 bytes
 audio/pikachu_cries/pikachu_cry_17.wav             |  Bin 17196 -> 22070 bytes
 audio/pikachu_cries/pikachu_cry_18.pcm             |  Bin 0 -> 4108 bytes
 audio/pikachu_cries/pikachu_cry_18.wav             |  Bin 30828 -> 32904 bytes
 audio/pikachu_cries/pikachu_cry_19.pcm             |  Bin 0 -> 6319 bytes
 audio/pikachu_cries/pikachu_cry_19.wav             |  Bin 45484 -> 50590 bytes
 audio/pikachu_cries/pikachu_cry_2.pcm              |  Bin 0 -> 2774 bytes
 audio/pikachu_cries/pikachu_cry_2.wav              |  Bin 13868 -> 22234 bytes
 audio/pikachu_cries/pikachu_cry_20.pcm             |  Bin 0 -> 6528 bytes
 audio/pikachu_cries/pikachu_cry_20.wav             |  Bin 65580 -> 52276 bytes
 audio/pikachu_cries/pikachu_cry_21.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_21.wav             |  Bin 65548 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_22.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_22.wav             |  Bin 51500 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_23.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_23.wav             |  Bin 30444 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_24.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_24.wav             |  Bin 57708 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_25.pcm             |  Bin 0 -> 2178 bytes
 audio/pikachu_cries/pikachu_cry_25.wav             |  Bin 29164 -> 17466 bytes
 audio/pikachu_cries/pikachu_cry_26.pcm             |  Bin 0 -> 3235 bytes
 audio/pikachu_cries/pikachu_cry_26.wav             |  Bin 27884 -> 25920 bytes
 audio/pikachu_cries/pikachu_cry_27.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_27.wav             |  Bin 23276 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_28.pcm             |  Bin 0 -> 4952 bytes
 audio/pikachu_cries/pikachu_cry_28.wav             |  Bin 37484 -> 39654 bytes
 audio/pikachu_cries/pikachu_cry_29.pcm             |  Bin 0 -> 2478 bytes
 audio/pikachu_cries/pikachu_cry_29.wav             |  Bin 24940 -> 19868 bytes
 audio/pikachu_cries/pikachu_cry_3.pcm              |  Bin 0 -> 1930 bytes
 audio/pikachu_cries/pikachu_cry_3.wav              |  Bin 20652 -> 15478 bytes
 audio/pikachu_cries/pikachu_cry_30.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_30.wav             |  Bin 9644 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_31.pcm             |  Bin 0 -> 1879 bytes
 audio/pikachu_cries/pikachu_cry_31.wav             |  Bin 15404 -> 15076 bytes
 audio/pikachu_cries/pikachu_cry_32.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_32.wav             |  Bin 11372 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_33.pcm             |  Bin 0 -> 1676 bytes
 audio/pikachu_cries/pikachu_cry_33.wav             |  Bin 26028 -> 13450 bytes
 audio/pikachu_cries/pikachu_cry_34.pcm             |  Bin 0 -> 4754 bytes
 audio/pikachu_cries/pikachu_cry_34.wav             |  Bin 43116 -> 38074 bytes
 audio/pikachu_cries/pikachu_cry_35.pcm             |  Bin 0 -> 2314 bytes
 audio/pikachu_cries/pikachu_cry_35.wav             |  Bin 37228 -> 18552 bytes
 audio/pikachu_cries/pikachu_cry_36.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_36.wav             |  Bin 57132 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_37.pcm             |  Bin 0 -> 4739 bytes
 audio/pikachu_cries/pikachu_cry_37.wav             |  Bin 28652 -> 37954 bytes
 audio/pikachu_cries/pikachu_cry_38.pcm             |  Bin 0 -> 2719 bytes
 audio/pikachu_cries/pikachu_cry_38.wav             |  Bin 25452 -> 21790 bytes
 audio/pikachu_cries/pikachu_cry_39.pcm             |  Bin 0 -> 3839 bytes
 audio/pikachu_cries/pikachu_cry_39.wav             |  Bin 35948 -> 30750 bytes
 audio/pikachu_cries/pikachu_cry_4.pcm              |  Bin 0 -> 4123 bytes
 audio/pikachu_cries/pikachu_cry_4.wav              |  Bin 32748 -> 33026 bytes
 audio/pikachu_cries/pikachu_cry_40.pcm             |  Bin 0 -> 2737 bytes
 audio/pikachu_cries/pikachu_cry_40.wav             |  Bin 30892 -> 21936 bytes
 audio/pikachu_cries/pikachu_cry_41.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_41.wav             |  Bin 49388 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_42.pcm             |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_42.wav             |  Bin 44076 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_5.pcm              |  Bin 0 -> 4356 bytes
 audio/pikachu_cries/pikachu_cry_5.wav              |  Bin 33324 -> 34886 bytes
 audio/pikachu_cries/pikachu_cry_6.pcm              |  Bin 0 -> 6258 bytes
 audio/pikachu_cries/pikachu_cry_6.wav              |  Bin 37036 -> 50102 bytes
 audio/pikachu_cries/pikachu_cry_7.pcm              |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_7.wav              |  Bin 28012 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_8.pcm              |  Bin 0 -> 2725 bytes
 audio/pikachu_cries/pikachu_cry_8.wav              |  Bin 34412 -> 21840 bytes
 audio/pikachu_cries/pikachu_cry_9.pcm              |  Bin 0 -> 3975 bytes
 audio/pikachu_cries/pikachu_cry_9.wav              |  Bin 27180 -> 31838 bytes
 audio/pikachu_cries_pointers.asm                   |    2 +-
 audio/pikachu_pcm.asm                              |    4 +-
 audio/play_battle_music.asm                        |   25 +-
 constants/battle_constants.asm                     |    2 +-
 constants/charmap.asm                              |    5 +-
 constants/credits_constants.asm                    |    2 +-
 constants/event_constants.asm                      |   31 +-
 constants/item_constants.asm                       |   18 +-
 constants/map_constants.asm                        |   55 +-
 constants/map_object_constants.asm                 |    2 +-
 constants/menu_constants.asm                       |    2 +-
 constants/move_constants.asm                       |    3 +-
 constants/move_effect_constants.asm                |    1 +
 constants/music_constants.asm                      |    5 +-
 constants/palette_constants.asm                    |    7 +-
 constants/pikachu_emotion_constants.asm            |  120 +--
 constants/player_constants.asm                     |   20 +-
 constants/pokedex_constants.asm                    |   23 +
 constants/pokemon_constants.asm                    |   26 +-
 constants/ram_constants.asm                        |   16 +-
 constants/sprite_anim_constants.asm                |   60 +-
 constants/sprite_constants.asm                     |   10 +-
 constants/text_constants.asm                       |    2 +-
 constants/tileset_constants.asm                    |    1 +
 constants/toggle_constants.asm                     |    4 +-
 constants/trainer_constants.asm                    |   10 +-
 constants/type_constants.asm                       |    6 +-
 data/cgb/bg_map_attributes.asm                     |    4 +-
 data/credits/credits_order.asm                     |    2 +-
 data/credits/credits_text.asm                      |    4 +-
 data/events/bench_guys.asm                         |    2 +-
 data/events/hidden_events.asm                      |  116 ++-
 data/events/hidden_item_coords.asm                 |    1 -
 data/items/key_items.asm                           |    8 +-
 data/items/marts.asm                               |    6 +-
 data/items/names.asm                               |    8 +-
 data/items/prices.asm                              |   10 +-
 data/items/tm_prices.asm                           |    2 +
 data/items/use_party.asm                           |    2 +
 data/maps/.sprite_sets.asm.kate-swp                |  Bin 0 -> 1136 bytes
 data/maps/badge_maps.asm                           |    6 +-
 data/maps/bit_5_maps.asm                           |    2 +-
 data/maps/headers/BondBridge.asm                   |    2 +
 data/maps/headers/CapeBrink.asm                    |    2 +
 data/maps/headers/CeladonPokecenter.asm            |    2 +-
 data/maps/headers/CeruleanPokecenter.asm           |    2 +-
 data/maps/headers/CinnabarPokecenter.asm           |    2 +-
 data/maps/headers/DottedHole.asm                   |    2 +
 data/maps/headers/FarawayIslandExterior.asm        |    2 +
 data/maps/headers/FarawayIslandInterior.asm        |    2 +
 data/maps/headers/FiveIsland.asm                   |    3 +
 data/maps/headers/FiveIsleMeadow.asm               |    2 +
 data/maps/headers/FourIsland.asm                   |    2 +
 data/maps/headers/FourIslandHouse.asm              |    2 +
 data/maps/headers/FuchsiaPokecenter.asm            |    2 +-
 data/maps/headers/IcefallCave.asm                  |    2 +
 data/maps/headers/KindleRoad.asm                   |    2 +
 data/maps/headers/LavenderPokecenter.asm           |    2 +-
 data/maps/headers/LoreleisRoom.asm                 |    2 -
 data/maps/headers/LostCave.asm                     |    2 +
 data/maps/headers/MistysRoom.asm                   |    2 +
 data/maps/headers/MtEmberExterior.asm              |    2 +
 data/maps/headers/MtEmberInterior.asm              |    2 +
 data/maps/headers/MtMoonPokecenter.asm             |    2 +-
 data/maps/headers/OneIsland.asm                    |    3 +
 data/maps/headers/OneIslandPC.asm                  |    2 +
 data/maps/headers/PewterPokecenter.asm             |    2 +-
 data/maps/headers/RockTunnelPokecenter.asm         |    2 +-
 data/maps/headers/RocketWarehouse.asm              |    2 +
 data/maps/headers/SaffronPokecenter.asm            |    2 +-
 data/maps/headers/SevaultCanyon.asm                |    2 +
 data/maps/headers/SevenIsland.asm                  |    2 +
 data/maps/headers/SeviiMart.asm                    |    2 +
 data/maps/headers/SeviiPokecenter.asm              |    2 +
 data/maps/headers/SixIsland.asm                    |    3 +
 data/maps/headers/TanobyRuins.asm                  |    2 +
 data/maps/headers/ThreeIsland.asm                  |    3 +
 data/maps/headers/TwoIsland.asm                    |    3 +
 data/maps/headers/TwoIslandHouse.asm               |    2 +
 data/maps/headers/VermilionPokecenter.asm          |    2 +-
 data/maps/headers/ViridianPokecenter.asm           |    2 +-
 data/maps/headers/WaterPath.asm                    |    2 +
 data/maps/map_header_banks.asm                     |   51 +-
 data/maps/map_header_pointers.asm                  |   51 +-
 data/maps/objects/.BluesHouse.asm.kate-swp         |  Bin 0 -> 200 bytes
 data/maps/objects/.CeruleanCity.asm.kate-swp       |  Bin 0 -> 139 bytes
 data/maps/objects/.ChampionsRoom.asm.kate-swp      |  Bin 0 -> 139 bytes
 data/maps/objects/.OaksLab.asm.kate-swp            |  Bin 0 -> 139 bytes
 data/maps/objects/.PokemonTower2F.asm.kate-swp     |  Bin 0 -> 170 bytes
 data/maps/objects/.Route22.asm.kate-swp            |  Bin 0 -> 249 bytes
 data/maps/objects/.SSAnne2F.asm.kate-swp           |  Bin 0 -> 139 bytes
 data/maps/objects/.SilphCo7F.asm.kate-swp          |  Bin 0 -> 170 bytes
 data/maps/objects/BondBridge.asm                   |   16 +
 data/maps/objects/BrunosRoom.asm                   |    4 +-
 data/maps/objects/CapeBrink.asm                    |   14 +
 data/maps/objects/CeladonPokecenter.asm            |    6 +-
 data/maps/objects/CeruleanGym.asm                  |   10 +-
 data/maps/objects/CeruleanPokecenter.asm           |    6 +-
 data/maps/objects/CinnabarPokecenter.asm           |    8 +-
 data/maps/objects/Colosseum.asm                    |   10 +-
 data/maps/objects/DottedHole.asm                   |   17 +
 data/maps/objects/FarawayIslandExterior.asm        |   15 +
 data/maps/objects/FarawayIslandInterior.asm        |   17 +
 data/maps/objects/FiveIsland.asm                   |   16 +
 data/maps/objects/FiveIsleMeadow.asm               |   17 +
 data/maps/objects/FourIsland.asm                   |   19 +
 data/maps/objects/FourIslandHouse.asm              |   17 +
 data/maps/objects/FuchsiaPokecenter.asm            |    8 +-
 data/maps/objects/IcefallCave.asm                  |   17 +
 data/maps/objects/IndigoPlateauLobby.asm           |   10 +-
 data/maps/objects/KindleRoad.asm                   |   16 +
 data/maps/objects/LavenderPokecenter.asm           |    8 +-
 data/maps/objects/LostCave.asm                     |   17 +
 .../objects/{LoreleisRoom.asm => MistysRoom.asm}   |    9 +-
 data/maps/objects/MtEmberExterior.asm              |   17 +
 data/maps/objects/MtEmberInterior.asm              |   17 +
 data/maps/objects/MtMoonPokecenter.asm             |   10 +-
 data/maps/objects/OneIsland.asm                    |   19 +
 data/maps/objects/OneIslandPC.asm                  |   18 +
 data/maps/objects/PewterPokecenter.asm             |    6 +-
 data/maps/objects/PowerPlant.asm                   |    2 +
 data/maps/objects/RockTunnelPokecenter.asm         |    6 +-
 data/maps/objects/RocketWarehouse.asm              |   19 +
 data/maps/objects/Route5Gate.asm                   |    2 +
 data/maps/objects/SaffronPokecenter.asm            |    8 +-
 data/maps/objects/SevaultCanyon.asm                |   16 +
 data/maps/objects/SevenIsland.asm                  |   16 +
 data/maps/objects/SeviiMart.asm                    |   16 +
 data/maps/objects/SeviiPokecenter.asm              |   16 +
 data/maps/objects/SilphCoElevator.asm              |    4 +-
 data/maps/objects/SixIsland.asm                    |   16 +
 data/maps/objects/TanobyRuins.asm                  |   17 +
 data/maps/objects/ThreeIsland.asm                  |   18 +
 data/maps/objects/TradeCenter.asm                  |    2 +-
 data/maps/objects/TwoIsland.asm                    |   17 +
 data/maps/objects/TwoIslandHouse.asm               |   17 +
 data/maps/objects/VermilionGym.asm                 |    2 +-
 data/maps/objects/VermilionPokecenter.asm          |    8 +-
 data/maps/objects/ViridianPokecenter.asm           |    6 +-
 data/maps/objects/WaterPath.asm                    |   16 +
 data/maps/songs.asm                                |   51 +-
 data/maps/sprite_sets.asm                          |   27 +-
 data/maps/toggleable_objects.asm                   |    2 +-
 data/moves/animations.asm                          |    2 +
 data/moves/effects_pointers.asm                    |    1 +
 data/moves/grammar.asm                             |   78 --
 data/moves/moves.asm                               |  113 +-
 data/moves/names.asm                               |    1 +
 data/moves/sfx.asm                                 |    1 +
 data/pikachu/pikachu_emotions.asm                  |  112 +-
 data/pikachu/pikachu_pic_animation.asm             |  248 ++---
 data/player/names.asm                              |   11 +-
 data/player/names_list.asm                         |   12 +-
 data/pokemon/base_stats.asm                        |   22 +
 data/pokemon/base_stats/aerodactyl.asm             |    4 +-
 data/pokemon/base_stats/animon.asm                 |   20 +
 data/pokemon/base_stats/aqua.asm                   |   20 +
 data/pokemon/base_stats/aquaria.asm                |   20 +
 data/pokemon/base_stats/arbok.asm                  |    4 +-
 data/pokemon/base_stats/arcanine.asm               |    4 +-
 data/pokemon/base_stats/articuno.asm               |    2 +-
 data/pokemon/base_stats/beedrill.asm               |    2 +-
 data/pokemon/base_stats/blastoise.asm              |    4 +-
 data/pokemon/base_stats/bombseeker.asm             |   20 +
 data/pokemon/base_stats/bulbasaur.asm              |    4 +-
 data/pokemon/base_stats/butterfree.asm             |    2 +-
 data/pokemon/base_stats/champeon.asm               |   23 +
 data/pokemon/base_stats/charizard.asm              |    2 +-
 data/pokemon/base_stats/clefable.asm               |   12 +-
 data/pokemon/base_stats/clefairy.asm               |   12 +-
 data/pokemon/base_stats/cloyster.asm               |    2 +-
 data/pokemon/base_stats/cruise.asm                 |   20 +
 data/pokemon/base_stats/cubone.asm                 |    6 +-
 data/pokemon/base_stats/dewgong.asm                |    2 +-
 data/pokemon/base_stats/dodrio.asm                 |    4 +-
 data/pokemon/base_stats/doduo.asm                  |    2 +-
 data/pokemon/base_stats/dragonite.asm              |    2 +-
 data/pokemon/base_stats/drowzee.asm                |    2 +-
 data/pokemon/base_stats/dynabear.asm               |   20 +
 data/pokemon/base_stats/ekans.asm                  |    4 +-
 data/pokemon/base_stats/electabuzz.asm             |    2 +-
 data/pokemon/base_stats/electrode.asm              |    2 +-
 data/pokemon/base_stats/farfetchd.asm              |    2 +-
 data/pokemon/base_stats/fearow.asm                 |    2 +-
 data/pokemon/base_stats/gastly.asm                 |    4 +-
 data/pokemon/base_stats/gengar.asm                 |    4 +-
 data/pokemon/base_stats/geodude.asm                |    4 +-
 data/pokemon/base_stats/gloom.asm                  |    2 +-
 data/pokemon/base_stats/golduck.asm                |    2 +-
 data/pokemon/base_stats/golem.asm                  |    4 +-
 data/pokemon/base_stats/graveler.asm               |    4 +-
 data/pokemon/base_stats/grimer.asm                 |    2 +-
 data/pokemon/base_stats/grotesque.asm              |   20 +
 data/pokemon/base_stats/gyarados.asm               |    2 +-
 data/pokemon/base_stats/haunter.asm                |    4 +-
 data/pokemon/base_stats/honoguma.asm               |   20 +
 data/pokemon/base_stats/horsea.asm                 |    4 +-
 data/pokemon/base_stats/hypno.asm                  |    4 +-
 data/pokemon/base_stats/ikari.asm                  |   20 +
 data/pokemon/base_stats/ivysaur.asm                |    4 +-
 data/pokemon/base_stats/jynx.asm                   |    4 +-
 data/pokemon/base_stats/kabuto.asm                 |    4 +-
 data/pokemon/base_stats/kabutops.asm               |    4 +-
 data/pokemon/base_stats/kakuna.asm                 |    2 +-
 data/pokemon/base_stats/kangaskhan.asm             |    2 +-
 data/pokemon/base_stats/kingler.asm                |    2 +-
 data/pokemon/base_stats/koffing.asm                |    2 +-
 data/pokemon/base_stats/kotora.asm                 |   20 +
 data/pokemon/base_stats/krabby.asm                 |    2 +-
 data/pokemon/base_stats/kyonpan.asm                |   20 +
 data/pokemon/base_stats/lapras.asm                 |    2 +-
 data/pokemon/base_stats/lickitung.asm              |    2 +-
 data/pokemon/base_stats/madame.asm                 |   20 +
 data/pokemon/base_stats/magikarp.asm               |    2 +-
 data/pokemon/base_stats/magmar.asm                 |    2 +-
 data/pokemon/base_stats/magnemite.asm              |    2 +-
 data/pokemon/base_stats/magneton.asm               |    4 +-
 data/pokemon/base_stats/marowak.asm                |    8 +-
 data/pokemon/base_stats/meowth.asm                 |    2 +-
 data/pokemon/base_stats/mew.asm                    |    2 +-
 data/pokemon/base_stats/mrmime.asm                 |    2 +-
 data/pokemon/base_stats/muk.asm                    |    2 +-
 data/pokemon/base_stats/nidoranf.asm               |    2 +-
 data/pokemon/base_stats/nidoranm.asm               |    2 +-
 data/pokemon/base_stats/nidorina.asm               |    2 +-
 data/pokemon/base_stats/nidorino.asm               |    2 +-
 data/pokemon/base_stats/ninetales.asm              |    4 +-
 data/pokemon/base_stats/norowara.asm               |   20 +
 data/pokemon/base_stats/oddish.asm                 |    2 +-
 data/pokemon/base_stats/omanyte.asm                |    4 +-
 data/pokemon/base_stats/omastar.asm                |    4 +-
 data/pokemon/base_stats/onix.asm                   |    2 +-
 data/pokemon/base_stats/parasect.asm               |    2 +-
 data/pokemon/base_stats/persian.asm                |    2 +-
 data/pokemon/base_stats/pikachu.asm                |    2 +-
 data/pokemon/base_stats/pinsir.asm                 |    2 +-
 data/pokemon/base_stats/plucks.asm                 |   20 +
 data/pokemon/base_stats/porygon.asm                |    2 +-
 data/pokemon/base_stats/primeape.asm               |    2 +-
 data/pokemon/base_stats/psyduck.asm                |    2 +-
 data/pokemon/base_stats/raitora.asm                |   20 +
 data/pokemon/base_stats/rhydon.asm                 |    4 +-
 data/pokemon/base_stats/rhyhorn.asm                |    4 +-
 data/pokemon/base_stats/sandshrew.asm              |    2 +-
 data/pokemon/base_stats/sandslash.asm              |    4 +-
 data/pokemon/base_stats/seadra.asm                 |    4 +-
 data/pokemon/base_stats/seaking.asm                |    2 +-
 data/pokemon/base_stats/seel.asm                   |    4 +-
 data/pokemon/base_stats/shellder.asm               |    2 +-
 data/pokemon/base_stats/slowbro.asm                |    2 +-
 data/pokemon/base_stats/slowpoke.asm               |    2 +-
 data/pokemon/base_stats/spearow.asm                |    2 +-
 data/pokemon/base_stats/starmie.asm                |    4 +-
 data/pokemon/base_stats/staryu.asm                 |    4 +-
 data/pokemon/base_stats/tangela.asm                |    2 +-
 data/pokemon/base_stats/tauros.asm                 |    2 +-
 data/pokemon/base_stats/tsubomitto.asm             |   20 +
 data/pokemon/base_stats/turban.asm                 |   20 +
 data/pokemon/base_stats/twinz.asm                  |   20 +
 data/pokemon/base_stats/vaporeon.asm               |    2 +-
 data/pokemon/base_stats/venusaur.asm               |    4 +-
 data/pokemon/base_stats/vileplume.asm              |    2 +-
 data/pokemon/base_stats/volbear.asm                |   20 +
 data/pokemon/base_stats/voltorb.asm                |    2 +-
 data/pokemon/base_stats/vulpix.asm                 |    4 +-
 data/pokemon/base_stats/wartortle.asm              |    2 +-
 data/pokemon/base_stats/warwolf.asm                |   20 +
 data/pokemon/base_stats/weedle.asm                 |    2 +-
 data/pokemon/base_stats/weezing.asm                |    4 +-
 data/pokemon/base_stats/wolfman.asm                |   20 +
 data/pokemon/cries.asm                             |   25 +-
 data/pokemon/dex_entries.asm                       |  183 +++-
 data/pokemon/dex_order.asm                         |   23 +-
 data/pokemon/dex_text.asm                          |   20 +-
 data/pokemon/evos_moves.asm                        |  468 ++++++++-
 data/pokemon/menu_icons.asm                        |   22 +
 data/pokemon/names.asm                             |   23 +-
 data/pokemon/palettes.asm                          |   62 +-
 data/pokemon/title_mons.asm                        |   17 +
 data/sgb/sgb_packets.asm                           |   14 +-
 data/sgb/sgb_palettes.asm                          |   30 +-
 data/sprite_anims/intro_frames.asm                 |   74 +-
 data/sprite_anims/intro_oam.asm                    |   44 +-
 data/sprite_anims/surfing_pikachu_frames.asm       |   14 +-
 data/sprite_anims/surfing_pikachu_oam.asm          |   50 +-
 data/sprites/sprites.asm                           |   19 +-
 data/text/dakutens.asm                             |   15 -
 data/text/text_2.asm                               |   72 +-
 data/text/text_3.asm                               |   21 +-
 data/text/text_8.asm                               |   36 +
 data/text_predef_pointers.asm                      |    5 +-
 data/tilesets/bookshelf_tile_ids.asm               |   13 +
 data/tilesets/collision_tile_ids.asm               |    3 +
 data/tilesets/tileset_headers.asm                  |    1 +
 data/tilesets/warp_tile_ids.asm                    |    1 +
 data/trainers/ai_pointers.asm                      |   10 +-
 data/trainers/encounter_types.asm                  |    2 +-
 data/trainers/move_choices.asm                     |   10 +-
 data/trainers/name_pointers.asm                    |   19 +-
 data/trainers/names.asm                            |   12 +-
 data/trainers/parties.asm                          |  166 +--
 data/trainers/pic_pointers_money.asm               |   10 +-
 data/trainers/special_moves.asm                    |  102 +-
 data/types/type_matchups.asm                       |    2 +-
 data/wild/grass_water.asm                          |   12 +-
 data/wild/maps/DottedHole.asm                      |   15 +
 data/wild/maps/FiveIsland.asm                      |   15 +
 data/wild/maps/FiveIsleMeadow.asm                  |   25 +
 data/wild/maps/FourIsland.asm                      |   15 +
 data/wild/maps/IcefallCave.asm                     |   25 +
 data/wild/maps/LostCave.asm                        |   15 +
 data/wild/maps/OneIsland.asm                       |   25 +
 data/wild/maps/PokemonMansionB1F.asm               |   10 +-
 data/wild/maps/PowerPlant.asm                      |    6 +-
 data/wild/maps/Route11.asm                         |    2 +-
 data/wild/maps/Route16.asm                         |    4 +-
 data/wild/maps/Route23.asm                         |    4 +-
 data/wild/maps/Route4.asm                          |    4 +-
 data/wild/maps/Route5.asm                          |    4 +-
 data/wild/maps/Route6.asm                          |    4 +-
 data/wild/maps/Route7.asm                          |    6 +-
 data/wild/maps/SeafoamIslandsB3F.asm               |    4 +-
 data/wild/maps/SeafoamIslandsB4F.asm               |   14 +-
 data/wild/maps/SevaultCanyon.asm                   |   15 +
 data/wild/maps/SevenIsland.asm                     |   15 +
 data/wild/maps/SixIsland.asm                       |   15 +
 data/wild/maps/TanobyRuins.asm                     |   15 +
 data/wild/maps/VictoryRoad3F.asm                   |    4 +-
 data/wild/maps/ViridianForest.asm                  |    8 +-
 data/wild/maps/WaterPath.asm                       |   25 +
 data/yes_no_menu_strings.asm                       |    8 +-
 docs/bugs_and_glitches.md                          |    7 +-
 engine/battle/.experience.asm.kate-swp             |  Bin 0 -> 128 bytes
 engine/battle/.init_battle.asm.kate-swp            |  Bin 0 -> 128 bytes
 engine/battle/animations.asm                       |    7 +-
 engine/battle/common_text.asm                      |   14 +-
 engine/battle/core.asm                             |  210 ++--
 engine/battle/effects.asm                          |   18 +-
 engine/battle/end_of_battle.asm                    |    2 +-
 engine/battle/experience.asm                       |    8 +-
 engine/battle/init_battle.asm                      |   35 +-
 engine/battle/just_slot_machine_stuff.asm          |    3 +
 engine/battle/move_effects/heal.asm                |    4 +-
 engine/battle/move_effects/substitute.asm          |   10 +
 engine/battle/pikachu_entrance_anim.asm            |    2 +-
 engine/battle/read_trainer_party.asm               |   13 +
 engine/battle/trainer_ai.asm                       |    8 +-
 engine/battle/used_move_text.asm                   |   97 +-
 engine/battle/wild_encounters.asm                  |    7 +
 engine/debug/debug_party.asm                       |    2 +-
 engine/events/black_out.asm                        |    2 +-
 engine/events/diploma2.asm                         |    4 +-
 engine/events/hidden_events/bench_guys.asm         |    3 -
 engine/events/hidden_events/bookshelves.asm        |   41 +
 engine/events/hidden_events/pokecenter_pc.asm      |   28 +-
 engine/events/hidden_events/school_blackboard.asm  |    6 +-
 engine/events/pikachu_happiness.asm                |   42 +-
 engine/events/poison.asm                           |   24 +-
 engine/events/pokecenter.asm                       |   40 +-
 engine/events/starter_dex.asm                      |   43 +-
 engine/events/try_pikachu_movement.asm             |   12 +-
 engine/gfx/bg_map_attributes.asm                   |   10 +-
 engine/gfx/exp_bar.asm                             |  247 +++++
 engine/gfx/mon_icons.asm                           |    2 +-
 engine/gfx/palettes.asm                            |   79 +-
 engine/gfx/sprite_oam.asm                          |    6 +-
 engine/items/item_effects.asm                      |  186 ++--
 engine/link/cable_club.asm                         |    7 +-
 engine/link/cable_club_npc.asm                     |  348 +++----
 engine/link/stadium_tower.asm                      | 1080 ++++++++++++++++++++
 engine/menus/.save.asm.kate-swp                    |  Bin 0 -> 134 bytes
 engine/menus/draw_badges.asm                       |    8 -
 engine/menus/link_menu.asm                         |  429 ++++----
 engine/menus/main_menu.asm                         |    4 +-
 engine/menus/naming_screen.asm                     |   28 -
 engine/menus/options.asm                           |   97 +-
 engine/menus/party_menu.asm                        |    4 +-
 engine/menus/pc.asm                                |   66 ++
 engine/menus/save.asm                              |   24 +-
 engine/menus/start_sub_menus.asm                   |   17 +-
 engine/minigame/surfing_pikachu.asm                |  398 ++++----
 engine/movie/.title_yellow.asm.kate-swp            |  Bin 0 -> 260 bytes
 engine/movie/hall_of_fame.asm                      |   14 +-
 engine/movie/intro.asm                             |  387 ++++++-
 engine/movie/intro_yellow.asm                      |   30 +-
 .../oak_speech/.init_player_data.asm.kate-swp      |  Bin 0 -> 131 bytes
 engine/movie/oak_speech/init_player_data.asm       |   11 +-
 engine/movie/oak_speech/oak_speech.asm             |   54 +-
 engine/movie/oak_speech/oak_speech2.asm            |   18 +-
 engine/movie/oak_speech/player_gender.asm          |   40 +
 engine/movie/title.asm                             |   11 +-
 engine/movie/title_rb.asm                          |    6 +-
 engine/movie/title_rb_full.asm                     |  529 ++++++++++
 engine/movie/title_yellow.asm                      |  130 ++-
 .../overworld/.advance_player_sprite.asm.kate-swp  |  Bin 0 -> 85 bytes
 engine/overworld/.map_sprites.asm.kate-swp         |  Bin 0 -> 181 bytes
 engine/overworld/advance_player_sprite.asm         |    2 +-
 engine/overworld/cut.asm                           |    4 +
 engine/overworld/field_move_messages.asm           |   64 +-
 engine/overworld/map_sprites.asm                   |   10 +-
 engine/overworld/player_animations.asm             |   35 +-
 engine/overworld/sprite_collisions.asm             |   16 +-
 engine/overworld/trainer_sight.asm                 |   24 +
 .../.respawn_overworld_pikachu.asm.kate-swp        |  Bin 0 -> 172 bytes
 engine/pikachu/pikachu_emotions.asm                |  272 ++---
 engine/pikachu/pikachu_follow.asm                  |  554 +++++-----
 engine/pikachu/pikachu_movement.asm                |  596 +++++------
 engine/pikachu/pikachu_pic_animation.asm           |   18 +-
 engine/pikachu/pikachu_status.asm                  |   76 +-
 engine/pikachu/respawn_overworld_pikachu.asm       |    8 +-
 engine/pokemon/.bills_pc.asm.kate-swp              |  Bin 0 -> 586 bytes
 engine/pokemon/.status_screen.asm.kate-swp         |  Bin 0 -> 130 bytes
 engine/pokemon/add_mon.asm                         |    4 +
 engine/pokemon/bills_pc.asm                        |  118 ++-
 engine/pokemon/evos_moves.asm                      |   23 +-
 engine/pokemon/status_screen.asm                   |   14 +-
 engine/printer/printer.asm                         |   14 +-
 garbage/bank20.2bpp                                |  Bin 0 -> 3584 bytes
 garbage/bank30.2bpp                                |  Bin 0 -> 16384 bytes
 gfx/battle/balls.2bpp                              |  Bin 0 -> 64 bytes
 gfx/battle/battle_hud_1.1bpp                       |  Bin 0 -> 24 bytes
 gfx/battle/battle_hud_2.1bpp                       |  Bin 0 -> 24 bytes
 gfx/battle/battle_hud_3.1bpp                       |  Bin 0 -> 24 bytes
 gfx/battle/exp_bar.2bpp                            |  Bin 0 -> 144 bytes
 gfx/battle/exp_bar.png                             |  Bin 0 -> 108 bytes
 gfx/battle/ghost.2bpp                              |  Bin 0 -> 576 bytes
 gfx/battle/ghost.pic                               |  Bin 0 -> 342 bytes
 gfx/battle/move_anim_0.2bpp                        |  Bin 0 -> 1264 bytes
 gfx/battle/move_anim_1.2bpp                        |  Bin 0 -> 1264 bytes
 gfx/battle/oldmanb.2bpp                            |  Bin 0 -> 256 bytes
 gfx/battle/oldmanb.pic                             |  Bin 0 -> 145 bytes
 gfx/battle/prof.oakb.2bpp                          |  Bin 0 -> 256 bytes
 gfx/battle/prof.oakb.pic                           |  Bin 0 -> 109 bytes
 gfx/blocksets/pokecenter.bst                       |  Bin 640 -> 640 bytes
 gfx/blocksets/pokecenter_netcafe.bst               |  Bin 0 -> 736 bytes
 gfx/clefairy.asm                                   |  128 +++
 gfx/clefairy/clefairy_2_hearts_1.2bpp              |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_2_hearts_1.pic               |  Bin 0 -> 201 bytes
 gfx/clefairy/clefairy_2_hearts_1.png               |  Bin 0 -> 1999 bytes
 gfx/clefairy/clefairy_2_hearts_2.2bpp              |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_2_hearts_2.png               |  Bin 0 -> 2000 bytes
 gfx/clefairy/clefairy_angry_bolt_1.2bpp            |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_angry_bolt_1.pic             |  Bin 0 -> 199 bytes
 gfx/clefairy/clefairy_angry_bolt_1.png             |  Bin 0 -> 2077 bytes
 gfx/clefairy/clefairy_angry_bolt_2.2bpp            |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_angry_bolt_2.png             |  Bin 0 -> 2075 bytes
 gfx/clefairy/clefairy_back_turn_1.2bpp             |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_back_turn_1.pic              |  Bin 0 -> 183 bytes
 gfx/clefairy/clefairy_back_turn_1.png              |  Bin 0 -> 1907 bytes
 gfx/clefairy/clefairy_back_turn_2.2bpp             |  Bin 0 -> 96 bytes
 gfx/clefairy/clefairy_back_turn_2.png              |  Bin 0 -> 1929 bytes
 gfx/clefairy/clefairy_blink_1.2bpp                 |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_blink_1.pic                  |  Bin 0 -> 195 bytes
 gfx/clefairy/clefairy_blink_1.png                  |  Bin 0 -> 2399 bytes
 gfx/clefairy/clefairy_blink_2.2bpp                 |  Bin 0 -> 80 bytes
 gfx/clefairy/clefairy_blink_2.png                  |  Bin 0 -> 1694 bytes
 gfx/clefairy/clefairy_bored_1.2bpp                 |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_bored_1.pic                  |  Bin 0 -> 183 bytes
 gfx/clefairy/clefairy_bored_1.png                  |  Bin 0 -> 2170 bytes
 gfx/clefairy/clefairy_bored_2.2bpp                 |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_bored_2.png                  |  Bin 0 -> 1898 bytes
 gfx/clefairy/clefairy_bucket_1.2bpp                |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_bucket_1.pic                 |  Bin 0 -> 89 bytes
 .../clefairy_bucket_1.png}                         |  Bin
 gfx/clefairy/clefairy_bucket_2.2bpp                |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_bucket_2.png                 |  Bin 0 -> 1776 bytes
 gfx/clefairy/clefairy_bucket_3.2bpp                |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_bucket_3.png                 |  Bin 0 -> 1978 bytes
 gfx/clefairy/clefairy_bucket_4.2bpp                |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_bucket_4.png                 |  Bin 0 -> 1934 bytes
 gfx/clefairy/clefairy_bucket_5.2bpp                |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_bucket_5.png                 |  Bin 0 -> 2142 bytes
 gfx/clefairy/clefairy_confused_1.2bpp              |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_confused_1.png               |  Bin 0 -> 2085 bytes
 gfx/clefairy/clefairy_confused_2.2bpp              |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_confused_2.png               |  Bin 0 -> 2083 bytes
 gfx/clefairy/clefairy_cry_1.2bpp                   |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_cry_1.pic                    |  Bin 0 -> 154 bytes
 gfx/clefairy/clefairy_cry_1.png                    |  Bin 0 -> 2040 bytes
 gfx/clefairy/clefairy_cry_2.2bpp                   |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_cry_2.png                    |  Bin 0 -> 2234 bytes
 gfx/clefairy/clefairy_ear_twitch_1.2bpp            |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_ear_twitch_1.pic             |  Bin 0 -> 180 bytes
 gfx/clefairy/clefairy_ear_twitch_1.png             |  Bin 0 -> 1903 bytes
 gfx/clefairy/clefairy_ear_twitch_2.2bpp            |  Bin 0 -> 96 bytes
 gfx/clefairy/clefairy_ear_twitch_2.png             |  Bin 0 -> 1686 bytes
 gfx/clefairy/clefairy_excited_1.2bpp               |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_excited_1.pic                |  Bin 0 -> 190 bytes
 gfx/clefairy/clefairy_excited_1.png                |  Bin 0 -> 1916 bytes
 gfx/clefairy/clefairy_excited_2.2bpp               |  Bin 0 -> 160 bytes
 gfx/clefairy/clefairy_excited_2.png                |  Bin 0 -> 1777 bytes
 gfx/clefairy/clefairy_fist_pump_1.2bpp             |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_fist_pump_1.pic              |  Bin 0 -> 186 bytes
 gfx/clefairy/clefairy_fist_pump_1.png              |  Bin 0 -> 2035 bytes
 gfx/clefairy/clefairy_fist_pump_2.2bpp             |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_fist_pump_2.png              |  Bin 0 -> 2028 bytes
 gfx/clefairy/clefairy_happy_1.2bpp                 |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_happy_1.pic                  |  Bin 0 -> 187 bytes
 gfx/clefairy/clefairy_happy_1.png                  |  Bin 0 -> 2304 bytes
 gfx/clefairy/clefairy_happy_2.2bpp                 |  Bin 0 -> 320 bytes
 gfx/clefairy/clefairy_happy_2.png                  |  Bin 0 -> 2483 bytes
 gfx/clefairy/clefairy_head_shake_1.2bpp            |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_head_shake_1.png             |  Bin 0 -> 1887 bytes
 gfx/clefairy/clefairy_head_shake_2.2bpp            |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_head_shake_2.png             |  Bin 0 -> 1899 bytes
 gfx/clefairy/clefairy_heart_1.2bpp                 |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_heart_1.pic                  |  Bin 0 -> 189 bytes
 gfx/clefairy/clefairy_heart_1.png                  |  Bin 0 -> 1920 bytes
 gfx/clefairy/clefairy_heart_2.2bpp                 |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_heart_2.png                  |  Bin 0 -> 2118 bytes
 gfx/clefairy/clefairy_joy_1.2bpp                   |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_joy_1.pic                    |  Bin 0 -> 166 bytes
 gfx/clefairy/clefairy_joy_1.png                    |  Bin 0 -> 2084 bytes
 gfx/clefairy/clefairy_joy_2.2bpp                   |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_joy_2.png                    |  Bin 0 -> 2144 bytes
 gfx/clefairy/clefairy_joy_3.2bpp                   |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_joy_3.png                    |  Bin 0 -> 2154 bytes
 gfx/clefairy/clefairy_jump_1.2bpp                  |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_jump_1.pic                   |  Bin 0 -> 203 bytes
 gfx/clefairy/clefairy_jump_1.png                   |  Bin 0 -> 1944 bytes
 gfx/clefairy/clefairy_jump_2.2bpp                  |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_jump_2.png                   |  Bin 0 -> 1901 bytes
 gfx/clefairy/clefairy_lightning_1.2bpp             |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_lightning_1.pic              |  Bin 0 -> 179 bytes
 gfx/clefairy/clefairy_lightning_1.png              |  Bin 0 -> 2197 bytes
 gfx/clefairy/clefairy_lightning_2.2bpp             |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_lightning_2.png              |  Bin 0 -> 2240 bytes
 gfx/clefairy/clefairy_lightning_3.2bpp             |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_lightning_3.png              |  Bin 0 -> 2242 bytes
 gfx/clefairy/clefairy_love_1.2bpp                  |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_love_1.pic                   |  Bin 0 -> 200 bytes
 gfx/clefairy/clefairy_love_1.png                   |  Bin 0 -> 1990 bytes
 gfx/clefairy/clefairy_love_2.2bpp                  |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_love_2.png                   |  Bin 0 -> 2018 bytes
 gfx/clefairy/clefairy_mad_1.2bpp                   |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_mad_1.pic                    |  Bin 0 -> 176 bytes
 gfx/clefairy/clefairy_mad_1.png                    |  Bin 0 -> 1684 bytes
 gfx/clefairy/clefairy_mad_2.2bpp                   |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_mad_2.png                    |  Bin 0 -> 1886 bytes
 gfx/clefairy/clefairy_sad_1.2bpp                   |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_sad_1.pic                    |  Bin 0 -> 179 bytes
 gfx/clefairy/clefairy_sad_1.png                    |  Bin 0 -> 1949 bytes
 gfx/clefairy/clefairy_sad_2.2bpp                   |  Bin 0 -> 64 bytes
 gfx/clefairy/clefairy_sad_2.png                    |  Bin 0 -> 1738 bytes
 gfx/clefairy/clefairy_scared_1.2bpp                |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_scared_1.png                 |  Bin 0 -> 1997 bytes
 gfx/clefairy/clefairy_scared_2.2bpp                |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_scared_2.png                 |  Bin 0 -> 2008 bytes
 gfx/clefairy/clefairy_side_1.2bpp                  |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_side_1.pic                   |  Bin 0 -> 171 bytes
 gfx/clefairy/clefairy_side_1.png                   |  Bin 0 -> 2067 bytes
 gfx/clefairy/clefairy_side_2.2bpp                  |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_side_2.png                   |  Bin 0 -> 1652 bytes
 gfx/clefairy/clefairy_side_blink_1.2bpp            |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_side_blink_1.pic             |  Bin 0 -> 170 bytes
 gfx/clefairy/clefairy_side_blink_1.png             |  Bin 0 -> 2069 bytes
 gfx/clefairy/clefairy_side_blink_2.2bpp            |  Bin 0 -> 64 bytes
 gfx/clefairy/clefairy_side_blink_2.png             |  Bin 0 -> 1693 bytes
 gfx/clefairy/clefairy_sleep_1.2bpp                 |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_sleep_1.pic                  |  Bin 0 -> 168 bytes
 gfx/clefairy/clefairy_sleep_1.png                  |  Bin 0 -> 1946 bytes
 gfx/clefairy/clefairy_sleep_2.2bpp                 |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_sleep_2.png                  |  Bin 0 -> 2088 bytes
 gfx/clefairy/clefairy_smile_1.2bpp                 |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_smile_1.pic                  |  Bin 0 -> 199 bytes
 gfx/clefairy/clefairy_smile_1.png                  |  Bin 0 -> 2342 bytes
 gfx/clefairy/clefairy_smile_2.2bpp                 |  Bin 0 -> 160 bytes
 gfx/clefairy/clefairy_smile_2.png                  |  Bin 0 -> 1762 bytes
 gfx/clefairy/clefairy_surprised_1.2bpp             |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_surprised_1.pic              |  Bin 0 -> 177 bytes
 gfx/clefairy/clefairy_surprised_1.png              |  Bin 0 -> 1952 bytes
 gfx/clefairy/clefairy_surprised_2.2bpp             |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_surprised_2.png              |  Bin 0 -> 2211 bytes
 gfx/clefairy/clefairy_wake_up_1.2bpp               |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_wake_up_1.png                |  Bin 0 -> 1663 bytes
 gfx/clefairy/clefairy_wake_up_2.2bpp               |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_wake_up_2.png                |  Bin 0 -> 1674 bytes
 gfx/clefairy/clefairy_wink_1.2bpp                  |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_wink_1.png                   |  Bin 0 -> 2134 bytes
 gfx/clefairy/clefairy_wink_2.2bpp                  |  Bin 0 -> 400 bytes
 gfx/clefairy/clefairy_wink_2.png                   |  Bin 0 -> 2168 bytes
 gfx/credits/the_end.2bpp                           |  Bin 0 -> 160 bytes
 gfx/diploma/diploma.2bpp                           |  Bin 0 -> 2032 bytes
 gfx/emotes/bolt.2bpp                               |  Bin 0 -> 64 bytes
 gfx/emotes/fish.2bpp                               |  Bin 0 -> 64 bytes
 gfx/emotes/happy.2bpp                              |  Bin 0 -> 64 bytes
 gfx/emotes/heart.2bpp                              |  Bin 0 -> 64 bytes
 gfx/emotes/question.2bpp                           |  Bin 0 -> 64 bytes
 gfx/emotes/shock.2bpp                              |  Bin 0 -> 64 bytes
 gfx/emotes/skull.2bpp                              |  Bin 0 -> 64 bytes
 gfx/emotes/zzz.2bpp                                |  Bin 0 -> 64 bytes
 gfx/fishing.asm                                    |    3 +
 gfx/font.asm                                       |    3 +
 gfx/font/AB.2bpp                                   |  Bin 0 -> 32 bytes
 gfx/font/ED.1bpp                                   |  Bin 0 -> 8 bytes
 gfx/font/P.png                                     |  Bin 77 -> 0 bytes
 gfx/font/font.1bpp                                 |  Bin 0 -> 1024 bytes
 gfx/font/font_battle_extra.2bpp                    |  Bin 0 -> 480 bytes
 gfx/font/font_battle_extra.png                     |  Bin 252 -> 544 bytes
 gfx/font/font_extra.2bpp                           |  Bin 0 -> 512 bytes
 gfx/icons/bug.2bpp                                 |  Bin 0 -> 64 bytes
 gfx/icons/plant.2bpp                               |  Bin 0 -> 64 bytes
 gfx/icons/quadruped.2bpp                           |  Bin 0 -> 64 bytes
 gfx/icons/snake.2bpp                               |  Bin 0 -> 64 bytes
 gfx/intro/blue_jigglypuff_1.png                    |  Bin 0 -> 366 bytes
 gfx/intro/blue_jigglypuff_2.png                    |  Bin 0 -> 360 bytes
 gfx/intro/blue_jigglypuff_3.png                    |  Bin 0 -> 416 bytes
 gfx/intro/clouds.2bpp                              |  Bin 0 -> 128 bytes
 gfx/intro/gengar.2bpp                              |  Bin 0 -> 1520 bytes
 gfx/intro/gengar.png                               |  Bin 0 -> 1089 bytes
 gfx/intro/red_nidorino_1.2bpp                      |  Bin 0 -> 576 bytes
 gfx/intro/red_nidorino_1.png                       |  Bin 0 -> 462 bytes
 gfx/intro/red_nidorino_2.2bpp                      |  Bin 0 -> 576 bytes
 gfx/intro/red_nidorino_2.png                       |  Bin 0 -> 449 bytes
 gfx/intro/red_nidorino_3.2bpp                      |  Bin 0 -> 576 bytes
 gfx/intro/red_nidorino_3.png                       |  Bin 0 -> 495 bytes
 gfx/intro/yellow_intro_1.2bpp                      |  Bin 0 -> 2048 bytes
 gfx/intro/yellow_intro_2.2bpp                      |  Bin 0 -> 4096 bytes
 gfx/overworld/battle_transition.2bpp               |  Bin 0 -> 16 bytes
 gfx/overworld/fishing_rod.2bpp                     |  Bin 0 -> 32 bytes
 gfx/overworld/fishing_rod.png                      |  Bin 108 -> 101 bytes
 gfx/overworld/heal_machine.2bpp                    |  Bin 0 -> 32 bytes
 gfx/overworld/magenta_fish_back.2bpp               |  Bin 0 -> 32 bytes
 gfx/overworld/magenta_fish_back.png                |  Bin 0 -> 634 bytes
 gfx/overworld/magenta_fish_front.2bpp              |  Bin 0 -> 32 bytes
 gfx/overworld/magenta_fish_front.png               |  Bin 0 -> 107 bytes
 gfx/overworld/magenta_fish_side.2bpp               |  Bin 0 -> 32 bytes
 gfx/overworld/magenta_fish_side.png                |  Bin 0 -> 113 bytes
 gfx/overworld/pikachu_ball.2bpp                    |  Bin 0 -> 64 bytes
 gfx/overworld/red_fish_back.2bpp                   |  Bin 0 -> 32 bytes
 gfx/overworld/red_fish_front.2bpp                  |  Bin 0 -> 32 bytes
 gfx/overworld/red_fish_side.2bpp                   |  Bin 0 -> 32 bytes
 gfx/overworld/shadow.1bpp                          |  Bin 0 -> 8 bytes
 gfx/overworld/smoke.2bpp                           |  Bin 0 -> 16 bytes
 gfx/overworld/spinners.2bpp                        |  Bin 0 -> 64 bytes
 gfx/pics.asm                                       |   82 +-
 gfx/pikachu.asm                                    |  128 ---
 gfx/pikachu/pikachu_2_hearts_1.png                 |  Bin 303 -> 0 bytes
 gfx/pikachu/pikachu_2_hearts_2.png                 |  Bin 313 -> 0 bytes
 gfx/pikachu/pikachu_angry_bolt_1.png               |  Bin 317 -> 0 bytes
 gfx/pikachu/pikachu_angry_bolt_2.png               |  Bin 333 -> 0 bytes
 gfx/pikachu/pikachu_back_turn_1.png                |  Bin 279 -> 0 bytes
 gfx/pikachu/pikachu_back_turn_2.png                |  Bin 152 -> 0 bytes
 gfx/pikachu/pikachu_blink_1.png                    |  Bin 313 -> 0 bytes
 gfx/pikachu/pikachu_blink_2.png                    |  Bin 133 -> 0 bytes
 gfx/pikachu/pikachu_bored_1.png                    |  Bin 299 -> 0 bytes
 gfx/pikachu/pikachu_bored_2.png                    |  Bin 294 -> 0 bytes
 gfx/pikachu/pikachu_bucket_2.png                   |  Bin 259 -> 0 bytes
 gfx/pikachu/pikachu_bucket_3.png                   |  Bin 317 -> 0 bytes
 gfx/pikachu/pikachu_bucket_4.png                   |  Bin 281 -> 0 bytes
 gfx/pikachu/pikachu_bucket_5.png                   |  Bin 254 -> 0 bytes
 gfx/pikachu/pikachu_confused_1.png                 |  Bin 288 -> 0 bytes
 gfx/pikachu/pikachu_confused_2.png                 |  Bin 285 -> 0 bytes
 gfx/pikachu/pikachu_cry_1.png                      |  Bin 243 -> 0 bytes
 gfx/pikachu/pikachu_cry_2.png                      |  Bin 230 -> 0 bytes
 gfx/pikachu/pikachu_ear_twitch_1.png               |  Bin 283 -> 0 bytes
 gfx/pikachu/pikachu_ear_twitch_2.png               |  Bin 127 -> 0 bytes
 gfx/pikachu/pikachu_excited_1.png                  |  Bin 296 -> 0 bytes
 gfx/pikachu/pikachu_excited_2.png                  |  Bin 200 -> 0 bytes
 gfx/pikachu/pikachu_fist_pump_1.png                |  Bin 316 -> 0 bytes
 gfx/pikachu/pikachu_fist_pump_2.png                |  Bin 308 -> 0 bytes
 gfx/pikachu/pikachu_happy_1.png                    |  Bin 305 -> 0 bytes
 gfx/pikachu/pikachu_happy_2.png                    |  Bin 289 -> 0 bytes
 gfx/pikachu/pikachu_head_shake_1.png               |  Bin 239 -> 0 bytes
 gfx/pikachu/pikachu_head_shake_2.png               |  Bin 259 -> 0 bytes
 gfx/pikachu/pikachu_heart_1.png                    |  Bin 325 -> 0 bytes
 gfx/pikachu/pikachu_heart_2.png                    |  Bin 321 -> 0 bytes
 gfx/pikachu/pikachu_joy_1.png                      |  Bin 256 -> 0 bytes
 gfx/pikachu/pikachu_joy_2.png                      |  Bin 302 -> 0 bytes
 gfx/pikachu/pikachu_joy_3.png                      |  Bin 304 -> 0 bytes
 gfx/pikachu/pikachu_jump_1.png                     |  Bin 329 -> 0 bytes
 gfx/pikachu/pikachu_jump_2.png                     |  Bin 297 -> 0 bytes
 gfx/pikachu/pikachu_lightning_1.png                |  Bin 251 -> 0 bytes
 gfx/pikachu/pikachu_lightning_2.png                |  Bin 297 -> 0 bytes
 gfx/pikachu/pikachu_lightning_3.png                |  Bin 347 -> 0 bytes
 gfx/pikachu/pikachu_love_1.png                     |  Bin 287 -> 0 bytes
 gfx/pikachu/pikachu_love_2.png                     |  Bin 340 -> 0 bytes
 gfx/pikachu/pikachu_mad_1.png                      |  Bin 286 -> 0 bytes
 gfx/pikachu/pikachu_mad_2.png                      |  Bin 281 -> 0 bytes
 gfx/pikachu/pikachu_sad_1.png                      |  Bin 285 -> 0 bytes
 gfx/pikachu/pikachu_sad_2.png                      |  Bin 113 -> 0 bytes
 gfx/pikachu/pikachu_scared_1.png                   |  Bin 226 -> 0 bytes
 gfx/pikachu/pikachu_scared_2.png                   |  Bin 235 -> 0 bytes
 gfx/pikachu/pikachu_side_1.png                     |  Bin 293 -> 0 bytes
 gfx/pikachu/pikachu_side_2.png                     |  Bin 292 -> 0 bytes
 gfx/pikachu/pikachu_side_blink_1.png               |  Bin 292 -> 0 bytes
 gfx/pikachu/pikachu_side_blink_2.png               |  Bin 122 -> 0 bytes
 gfx/pikachu/pikachu_sleep_1.png                    |  Bin 285 -> 0 bytes
 gfx/pikachu/pikachu_sleep_2.png                    |  Bin 279 -> 0 bytes
 gfx/pikachu/pikachu_smile_1.png                    |  Bin 308 -> 0 bytes
 gfx/pikachu/pikachu_smile_2.png                    |  Bin 188 -> 0 bytes
 gfx/pikachu/pikachu_surprised_1.png                |  Bin 270 -> 0 bytes
 gfx/pikachu/pikachu_surprised_2.png                |  Bin 314 -> 0 bytes
 gfx/pikachu/pikachu_wake_up_1.png                  |  Bin 259 -> 0 bytes
 gfx/pikachu/pikachu_wake_up_2.png                  |  Bin 281 -> 0 bytes
 gfx/pikachu/pikachu_wink_1.png                     |  Bin 283 -> 0 bytes
 gfx/pikachu/pikachu_wink_2.png                     |  Bin 300 -> 0 bytes
 gfx/player.asm                                     |    4 +-
 gfx/player/magenta.2bpp                            |  Bin 0 -> 784 bytes
 gfx/player/magenta.pic                             |  Bin 0 -> 222 bytes
 gfx/player/magenta.png                             |  Bin 0 -> 476 bytes
 gfx/player/magentab.2bpp                           |  Bin 0 -> 256 bytes
 gfx/player/magentab.pic                            |  Bin 0 -> 128 bytes
 gfx/player/magentab.png                            |  Bin 0 -> 897 bytes
 gfx/player/red.2bpp                                |  Bin 0 -> 784 bytes
 gfx/player/red.pic                                 |  Bin 0 -> 255 bytes
 gfx/player/redb.2bpp                               |  Bin 0 -> 256 bytes
 gfx/player/redb.pic                                |  Bin 0 -> 144 bytes
 gfx/player/shrink1.2bpp                            |  Bin 0 -> 784 bytes
 gfx/player/shrink1.pic                             |  Bin 0 -> 90 bytes
 gfx/player/shrink2.2bpp                            |  Bin 0 -> 784 bytes
 gfx/player/shrink2.pic                             |  Bin 0 -> 50 bytes
 gfx/pokedex/pokedex.2bpp                           |  Bin 0 -> 288 bytes
 gfx/pokemon/back/abrab.2bpp                        |  Bin 0 -> 256 bytes
 gfx/pokemon/back/abrab.pic                         |  Bin 0 -> 139 bytes
 gfx/pokemon/back/aerodactylb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/aerodactylb.pic                   |  Bin 0 -> 155 bytes
 gfx/pokemon/back/alakazamb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/alakazamb.pic                     |  Bin 0 -> 145 bytes
 gfx/pokemon/back/animonb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/animonb.pic                       |  Bin 0 -> 93 bytes
 gfx/pokemon/back/animonb.png                       |  Bin 0 -> 215 bytes
 gfx/pokemon/back/aquab.2bpp                        |  Bin 0 -> 256 bytes
 gfx/pokemon/back/aquab.pic                         |  Bin 0 -> 85 bytes
 gfx/pokemon/back/aquab.png                         |  Bin 0 -> 230 bytes
 gfx/pokemon/back/aquariab.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/aquariab.pic                      |  Bin 0 -> 146 bytes
 gfx/pokemon/back/aquariab.png                      |  Bin 0 -> 306 bytes
 gfx/pokemon/back/arbokb.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/arbokb.pic                        |  Bin 0 -> 151 bytes
 gfx/pokemon/back/arcanineb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/arcanineb.pic                     |  Bin 0 -> 151 bytes
 gfx/pokemon/back/articunob.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/articunob.pic                     |  Bin 0 -> 101 bytes
 gfx/pokemon/back/beedrillb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/beedrillb.pic                     |  Bin 0 -> 104 bytes
 gfx/pokemon/back/bellsproutb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/bellsproutb.pic                   |  Bin 0 -> 118 bytes
 gfx/pokemon/back/blastoiseb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/blastoiseb.pic                    |  Bin 0 -> 137 bytes
 gfx/pokemon/back/bombseekerb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/bombseekerb.pic                   |  Bin 0 -> 167 bytes
 gfx/pokemon/back/bombseekerb.png                   |  Bin 0 -> 331 bytes
 gfx/pokemon/back/bulbasaurb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/bulbasaurb.pic                    |  Bin 0 -> 125 bytes
 gfx/pokemon/back/butterfreeb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/butterfreeb.pic                   |  Bin 0 -> 133 bytes
 gfx/pokemon/back/caterpieb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/caterpieb.pic                     |  Bin 0 -> 89 bytes
 gfx/pokemon/back/champeonb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/champeonb.pic                     |  Bin 0 -> 182 bytes
 gfx/pokemon/back/champeonb.png                     |  Bin 0 -> 350 bytes
 gfx/pokemon/back/chanseyb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/chanseyb.pic                      |  Bin 0 -> 100 bytes
 gfx/pokemon/back/charizardb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/charizardb.pic                    |  Bin 0 -> 161 bytes
 gfx/pokemon/back/charmanderb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/charmanderb.pic                   |  Bin 0 -> 92 bytes
 gfx/pokemon/back/charmeleonb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/charmeleonb.pic                   |  Bin 0 -> 105 bytes
 gfx/pokemon/back/clefableb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/clefableb.pic                     |  Bin 0 -> 140 bytes
 gfx/pokemon/back/clefairyb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/clefairyb.pic                     |  Bin 0 -> 90 bytes
 gfx/pokemon/back/cloysterb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/cloysterb.pic                     |  Bin 0 -> 181 bytes
 gfx/pokemon/back/cruiseb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/cruiseb.pic                       |  Bin 0 -> 128 bytes
 gfx/pokemon/back/cruiseb.png                       |  Bin 0 -> 296 bytes
 gfx/pokemon/back/cuboneb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/cuboneb.pic                       |  Bin 0 -> 114 bytes
 gfx/pokemon/back/dewgongb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/dewgongb.pic                      |  Bin 0 -> 103 bytes
 gfx/pokemon/back/diglettb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/diglettb.pic                      |  Bin 0 -> 110 bytes
 gfx/pokemon/back/dittob.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/dittob.pic                        |  Bin 0 -> 76 bytes
 gfx/pokemon/back/dodriob.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/dodriob.pic                       |  Bin 0 -> 165 bytes
 gfx/pokemon/back/doduob.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/doduob.pic                        |  Bin 0 -> 104 bytes
 gfx/pokemon/back/dragonairb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/dragonairb.pic                    |  Bin 0 -> 139 bytes
 gfx/pokemon/back/dragoniteb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/dragoniteb.pic                    |  Bin 0 -> 173 bytes
 gfx/pokemon/back/dratinib.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/dratinib.pic                      |  Bin 0 -> 99 bytes
 gfx/pokemon/back/drowzeeb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/drowzeeb.pic                      |  Bin 0 -> 111 bytes
 gfx/pokemon/back/dugtriob.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/dugtriob.pic                      |  Bin 0 -> 127 bytes
 gfx/pokemon/back/dynabearb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/dynabearb.pic                     |  Bin 0 -> 101 bytes
 gfx/pokemon/back/dynabearb.png                     |  Bin 0 -> 243 bytes
 gfx/pokemon/back/eeveeb.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/eeveeb.pic                        |  Bin 0 -> 104 bytes
 gfx/pokemon/back/ekansb.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/ekansb.pic                        |  Bin 0 -> 71 bytes
 gfx/pokemon/back/electabuzzb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/electabuzzb.pic                   |  Bin 0 -> 153 bytes
 gfx/pokemon/back/electrodeb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/electrodeb.pic                    |  Bin 0 -> 101 bytes
 gfx/pokemon/back/exeggcuteb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/exeggcuteb.pic                    |  Bin 0 -> 131 bytes
 gfx/pokemon/back/exeggutorb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/exeggutorb.pic                    |  Bin 0 -> 175 bytes
 gfx/pokemon/back/farfetchdb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/farfetchdb.pic                    |  Bin 0 -> 145 bytes
 gfx/pokemon/back/fearowb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/fearowb.pic                       |  Bin 0 -> 126 bytes
 gfx/pokemon/back/flareonb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/flareonb.pic                      |  Bin 0 -> 137 bytes
 gfx/pokemon/back/gastlyb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/gastlyb.pic                       |  Bin 0 -> 140 bytes
 gfx/pokemon/back/gengarb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/gengarb.pic                       |  Bin 0 -> 98 bytes
 gfx/pokemon/back/geodudeb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/geodudeb.pic                      |  Bin 0 -> 91 bytes
 gfx/pokemon/back/gloomb.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/gloomb.pic                        |  Bin 0 -> 169 bytes
 gfx/pokemon/back/golbatb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/golbatb.pic                       |  Bin 0 -> 117 bytes
 gfx/pokemon/back/goldeenb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/goldeenb.pic                      |  Bin 0 -> 109 bytes
 gfx/pokemon/back/golduckb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/golduckb.pic                      |  Bin 0 -> 155 bytes
 gfx/pokemon/back/golemb.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/golemb.pic                        |  Bin 0 -> 111 bytes
 gfx/pokemon/back/gravelerb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/gravelerb.pic                     |  Bin 0 -> 174 bytes
 gfx/pokemon/back/grimerb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/grimerb.pic                       |  Bin 0 -> 198 bytes
 gfx/pokemon/back/grotesqueb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/grotesqueb.pic                    |  Bin 0 -> 102 bytes
 gfx/pokemon/back/grotesqueb.png                    |  Bin 0 -> 246 bytes
 gfx/pokemon/back/growlitheb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/growlitheb.pic                    |  Bin 0 -> 99 bytes
 gfx/pokemon/back/gyaradosb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/gyaradosb.pic                     |  Bin 0 -> 145 bytes
 gfx/pokemon/back/haunterb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/haunterb.pic                      |  Bin 0 -> 135 bytes
 gfx/pokemon/back/hitmonchanb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/hitmonchanb.pic                   |  Bin 0 -> 113 bytes
 gfx/pokemon/back/hitmonleeb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/hitmonleeb.pic                    |  Bin 0 -> 94 bytes
 gfx/pokemon/back/honogumab.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/honogumab.pic                     |  Bin 0 -> 134 bytes
 gfx/pokemon/back/honogumab.png                     |  Bin 0 -> 267 bytes
 gfx/pokemon/back/horseab.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/horseab.pic                       |  Bin 0 -> 81 bytes
 gfx/pokemon/back/hypnob.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/hypnob.pic                        |  Bin 0 -> 142 bytes
 gfx/pokemon/back/ikarib.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/ikarib.pic                        |  Bin 0 -> 188 bytes
 gfx/pokemon/back/ikarib.png                        |  Bin 0 -> 340 bytes
 gfx/pokemon/back/ivysaurb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/ivysaurb.pic                      |  Bin 0 -> 127 bytes
 gfx/pokemon/back/jigglypuffb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/jigglypuffb.pic                   |  Bin 0 -> 57 bytes
 gfx/pokemon/back/jolteonb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/jolteonb.pic                      |  Bin 0 -> 164 bytes
 gfx/pokemon/back/jynxb.2bpp                        |  Bin 0 -> 256 bytes
 gfx/pokemon/back/jynxb.pic                         |  Bin 0 -> 106 bytes
 gfx/pokemon/back/kabutob.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/kabutob.pic                       |  Bin 0 -> 90 bytes
 gfx/pokemon/back/kabutopsb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/kabutopsb.pic                     |  Bin 0 -> 133 bytes
 gfx/pokemon/back/kadabrab.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/kadabrab.pic                      |  Bin 0 -> 147 bytes
 gfx/pokemon/back/kakunab.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/kakunab.pic                       |  Bin 0 -> 82 bytes
 gfx/pokemon/back/kangaskhanb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/kangaskhanb.pic                   |  Bin 0 -> 150 bytes
 gfx/pokemon/back/kinglerb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/kinglerb.pic                      |  Bin 0 -> 161 bytes
 gfx/pokemon/back/koffingb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/koffingb.pic                      |  Bin 0 -> 157 bytes
 gfx/pokemon/back/kotorab.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/kotorab.pic                       |  Bin 0 -> 169 bytes
 gfx/pokemon/back/kotorab.png                       |  Bin 0 -> 297 bytes
 gfx/pokemon/back/krabbyb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/krabbyb.pic                       |  Bin 0 -> 116 bytes
 gfx/pokemon/back/kyonpanb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/kyonpanb.pic                      |  Bin 0 -> 130 bytes
 gfx/pokemon/back/kyonpanb.png                      |  Bin 0 -> 279 bytes
 gfx/pokemon/back/laprasb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/laprasb.pic                       |  Bin 0 -> 131 bytes
 gfx/pokemon/back/lickitungb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/lickitungb.pic                    |  Bin 0 -> 153 bytes
 gfx/pokemon/back/machampb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/machampb.pic                      |  Bin 0 -> 124 bytes
 gfx/pokemon/back/machokeb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/machokeb.pic                      |  Bin 0 -> 144 bytes
 gfx/pokemon/back/machopb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/machopb.pic                       |  Bin 0 -> 106 bytes
 gfx/pokemon/back/madameb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/madameb.pic                       |  Bin 0 -> 135 bytes
 gfx/pokemon/back/madameb.png                       |  Bin 0 -> 302 bytes
 gfx/pokemon/back/magikarpb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/magikarpb.pic                     |  Bin 0 -> 147 bytes
 gfx/pokemon/back/magmarb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/magmarb.pic                       |  Bin 0 -> 168 bytes
 gfx/pokemon/back/magnemiteb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/magnemiteb.pic                    |  Bin 0 -> 79 bytes
 gfx/pokemon/back/magnetonb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/magnetonb.pic                     |  Bin 0 -> 131 bytes
 gfx/pokemon/back/mankeyb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/mankeyb.pic                       |  Bin 0 -> 110 bytes
 gfx/pokemon/back/marowakb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/marowakb.pic                      |  Bin 0 -> 137 bytes
 gfx/pokemon/back/meowthb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/meowthb.pic                       |  Bin 0 -> 88 bytes
 gfx/pokemon/back/metapodb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/metapodb.pic                      |  Bin 0 -> 111 bytes
 gfx/pokemon/back/mewb.2bpp                         |  Bin 0 -> 256 bytes
 gfx/pokemon/back/mewb.pic                          |  Bin 0 -> 86 bytes
 gfx/pokemon/back/mewtwob.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/mewtwob.pic                       |  Bin 0 -> 148 bytes
 gfx/pokemon/back/moltresb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/moltresb.pic                      |  Bin 0 -> 167 bytes
 gfx/pokemon/back/mr.mimeb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/mr.mimeb.pic                      |  Bin 0 -> 120 bytes
 gfx/pokemon/back/mukb.2bpp                         |  Bin 0 -> 256 bytes
 gfx/pokemon/back/mukb.pic                          |  Bin 0 -> 141 bytes
 gfx/pokemon/back/nidokingb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/nidokingb.pic                     |  Bin 0 -> 170 bytes
 gfx/pokemon/back/nidoqueenb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/nidoqueenb.pic                    |  Bin 0 -> 185 bytes
 gfx/pokemon/back/nidoranfb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/nidoranfb.pic                     |  Bin 0 -> 71 bytes
 gfx/pokemon/back/nidoranmb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/nidoranmb.pic                     |  Bin 0 -> 95 bytes
 gfx/pokemon/back/nidorinab.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/nidorinab.pic                     |  Bin 0 -> 135 bytes
 gfx/pokemon/back/nidorinob.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/nidorinob.pic                     |  Bin 0 -> 155 bytes
 gfx/pokemon/back/ninetalesb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/ninetalesb.pic                    |  Bin 0 -> 130 bytes
 gfx/pokemon/back/norowarab.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/norowarab.pic                     |  Bin 0 -> 236 bytes
 gfx/pokemon/back/norowarab.png                     |  Bin 0 -> 375 bytes
 gfx/pokemon/back/oddishb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/oddishb.pic                       |  Bin 0 -> 152 bytes
 gfx/pokemon/back/omanyteb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/omanyteb.pic                      |  Bin 0 -> 93 bytes
 gfx/pokemon/back/omastarb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/omastarb.pic                      |  Bin 0 -> 164 bytes
 gfx/pokemon/back/onixb.2bpp                        |  Bin 0 -> 256 bytes
 gfx/pokemon/back/onixb.pic                         |  Bin 0 -> 131 bytes
 gfx/pokemon/back/parasb.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/parasb.pic                        |  Bin 0 -> 118 bytes
 gfx/pokemon/back/parasectb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/parasectb.pic                     |  Bin 0 -> 126 bytes
 gfx/pokemon/back/persianb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/persianb.pic                      |  Bin 0 -> 139 bytes
 gfx/pokemon/back/pidgeotb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/pidgeotb.pic                      |  Bin 0 -> 163 bytes
 gfx/pokemon/back/pidgeottob.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/pidgeottob.pic                    |  Bin 0 -> 103 bytes
 gfx/pokemon/back/pidgeyb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/pidgeyb.pic                       |  Bin 0 -> 69 bytes
 gfx/pokemon/back/pikachub.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/pikachub.pic                      |  Bin 0 -> 120 bytes
 gfx/pokemon/back/pinsirb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/pinsirb.pic                       |  Bin 0 -> 143 bytes
 gfx/pokemon/back/plucksb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/plucksb.pic                       |  Bin 0 -> 193 bytes
 gfx/pokemon/back/plucksb.png                       |  Bin 0 -> 373 bytes
 gfx/pokemon/back/poliwagb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/poliwagb.pic                      |  Bin 0 -> 71 bytes
 gfx/pokemon/back/poliwhirlb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/poliwhirlb.pic                    |  Bin 0 -> 99 bytes
 gfx/pokemon/back/poliwrathb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/poliwrathb.pic                    |  Bin 0 -> 81 bytes
 gfx/pokemon/back/ponytab.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/ponytab.pic                       |  Bin 0 -> 136 bytes
 gfx/pokemon/back/porygonb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/porygonb.pic                      |  Bin 0 -> 96 bytes
 gfx/pokemon/back/primeapeb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/primeapeb.pic                     |  Bin 0 -> 120 bytes
 gfx/pokemon/back/psyduckb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/psyduckb.pic                      |  Bin 0 -> 107 bytes
 gfx/pokemon/back/raichub.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/raichub.pic                       |  Bin 0 -> 142 bytes
 gfx/pokemon/back/raitorab.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/raitorab.pic                      |  Bin 0 -> 115 bytes
 gfx/pokemon/back/raitorab.png                      |  Bin 0 -> 228 bytes
 gfx/pokemon/back/rapidashb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/rapidashb.pic                     |  Bin 0 -> 176 bytes
 gfx/pokemon/back/raticateb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/raticateb.pic                     |  Bin 0 -> 117 bytes
 gfx/pokemon/back/rattatab.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/rattatab.pic                      |  Bin 0 -> 57 bytes
 gfx/pokemon/back/rhydonb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/rhydonb.pic                       |  Bin 0 -> 152 bytes
 gfx/pokemon/back/rhyhornb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/rhyhornb.pic                      |  Bin 0 -> 178 bytes
 gfx/pokemon/back/sandshrewb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/sandshrewb.pic                    |  Bin 0 -> 132 bytes
 gfx/pokemon/back/sandslashb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/sandslashb.pic                    |  Bin 0 -> 153 bytes
 gfx/pokemon/back/scytherb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/scytherb.pic                      |  Bin 0 -> 164 bytes
 gfx/pokemon/back/seadrab.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/seadrab.pic                       |  Bin 0 -> 158 bytes
 gfx/pokemon/back/seakingb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/seakingb.pic                      |  Bin 0 -> 174 bytes
 gfx/pokemon/back/seelb.2bpp                        |  Bin 0 -> 256 bytes
 gfx/pokemon/back/seelb.pic                         |  Bin 0 -> 75 bytes
 gfx/pokemon/back/shellderb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/shellderb.pic                     |  Bin 0 -> 103 bytes
 gfx/pokemon/back/slowbrob.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/slowbrob.pic                      |  Bin 0 -> 164 bytes
 gfx/pokemon/back/slowpokeb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/slowpokeb.pic                     |  Bin 0 -> 110 bytes
 gfx/pokemon/back/snorlaxb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/snorlaxb.pic                      |  Bin 0 -> 76 bytes
 gfx/pokemon/back/spearowb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/spearowb.pic                      |  Bin 0 -> 79 bytes
 gfx/pokemon/back/squirtleb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/squirtleb.pic                     |  Bin 0 -> 125 bytes
 gfx/pokemon/back/starmieb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/starmieb.pic                      |  Bin 0 -> 94 bytes
 gfx/pokemon/back/staryub.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/staryub.pic                       |  Bin 0 -> 75 bytes
 gfx/pokemon/back/tangelab.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/tangelab.pic                      |  Bin 0 -> 132 bytes
 gfx/pokemon/back/taurosb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/taurosb.pic                       |  Bin 0 -> 149 bytes
 gfx/pokemon/back/tentacoolb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/tentacoolb.pic                    |  Bin 0 -> 91 bytes
 gfx/pokemon/back/tentacruelb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/tentacruelb.pic                   |  Bin 0 -> 172 bytes
 gfx/pokemon/back/tsubomittob.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/tsubomittob.pic                   |  Bin 0 -> 219 bytes
 gfx/pokemon/back/tsubomittob.png                   |  Bin 0 -> 396 bytes
 gfx/pokemon/back/turbanb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/turbanb.pic                       |  Bin 0 -> 172 bytes
 gfx/pokemon/back/turbanb.png                       |  Bin 0 -> 344 bytes
 gfx/pokemon/back/twinzb.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/twinzb.pic                        |  Bin 0 -> 178 bytes
 gfx/pokemon/back/twinzb.png                        |  Bin 0 -> 286 bytes
 gfx/pokemon/back/vaporeonb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/vaporeonb.pic                     |  Bin 0 -> 157 bytes
 gfx/pokemon/back/venomothb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/venomothb.pic                     |  Bin 0 -> 88 bytes
 gfx/pokemon/back/venonatb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/venonatb.pic                      |  Bin 0 -> 78 bytes
 gfx/pokemon/back/venusaurb.2bpp                    |  Bin 0 -> 256 bytes
 gfx/pokemon/back/venusaurb.pic                     |  Bin 0 -> 190 bytes
 gfx/pokemon/back/victreebelb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/victreebelb.pic                   |  Bin 0 -> 146 bytes
 gfx/pokemon/back/vileplumeb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/vileplumeb.pic                    |  Bin 0 -> 126 bytes
 gfx/pokemon/back/volbearb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/volbearb.pic                      |  Bin 0 -> 124 bytes
 gfx/pokemon/back/volbearb.png                      |  Bin 0 -> 269 bytes
 gfx/pokemon/back/voltorbb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/voltorbb.pic                      |  Bin 0 -> 94 bytes
 gfx/pokemon/back/vulpixb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/vulpixb.pic                       |  Bin 0 -> 101 bytes
 gfx/pokemon/back/wartortleb.2bpp                   |  Bin 0 -> 256 bytes
 gfx/pokemon/back/wartortleb.pic                    |  Bin 0 -> 149 bytes
 gfx/pokemon/back/warwolfb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/warwolfb.pic                      |  Bin 0 -> 133 bytes
 gfx/pokemon/back/warwolfb.png                      |  Bin 0 -> 302 bytes
 gfx/pokemon/back/weedleb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/weedleb.pic                       |  Bin 0 -> 83 bytes
 gfx/pokemon/back/weepinbellb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/weepinbellb.pic                   |  Bin 0 -> 123 bytes
 gfx/pokemon/back/weezingb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/weezingb.pic                      |  Bin 0 -> 168 bytes
 gfx/pokemon/back/wigglytuffb.2bpp                  |  Bin 0 -> 256 bytes
 gfx/pokemon/back/wigglytuffb.pic                   |  Bin 0 -> 114 bytes
 gfx/pokemon/back/wolfmanb.2bpp                     |  Bin 0 -> 256 bytes
 gfx/pokemon/back/wolfmanb.pic                      |  Bin 0 -> 102 bytes
 gfx/pokemon/back/wolfmanb.png                      |  Bin 0 -> 251 bytes
 gfx/pokemon/back/zapdosb.2bpp                      |  Bin 0 -> 256 bytes
 gfx/pokemon/back/zapdosb.pic                       |  Bin 0 -> 144 bytes
 gfx/pokemon/back/zubatb.2bpp                       |  Bin 0 -> 256 bytes
 gfx/pokemon/back/zubatb.pic                        |  Bin 0 -> 84 bytes
 gfx/pokemon/front/Champeon.png                     |  Bin 0 -> 1600 bytes
 gfx/pokemon/front/abra.2bpp                        |  Bin 0 -> 400 bytes
 gfx/pokemon/front/abra.pic                         |  Bin 0 -> 265 bytes
 gfx/pokemon/front/aerodactyl.2bpp                  |  Bin 0 -> 784 bytes
 gfx/pokemon/front/aerodactyl.pic                   |  Bin 0 -> 465 bytes
 gfx/pokemon/front/alakazam.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/alakazam.pic                     |  Bin 0 -> 517 bytes
 gfx/pokemon/front/animon.2bpp                      |  Bin 0 -> 576 bytes
 gfx/pokemon/front/animon.pic                       |  Bin 0 -> 175 bytes
 gfx/pokemon/front/animon.png                       |  Bin 0 -> 289 bytes
 gfx/pokemon/front/aqua.2bpp                        |  Bin 0 -> 576 bytes
 gfx/pokemon/front/aqua.pic                         |  Bin 0 -> 275 bytes
 gfx/pokemon/front/aqua.png                         |  Bin 0 -> 404 bytes
 gfx/pokemon/front/aquaria.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/aquaria.pic                      |  Bin 0 -> 513 bytes
 gfx/pokemon/front/aquaria.png                      |  Bin 0 -> 681 bytes
 gfx/pokemon/front/arbok.2bpp                       |  Bin 0 -> 784 bytes
 gfx/pokemon/front/arbok.pic                        |  Bin 0 -> 475 bytes
 gfx/pokemon/front/arcanine.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/arcanine.pic                     |  Bin 0 -> 518 bytes
 gfx/pokemon/front/articuno.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/articuno.pic                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/beedrill.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/beedrill.pic                     |  Bin 0 -> 527 bytes
 gfx/pokemon/front/bellsprout.2bpp                  |  Bin 0 -> 400 bytes
 gfx/pokemon/front/bellsprout.pic                   |  Bin 0 -> 215 bytes
 gfx/pokemon/front/blastoise.2bpp                   |  Bin 0 -> 784 bytes
 gfx/pokemon/front/blastoise.pic                    |  Bin 0 -> 529 bytes
 gfx/pokemon/front/bombseeker.2bpp                  |  Bin 0 -> 576 bytes
 gfx/pokemon/front/bombseeker.pic                   |  Bin 0 -> 299 bytes
 gfx/pokemon/front/bombseeker.png                   |  Bin 0 -> 467 bytes
 gfx/pokemon/front/bulbasaur.2bpp                   |  Bin 0 -> 400 bytes
 gfx/pokemon/front/bulbasaur.pic                    |  Bin 0 -> 228 bytes
 gfx/pokemon/front/butterfree.2bpp                  |  Bin 0 -> 784 bytes
 gfx/pokemon/front/butterfree.pic                   |  Bin 0 -> 471 bytes
 gfx/pokemon/front/caterpie.2bpp                    |  Bin 0 -> 400 bytes
 gfx/pokemon/front/caterpie.pic                     |  Bin 0 -> 227 bytes
 gfx/pokemon/front/champeon.2bpp                    |  Bin 0 -> 576 bytes
 gfx/pokemon/front/champeon.pic                     |  Bin 0 -> 429 bytes
 gfx/pokemon/front/champeon.png                     |  Bin 0 -> 557 bytes
 gfx/pokemon/front/chansey.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/chansey.pic                      |  Bin 0 -> 311 bytes
 gfx/pokemon/front/charizard.2bpp                   |  Bin 0 -> 784 bytes
 gfx/pokemon/front/charizard.pic                    |  Bin 0 -> 599 bytes
 gfx/pokemon/front/charmander.2bpp                  |  Bin 0 -> 400 bytes
 gfx/pokemon/front/charmander.pic                   |  Bin 0 -> 268 bytes
 gfx/pokemon/front/charmeleon.2bpp                  |  Bin 0 -> 576 bytes
 gfx/pokemon/front/charmeleon.pic                   |  Bin 0 -> 349 bytes
 gfx/pokemon/front/clefable.2bpp                    |  Bin 0 -> 576 bytes
 gfx/pokemon/front/clefable.pic                     |  Bin 0 -> 365 bytes
 gfx/pokemon/front/clefairy.2bpp                    |  Bin 0 -> 400 bytes
 gfx/pokemon/front/clefairy.pic                     |  Bin 0 -> 235 bytes
 gfx/pokemon/front/cloyster.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/cloyster.pic                     |  Bin 0 -> 535 bytes
 gfx/pokemon/front/cruise.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/cruise.pic                       |  Bin 0 -> 202 bytes
 gfx/pokemon/front/cruise.png                       |  Bin 0 -> 316 bytes
 gfx/pokemon/front/cubone.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/cubone.pic                       |  Bin 0 -> 283 bytes
 gfx/pokemon/front/dewgong.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/dewgong.pic                      |  Bin 0 -> 439 bytes
 gfx/pokemon/front/diglett.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/diglett.pic                      |  Bin 0 -> 158 bytes
 gfx/pokemon/front/ditto.2bpp                       |  Bin 0 -> 400 bytes
 gfx/pokemon/front/ditto.pic                        |  Bin 0 -> 160 bytes
 gfx/pokemon/front/dodrio.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/dodrio.pic                       |  Bin 0 -> 471 bytes
 gfx/pokemon/front/doduo.2bpp                       |  Bin 0 -> 576 bytes
 gfx/pokemon/front/doduo.pic                        |  Bin 0 -> 318 bytes
 gfx/pokemon/front/dragonair.2bpp                   |  Bin 0 -> 576 bytes
 gfx/pokemon/front/dragonair.pic                    |  Bin 0 -> 327 bytes
 gfx/pokemon/front/dragonite.2bpp                   |  Bin 0 -> 784 bytes
 gfx/pokemon/front/dragonite.pic                    |  Bin 0 -> 542 bytes
 gfx/pokemon/front/dratini.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/dratini.pic                      |  Bin 0 -> 225 bytes
 gfx/pokemon/front/drowzee.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/drowzee.pic                      |  Bin 0 -> 335 bytes
 gfx/pokemon/front/dugtrio.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/dugtrio.pic                      |  Bin 0 -> 352 bytes
 gfx/pokemon/front/dynabear.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/dynabear.pic                     |  Bin 0 -> 545 bytes
 gfx/pokemon/front/dynabear.png                     |  Bin 0 -> 696 bytes
 gfx/pokemon/front/eevee.2bpp                       |  Bin 0 -> 400 bytes
 gfx/pokemon/front/eevee.pic                        |  Bin 0 -> 277 bytes
 gfx/pokemon/front/ekans.2bpp                       |  Bin 0 -> 400 bytes
 gfx/pokemon/front/ekans.pic                        |  Bin 0 -> 257 bytes
 gfx/pokemon/front/electabuzz.2bpp                  |  Bin 0 -> 576 bytes
 gfx/pokemon/front/electabuzz.pic                   |  Bin 0 -> 454 bytes
 gfx/pokemon/front/electrode.2bpp                   |  Bin 0 -> 400 bytes
 gfx/pokemon/front/electrode.pic                    |  Bin 0 -> 242 bytes
 gfx/pokemon/front/exeggcute.2bpp                   |  Bin 0 -> 784 bytes
 gfx/pokemon/front/exeggcute.pic                    |  Bin 0 -> 494 bytes
 gfx/pokemon/front/exeggutor.2bpp                   |  Bin 0 -> 784 bytes
 gfx/pokemon/front/exeggutor.pic                    |  Bin 0 -> 451 bytes
 gfx/pokemon/front/farfetchd.2bpp                   |  Bin 0 -> 576 bytes
 gfx/pokemon/front/farfetchd.pic                    |  Bin 0 -> 407 bytes
 gfx/pokemon/front/fearow.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/fearow.pic                       |  Bin 0 -> 497 bytes
 gfx/pokemon/front/flareon.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/flareon.pic                      |  Bin 0 -> 353 bytes
 gfx/pokemon/front/fossilaerodactyl.2bpp            |  Bin 0 -> 784 bytes
 gfx/pokemon/front/fossilaerodactyl.pic             |  Bin 0 -> 383 bytes
 gfx/pokemon/front/fossilkabutops.2bpp              |  Bin 0 -> 576 bytes
 gfx/pokemon/front/fossilkabutops.pic               |  Bin 0 -> 403 bytes
 gfx/pokemon/front/gastly.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/gastly.pic                       |  Bin 0 -> 203 bytes
 gfx/pokemon/front/gengar.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/gengar.pic                       |  Bin 0 -> 321 bytes
 gfx/pokemon/front/geodude.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/geodude.pic                      |  Bin 0 -> 297 bytes
 gfx/pokemon/front/gloom.2bpp                       |  Bin 0 -> 576 bytes
 gfx/pokemon/front/gloom.pic                        |  Bin 0 -> 290 bytes
 gfx/pokemon/front/golbat.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/golbat.pic                       |  Bin 0 -> 390 bytes
 gfx/pokemon/front/goldeen.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/goldeen.pic                      |  Bin 0 -> 347 bytes
 gfx/pokemon/front/golduck.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/golduck.pic                      |  Bin 0 -> 493 bytes
 gfx/pokemon/front/golem.2bpp                       |  Bin 0 -> 576 bytes
 gfx/pokemon/front/golem.pic                        |  Bin 0 -> 405 bytes
 gfx/pokemon/front/graveler.2bpp                    |  Bin 0 -> 576 bytes
 gfx/pokemon/front/graveler.pic                     |  Bin 0 -> 435 bytes
 gfx/pokemon/front/grimer.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/grimer.pic                       |  Bin 0 -> 302 bytes
 gfx/pokemon/front/grotesque.2bpp                   |  Bin 0 -> 576 bytes
 gfx/pokemon/front/grotesque.pic                    |  Bin 0 -> 246 bytes
 gfx/pokemon/front/grotesque.png                    |  Bin 0 -> 369 bytes
 gfx/pokemon/front/growlithe.2bpp                   |  Bin 0 -> 400 bytes
 gfx/pokemon/front/growlithe.pic                    |  Bin 0 -> 295 bytes
 gfx/pokemon/front/gyarados.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/gyarados.pic                     |  Bin 0 -> 583 bytes
 gfx/pokemon/front/haunter.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/haunter.pic                      |  Bin 0 -> 374 bytes
 gfx/pokemon/front/hitmonchan.2bpp                  |  Bin 0 -> 576 bytes
 gfx/pokemon/front/hitmonchan.pic                   |  Bin 0 -> 309 bytes
 gfx/pokemon/front/hitmonlee.2bpp                   |  Bin 0 -> 784 bytes
 gfx/pokemon/front/hitmonlee.pic                    |  Bin 0 -> 431 bytes
 gfx/pokemon/front/honoguma.2bpp                    |  Bin 0 -> 400 bytes
 gfx/pokemon/front/honoguma.pic                     |  Bin 0 -> 273 bytes
 gfx/pokemon/front/honoguma.png                     |  Bin 0 -> 408 bytes
 gfx/pokemon/front/horsea.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/horsea.pic                       |  Bin 0 -> 242 bytes
 gfx/pokemon/front/hypno.2bpp                       |  Bin 0 -> 784 bytes
 gfx/pokemon/front/hypno.pic                        |  Bin 0 -> 439 bytes
 gfx/pokemon/front/ikari.2bpp                       |  Bin 0 -> 576 bytes
 gfx/pokemon/front/ikari.pic                        |  Bin 0 -> 277 bytes
 gfx/pokemon/front/ikari.png                        |  Bin 0 -> 391 bytes
 gfx/pokemon/front/ivysaur.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/ivysaur.pic                      |  Bin 0 -> 394 bytes
 gfx/pokemon/front/jigglypuff.2bpp                  |  Bin 0 -> 400 bytes
 gfx/pokemon/front/jigglypuff.pic                   |  Bin 0 -> 229 bytes
 gfx/pokemon/front/jolteon.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/jolteon.pic                      |  Bin 0 -> 463 bytes
 gfx/pokemon/front/jynx.2bpp                        |  Bin 0 -> 576 bytes
 gfx/pokemon/front/jynx.pic                         |  Bin 0 -> 441 bytes
 gfx/pokemon/front/kabuto.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/kabuto.pic                       |  Bin 0 -> 192 bytes
 gfx/pokemon/front/kabutops.2bpp                    |  Bin 0 -> 576 bytes
 gfx/pokemon/front/kabutops.pic                     |  Bin 0 -> 434 bytes
 gfx/pokemon/front/kadabra.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/kadabra.pic                      |  Bin 0 -> 424 bytes
 gfx/pokemon/front/kakuna.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/kakuna.pic                       |  Bin 0 -> 194 bytes
 gfx/pokemon/front/kangaskhan.2bpp                  |  Bin 0 -> 784 bytes
 gfx/pokemon/front/kangaskhan.pic                   |  Bin 0 -> 599 bytes
 gfx/pokemon/front/kingler.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/kingler.pic                      |  Bin 0 -> 512 bytes
 gfx/pokemon/front/koffing.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/koffing.pic                      |  Bin 0 -> 296 bytes
 gfx/pokemon/front/kotora.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/kotora.pic                       |  Bin 0 -> 305 bytes
 gfx/pokemon/front/kotora.png                       |  Bin 0 -> 410 bytes
 gfx/pokemon/front/krabby.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/krabby.pic                       |  Bin 0 -> 251 bytes
 gfx/pokemon/front/kyonpan.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/kyonpan.pic                      |  Bin 0 -> 351 bytes
 gfx/pokemon/front/kyonpan.png                      |  Bin 0 -> 513 bytes
 gfx/pokemon/front/lapras.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/lapras.pic                       |  Bin 0 -> 457 bytes
 gfx/pokemon/front/lickitung.2bpp                   |  Bin 0 -> 784 bytes
 gfx/pokemon/front/lickitung.pic                    |  Bin 0 -> 444 bytes
 gfx/pokemon/front/machamp.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/machamp.pic                      |  Bin 0 -> 559 bytes
 gfx/pokemon/front/machoke.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/machoke.pic                      |  Bin 0 -> 425 bytes
 gfx/pokemon/front/machop.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/machop.pic                       |  Bin 0 -> 283 bytes
 gfx/pokemon/front/madame.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/madame.pic                       |  Bin 0 -> 519 bytes
 gfx/pokemon/front/madame.png                       |  Bin 0 -> 659 bytes
 gfx/pokemon/front/magikarp.2bpp                    |  Bin 0 -> 576 bytes
 gfx/pokemon/front/magikarp.pic                     |  Bin 0 -> 370 bytes
 gfx/pokemon/front/magmar.2bpp                      |  Bin 0 -> 576 bytes
 gfx/pokemon/front/magmar.pic                       |  Bin 0 -> 430 bytes
 gfx/pokemon/front/magnemite.2bpp                   |  Bin 0 -> 400 bytes
 gfx/pokemon/front/magnemite.pic                    |  Bin 0 -> 207 bytes
 gfx/pokemon/front/magneton.2bpp                    |  Bin 0 -> 576 bytes
 gfx/pokemon/front/magneton.pic                     |  Bin 0 -> 390 bytes
 gfx/pokemon/front/mankey.2bpp                      |  Bin 0 -> 576 bytes
 gfx/pokemon/front/mankey.pic                       |  Bin 0 -> 349 bytes
 gfx/pokemon/front/marowak.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/marowak.pic                      |  Bin 0 -> 372 bytes
 gfx/pokemon/front/meowth.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/meowth.pic                       |  Bin 0 -> 289 bytes
 gfx/pokemon/front/metapod.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/metapod.pic                      |  Bin 0 -> 173 bytes
 gfx/pokemon/front/mew.2bpp                         |  Bin 0 -> 400 bytes
 gfx/pokemon/front/mew.pic                          |  Bin 0 -> 275 bytes
 gfx/pokemon/front/mewtwo.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/mewtwo.pic                       |  Bin 0 -> 494 bytes
 gfx/pokemon/front/moltres.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/moltres.pic                      |  Bin 0 -> 479 bytes
 gfx/pokemon/front/mr.mime.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/mr.mime.pic                      |  Bin 0 -> 419 bytes
 gfx/pokemon/front/muk.2bpp                         |  Bin 0 -> 784 bytes
 gfx/pokemon/front/muk.pic                          |  Bin 0 -> 393 bytes
 gfx/pokemon/front/nidoking.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/nidoking.pic                     |  Bin 0 -> 560 bytes
 gfx/pokemon/front/nidoqueen.2bpp                   |  Bin 0 -> 784 bytes
 gfx/pokemon/front/nidoqueen.pic                    |  Bin 0 -> 553 bytes
 gfx/pokemon/front/nidoranf.2bpp                    |  Bin 0 -> 400 bytes
 gfx/pokemon/front/nidoranf.pic                     |  Bin 0 -> 242 bytes
 gfx/pokemon/front/nidoranm.2bpp                    |  Bin 0 -> 400 bytes
 gfx/pokemon/front/nidoranm.pic                     |  Bin 0 -> 254 bytes
 gfx/pokemon/front/nidorina.2bpp                    |  Bin 0 -> 576 bytes
 gfx/pokemon/front/nidorina.pic                     |  Bin 0 -> 390 bytes
 gfx/pokemon/front/nidorino.2bpp                    |  Bin 0 -> 576 bytes
 gfx/pokemon/front/nidorino.pic                     |  Bin 0 -> 349 bytes
 gfx/pokemon/front/ninetales.2bpp                   |  Bin 0 -> 784 bytes
 gfx/pokemon/front/ninetales.pic                    |  Bin 0 -> 541 bytes
 gfx/pokemon/front/norowara.2bpp                    |  Bin 0 -> 576 bytes
 gfx/pokemon/front/norowara.pic                     |  Bin 0 -> 342 bytes
 gfx/pokemon/front/norowara.png                     |  Bin 0 -> 474 bytes
 gfx/pokemon/front/oddish.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/oddish.pic                       |  Bin 0 -> 224 bytes
 gfx/pokemon/front/omanyte.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/omanyte.pic                      |  Bin 0 -> 223 bytes
 gfx/pokemon/front/omastar.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/omastar.pic                      |  Bin 0 -> 407 bytes
 gfx/pokemon/front/onix.2bpp                        |  Bin 0 -> 784 bytes
 gfx/pokemon/front/onix.pic                         |  Bin 0 -> 377 bytes
 gfx/pokemon/front/paras.2bpp                       |  Bin 0 -> 400 bytes
 gfx/pokemon/front/paras.pic                        |  Bin 0 -> 266 bytes
 gfx/pokemon/front/parasect.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/parasect.pic                     |  Bin 0 -> 402 bytes
 gfx/pokemon/front/persian.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/persian.pic                      |  Bin 0 -> 431 bytes
 gfx/pokemon/front/pidgeot.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/pidgeot.pic                      |  Bin 0 -> 575 bytes
 gfx/pokemon/front/pidgeotto.2bpp                   |  Bin 0 -> 576 bytes
 gfx/pokemon/front/pidgeotto.pic                    |  Bin 0 -> 357 bytes
 gfx/pokemon/front/pidgey.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/pidgey.pic                       |  Bin 0 -> 241 bytes
 gfx/pokemon/front/pikachu.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/pikachu.pic                      |  Bin 0 -> 244 bytes
 gfx/pokemon/front/pinsir.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/pinsir.pic                       |  Bin 0 -> 539 bytes
 gfx/pokemon/front/plucks.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/plucks.pic                       |  Bin 0 -> 466 bytes
 gfx/pokemon/front/plucks.png                       |  Bin 0 -> 625 bytes
 gfx/pokemon/front/poliwag.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/poliwag.pic                      |  Bin 0 -> 227 bytes
 gfx/pokemon/front/poliwhirl.2bpp                   |  Bin 0 -> 576 bytes
 gfx/pokemon/front/poliwhirl.pic                    |  Bin 0 -> 356 bytes
 gfx/pokemon/front/poliwrath.2bpp                   |  Bin 0 -> 784 bytes
 gfx/pokemon/front/poliwrath.pic                    |  Bin 0 -> 488 bytes
 gfx/pokemon/front/ponyta.2bpp                      |  Bin 0 -> 576 bytes
 gfx/pokemon/front/ponyta.pic                       |  Bin 0 -> 384 bytes
 gfx/pokemon/front/porygon.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/porygon.pic                      |  Bin 0 -> 254 bytes
 gfx/pokemon/front/primeape.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/primeape.pic                     |  Bin 0 -> 470 bytes
 gfx/pokemon/front/psyduck.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/psyduck.pic                      |  Bin 0 -> 267 bytes
 gfx/pokemon/front/raichu.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/raichu.pic                       |  Bin 0 -> 496 bytes
 gfx/pokemon/front/raitora.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/raitora.pic                      |  Bin 0 -> 536 bytes
 gfx/pokemon/front/raitora.png                      |  Bin 0 -> 684 bytes
 gfx/pokemon/front/rapidash.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/rapidash.pic                     |  Bin 0 -> 559 bytes
 gfx/pokemon/front/raticate.2bpp                    |  Bin 0 -> 576 bytes
 gfx/pokemon/front/raticate.pic                     |  Bin 0 -> 473 bytes
 gfx/pokemon/front/rattata.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/rattata.pic                      |  Bin 0 -> 245 bytes
 gfx/pokemon/front/rhydon.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/rhydon.pic                       |  Bin 0 -> 538 bytes
 gfx/pokemon/front/rhyhorn.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/rhyhorn.pic                      |  Bin 0 -> 462 bytes
 gfx/pokemon/front/sandshrew.2bpp                   |  Bin 0 -> 400 bytes
 gfx/pokemon/front/sandshrew.pic                    |  Bin 0 -> 293 bytes
 gfx/pokemon/front/sandslash.2bpp                   |  Bin 0 -> 576 bytes
 gfx/pokemon/front/sandslash.pic                    |  Bin 0 -> 415 bytes
 gfx/pokemon/front/scyther.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/scyther.pic                      |  Bin 0 -> 522 bytes
 gfx/pokemon/front/seadra.2bpp                      |  Bin 0 -> 576 bytes
 gfx/pokemon/front/seadra.pic                       |  Bin 0 -> 382 bytes
 gfx/pokemon/front/seaking.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/seaking.pic                      |  Bin 0 -> 513 bytes
 gfx/pokemon/front/seel.2bpp                        |  Bin 0 -> 576 bytes
 gfx/pokemon/front/seel.pic                         |  Bin 0 -> 335 bytes
 gfx/pokemon/front/shellder.2bpp                    |  Bin 0 -> 400 bytes
 gfx/pokemon/front/shellder.pic                     |  Bin 0 -> 206 bytes
 gfx/pokemon/front/slowbro.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/slowbro.pic                      |  Bin 0 -> 509 bytes
 gfx/pokemon/front/slowpoke.2bpp                    |  Bin 0 -> 400 bytes
 gfx/pokemon/front/slowpoke.pic                     |  Bin 0 -> 195 bytes
 gfx/pokemon/front/snorlax.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/snorlax.pic                      |  Bin 0 -> 396 bytes
 gfx/pokemon/front/spearow.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/spearow.pic                      |  Bin 0 -> 207 bytes
 gfx/pokemon/front/squirtle.2bpp                    |  Bin 0 -> 400 bytes
 gfx/pokemon/front/squirtle.pic                     |  Bin 0 -> 243 bytes
 gfx/pokemon/front/starmie.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/starmie.pic                      |  Bin 0 -> 387 bytes
 gfx/pokemon/front/staryu.2bpp                      |  Bin 0 -> 576 bytes
 gfx/pokemon/front/staryu.pic                       |  Bin 0 -> 246 bytes
 gfx/pokemon/front/tangela.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/tangela.pic                      |  Bin 0 -> 350 bytes
 gfx/pokemon/front/tauros.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/tauros.pic                       |  Bin 0 -> 444 bytes
 gfx/pokemon/front/tentacool.2bpp                   |  Bin 0 -> 400 bytes
 gfx/pokemon/front/tentacool.pic                    |  Bin 0 -> 273 bytes
 gfx/pokemon/front/tentacruel.2bpp                  |  Bin 0 -> 576 bytes
 gfx/pokemon/front/tentacruel.pic                   |  Bin 0 -> 442 bytes
 gfx/pokemon/front/tsubomitto.2bpp                  |  Bin 0 -> 784 bytes
 gfx/pokemon/front/tsubomitto.pic                   |  Bin 0 -> 490 bytes
 gfx/pokemon/front/tsubomitto.png                   |  Bin 0 -> 622 bytes
 gfx/pokemon/front/turban.2bpp                      |  Bin 0 -> 576 bytes
 gfx/pokemon/front/turban.pic                       |  Bin 0 -> 342 bytes
 gfx/pokemon/front/turban.png                       |  Bin 0 -> 472 bytes
 gfx/pokemon/front/twinz.2bpp                       |  Bin 0 -> 576 bytes
 gfx/pokemon/front/twinz.pic                        |  Bin 0 -> 369 bytes
 gfx/pokemon/front/twinz.png                        |  Bin 0 -> 485 bytes
 gfx/pokemon/front/vaporeon.2bpp                    |  Bin 0 -> 576 bytes
 gfx/pokemon/front/vaporeon.pic                     |  Bin 0 -> 412 bytes
 gfx/pokemon/front/venomoth.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/venomoth.pic                     |  Bin 0 -> 486 bytes
 gfx/pokemon/front/venonat.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/venonat.pic                      |  Bin 0 -> 249 bytes
 gfx/pokemon/front/venusaur.2bpp                    |  Bin 0 -> 784 bytes
 gfx/pokemon/front/venusaur.pic                     |  Bin 0 -> 544 bytes
 gfx/pokemon/front/victreebel.2bpp                  |  Bin 0 -> 784 bytes
 gfx/pokemon/front/victreebel.pic                   |  Bin 0 -> 471 bytes
 gfx/pokemon/front/vileplume.2bpp                   |  Bin 0 -> 784 bytes
 gfx/pokemon/front/vileplume.pic                    |  Bin 0 -> 295 bytes
 gfx/pokemon/front/volbear.2bpp                     |  Bin 0 -> 576 bytes
 gfx/pokemon/front/volbear.pic                      |  Bin 0 -> 361 bytes
 gfx/pokemon/front/volbear.png                      |  Bin 0 -> 520 bytes
 gfx/pokemon/front/voltorb.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/voltorb.pic                      |  Bin 0 -> 177 bytes
 gfx/pokemon/front/vulpix.2bpp                      |  Bin 0 -> 576 bytes
 gfx/pokemon/front/vulpix.pic                       |  Bin 0 -> 352 bytes
 gfx/pokemon/front/wartortle.2bpp                   |  Bin 0 -> 576 bytes
 gfx/pokemon/front/wartortle.pic                    |  Bin 0 -> 390 bytes
 gfx/pokemon/front/warwolf.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/warwolf.pic                      |  Bin 0 -> 515 bytes
 gfx/pokemon/front/warwolf.png                      |  Bin 0 -> 661 bytes
 gfx/pokemon/front/weedle.2bpp                      |  Bin 0 -> 400 bytes
 gfx/pokemon/front/weedle.pic                       |  Bin 0 -> 178 bytes
 gfx/pokemon/front/weepinbell.2bpp                  |  Bin 0 -> 576 bytes
 gfx/pokemon/front/weepinbell.pic                   |  Bin 0 -> 271 bytes
 gfx/pokemon/front/weezing.2bpp                     |  Bin 0 -> 784 bytes
 gfx/pokemon/front/weezing.pic                      |  Bin 0 -> 354 bytes
 gfx/pokemon/front/wigglytuff.2bpp                  |  Bin 0 -> 576 bytes
 gfx/pokemon/front/wigglytuff.pic                   |  Bin 0 -> 385 bytes
 gfx/pokemon/front/wolfman.2bpp                     |  Bin 0 -> 400 bytes
 gfx/pokemon/front/wolfman.pic                      |  Bin 0 -> 269 bytes
 gfx/pokemon/front/wolfman.png                      |  Bin 0 -> 387 bytes
 gfx/pokemon/front/zapdos.2bpp                      |  Bin 0 -> 784 bytes
 gfx/pokemon/front/zapdos.pic                       |  Bin 0 -> 488 bytes
 gfx/pokemon/front/zubat.2bpp                       |  Bin 0 -> 400 bytes
 gfx/pokemon/front/zubat.pic                        |  Bin 0 -> 224 bytes
 gfx/printer/01.2bpp                                |  Bin 0 -> 32 bytes
 gfx/printer/hp.1bpp                                |  Bin 0 -> 8 bytes
 gfx/printer/lv.1bpp                                |  Bin 0 -> 8 bytes
 gfx/sgb/border.2bpp                                |  Bin 0 -> 1184 bytes
 gfx/slots/slots_1.2bpp                             |  Bin 0 -> 592 bytes
 gfx/slots/slots_2.2bpp                             |  Bin 0 -> 384 bytes
 gfx/splash/copyright.2bpp                          |  Bin 0 -> 304 bytes
 gfx/splash/falling_star.2bpp                       |  Bin 0 -> 16 bytes
 gfx/splash/gamefreak_logo.2bpp                     |  Bin 0 -> 96 bytes
 gfx/splash/gamefreak_presents.2bpp                 |  Bin 0 -> 208 bytes
 gfx/sprites.asm                                    |   72 +-
 gfx/sprites/agatha.2bpp                            |  Bin 0 -> 384 bytes
 gfx/sprites/arena_r.2bpp                           |  Bin 0 -> 64 bytes
 gfx/sprites/arena_r.png                            |  Bin 0 -> 113 bytes
 gfx/sprites/arena_tl.2bpp                          |  Bin 0 -> 64 bytes
 gfx/sprites/arena_tl.png                           |  Bin 0 -> 135 bytes
 gfx/sprites/arena_top.2bpp                         |  Bin 0 -> 64 bytes
 gfx/sprites/arena_top.png                          |  Bin 0 -> 159 bytes
 gfx/sprites/arena_tr.2bpp                          |  Bin 0 -> 64 bytes
 gfx/sprites/arena_tr.png                           |  Bin 0 -> 136 bytes
 gfx/sprites/balding_guy.2bpp                       |  Bin 0 -> 192 bytes
 gfx/sprites/beauty.2bpp                            |  Bin 0 -> 384 bytes
 gfx/sprites/bike_shop_clerk.2bpp                   |  Bin 0 -> 192 bytes
 gfx/sprites/biker.2bpp                             |  Bin 0 -> 384 bytes
 gfx/sprites/bird.2bpp                              |  Bin 0 -> 384 bytes
 gfx/sprites/blue.2bpp                              |  Bin 0 -> 384 bytes
 gfx/sprites/boulder.2bpp                           |  Bin 0 -> 64 bytes
 gfx/sprites/brunette_girl.2bpp                     |  Bin 0 -> 384 bytes
 gfx/sprites/bruno.2bpp                             |  Bin 0 -> 384 bytes
 gfx/sprites/bulbasaur.2bpp                         |  Bin 0 -> 192 bytes
 gfx/sprites/cable_wall_sign.2bpp                   |  Bin 0 -> 64 bytes
 gfx/sprites/cable_wall_sign.png                    |  Bin 0 -> 145 bytes
 gfx/sprites/captain.2bpp                           |  Bin 0 -> 192 bytes
 gfx/sprites/channeler.2bpp                         |  Bin 0 -> 384 bytes
 gfx/sprites/chansey.2bpp                           |  Bin 0 -> 192 bytes
 gfx/sprites/clerk.2bpp                             |  Bin 0 -> 192 bytes
 gfx/sprites/clipboard.2bpp                         |  Bin 0 -> 64 bytes
 gfx/sprites/club_stool.2bpp                        |  Bin 0 -> 64 bytes
 gfx/sprites/club_stool.png                         |  Bin 0 -> 144 bytes
 gfx/sprites/cook.2bpp                              |  Bin 0 -> 384 bytes
 gfx/sprites/cooltrainer_f.2bpp                     |  Bin 0 -> 384 bytes
 gfx/sprites/cooltrainer_m.2bpp                     |  Bin 0 -> 384 bytes
 gfx/sprites/daisy.2bpp                             |  Bin 0 -> 384 bytes
 gfx/sprites/fairy.2bpp                             |  Bin 0 -> 384 bytes
 gfx/sprites/fisher.2bpp                            |  Bin 0 -> 384 bytes
 gfx/sprites/fishing_guru.2bpp                      |  Bin 0 -> 192 bytes
 gfx/sprites/fossil.2bpp                            |  Bin 0 -> 64 bytes
 gfx/sprites/gambler.2bpp                           |  Bin 0 -> 384 bytes
 gfx/sprites/gambler_asleep.2bpp                    |  Bin 0 -> 64 bytes
 gfx/sprites/gameboy_kid.2bpp                       |  Bin 0 -> 192 bytes
 gfx/sprites/gentleman.2bpp                         |  Bin 0 -> 384 bytes
 gfx/sprites/giovanni.2bpp                          |  Bin 0 -> 384 bytes
 gfx/sprites/girl.2bpp                              |  Bin 0 -> 384 bytes
 gfx/sprites/gramps.2bpp                            |  Bin 0 -> 192 bytes
 gfx/sprites/granny.2bpp                            |  Bin 0 -> 192 bytes
 gfx/sprites/guard.2bpp                             |  Bin 0 -> 192 bytes
 gfx/sprites/gym_guide.2bpp                         |  Bin 0 -> 192 bytes
 gfx/sprites/hiker.2bpp                             |  Bin 0 -> 384 bytes
 gfx/sprites/james.2bpp                             |  Bin 0 -> 384 bytes
 gfx/sprites/jessie.2bpp                            |  Bin 0 -> 384 bytes
 gfx/sprites/jigglypuff.2bpp                        |  Bin 0 -> 192 bytes
 gfx/sprites/koga.2bpp                              |  Bin 0 -> 384 bytes
 gfx/sprites/lance.2bpp                             |  Bin 0 -> 384 bytes
 gfx/sprites/link_console_l.2bpp                    |  Bin 0 -> 64 bytes
 gfx/sprites/link_console_l.png                     |  Bin 0 -> 160 bytes
 gfx/sprites/link_console_r.2bpp                    |  Bin 0 -> 64 bytes
 gfx/sprites/link_console_r.png                     |  Bin 0 -> 159 bytes
 gfx/sprites/link_receptionist.2bpp                 |  Bin 0 -> 192 bytes
 gfx/sprites/little_boy.2bpp                        |  Bin 0 -> 192 bytes
 gfx/sprites/little_girl.2bpp                       |  Bin 0 -> 384 bytes
 gfx/sprites/lorelei.2bpp                           |  Bin 0 -> 384 bytes
 gfx/sprites/magenta.2bpp                           |  Bin 0 -> 384 bytes
 gfx/sprites/magenta.png                            |  Bin 0 -> 1194 bytes
 gfx/sprites/magenta_bike.2bpp                      |  Bin 0 -> 384 bytes
 gfx/sprites/magenta_bike.png                       |  Bin 0 -> 1255 bytes
 gfx/sprites/middle_aged_man.2bpp                   |  Bin 0 -> 384 bytes
 gfx/sprites/middle_aged_woman.2bpp                 |  Bin 0 -> 384 bytes
 gfx/sprites/mom.2bpp                               |  Bin 0 -> 192 bytes
 gfx/sprites/monster.2bpp                           |  Bin 0 -> 384 bytes
 gfx/sprites/mr_fuji.2bpp                           |  Bin 0 -> 384 bytes
 gfx/sprites/nurse.2bpp                             |  Bin 0 -> 256 bytes
 gfx/sprites/oak.2bpp                               |  Bin 0 -> 384 bytes
 gfx/sprites/oddish.2bpp                            |  Bin 0 -> 192 bytes
 gfx/sprites/officer_jenny.2bpp                     |  Bin 0 -> 384 bytes
 gfx/sprites/old_amber.2bpp                         |  Bin 0 -> 64 bytes
 gfx/sprites/paper.2bpp                             |  Bin 0 -> 64 bytes
 gfx/sprites/pikachu.2bpp                           |  Bin 0 -> 384 bytes
 gfx/sprites/poke_ball.2bpp                         |  Bin 0 -> 64 bytes
 gfx/sprites/pokedex.2bpp                           |  Bin 0 -> 64 bytes
 gfx/sprites/question_mark.2bpp                     |  Bin 0 -> 64 bytes
 gfx/sprites/red.2bpp                               |  Bin 0 -> 384 bytes
 gfx/sprites/red_bike.2bpp                          |  Bin 0 -> 384 bytes
 gfx/sprites/rocker.2bpp                            |  Bin 0 -> 384 bytes
 gfx/sprites/rocket.2bpp                            |  Bin 0 -> 384 bytes
 gfx/sprites/safari_zone_worker.2bpp                |  Bin 0 -> 192 bytes
 gfx/sprites/sailor.2bpp                            |  Bin 0 -> 384 bytes
 gfx/sprites/sandshrew.2bpp                         |  Bin 0 -> 192 bytes
 gfx/sprites/scientist.2bpp                         |  Bin 0 -> 384 bytes
 gfx/sprites/seel.2bpp                              |  Bin 0 -> 384 bytes
 gfx/sprites/silph_president.2bpp                   |  Bin 0 -> 192 bytes
 gfx/sprites/silph_worker_f.2bpp                    |  Bin 0 -> 384 bytes
 gfx/sprites/silph_worker_m.2bpp                    |  Bin 0 -> 192 bytes
 gfx/sprites/snorlax.2bpp                           |  Bin 0 -> 64 bytes
 gfx/sprites/super_nerd.2bpp                        |  Bin 0 -> 384 bytes
 gfx/sprites/surfing_pikachu.2bpp                   |  Bin 0 -> 384 bytes
 gfx/sprites/swimmer.2bpp                           |  Bin 0 -> 384 bytes
 gfx/sprites/waiter.2bpp                            |  Bin 0 -> 384 bytes
 gfx/sprites/warden.2bpp                            |  Bin 0 -> 192 bytes
 gfx/sprites/youngster.2bpp                         |  Bin 0 -> 384 bytes
 gfx/surfing_pikachu.asm                            |    8 +-
 gfx/surfing_pikachu/surfing_pikachu_1a.2bpp        |  Bin 0 -> 1040 bytes
 gfx/surfing_pikachu/surfing_pikachu_1b.2bpp        |  Bin 0 -> 4096 bytes
 gfx/surfing_pikachu/surfing_pikachu_1c.2bpp        |  Bin 0 -> 2224 bytes
 gfx/surfing_pikachu/surfing_pikachu_2.2bpp         |  Bin 0 -> 1536 bytes
 gfx/tilesets.asm                                   |    6 +
 gfx/tilesets/beach_house.2bpp                      |  Bin 0 -> 1152 bytes
 gfx/tilesets/cavern.2bpp                           |  Bin 0 -> 1056 bytes
 gfx/tilesets/cemetery.2bpp                         |  Bin 0 -> 1472 bytes
 gfx/tilesets/club.2bpp                             |  Bin 0 -> 1200 bytes
 gfx/tilesets/facility.2bpp                         |  Bin 0 -> 1536 bytes
 gfx/tilesets/flower/flower1.2bpp                   |  Bin 0 -> 16 bytes
 gfx/tilesets/flower/flower2.2bpp                   |  Bin 0 -> 16 bytes
 gfx/tilesets/flower/flower3.2bpp                   |  Bin 0 -> 16 bytes
 gfx/tilesets/forest.2bpp                           |  Bin 0 -> 1536 bytes
 gfx/tilesets/gate.2bpp                             |  Bin 0 -> 1520 bytes
 gfx/tilesets/gym.2bpp                              |  Bin 0 -> 1536 bytes
 gfx/tilesets/house.2bpp                            |  Bin 0 -> 1504 bytes
 gfx/tilesets/interior.2bpp                         |  Bin 0 -> 1520 bytes
 gfx/tilesets/lab.2bpp                              |  Bin 0 -> 1472 bytes
 gfx/tilesets/lobby.2bpp                            |  Bin 0 -> 1504 bytes
 gfx/tilesets/mansion.2bpp                          |  Bin 0 -> 1504 bytes
 gfx/tilesets/overworld.2bpp                        |  Bin 0 -> 1504 bytes
 gfx/tilesets/plateau.2bpp                          |  Bin 0 -> 1120 bytes
 gfx/tilesets/pokecenter.2bpp                       |  Bin 0 -> 1536 bytes
 gfx/tilesets/pokecenter_netcafe.2bpp               |  Bin 0 -> 1536 bytes
 gfx/tilesets/pokecenter_netcafe.png                |  Bin 0 -> 1567 bytes
 gfx/tilesets/reds_house.2bpp                       |  Bin 0 -> 1168 bytes
 gfx/tilesets/ship.2bpp                             |  Bin 0 -> 1440 bytes
 gfx/tilesets/ship_port.2bpp                        |  Bin 0 -> 1504 bytes
 gfx/tilesets/underground.2bpp                      |  Bin 0 -> 400 bytes
 gfx/title/blue_version.1bpp                        |  Bin 0 -> 80 bytes
 gfx/title/blue_version.png                         |  Bin 116 -> 150 bytes
 gfx/title/gamefreak_inc.2bpp                       |  Bin 0 -> 144 bytes
 gfx/title/magenta_placeholder.2bpp                 |  Bin 0 -> 784 bytes
 gfx/title/magenta_placeholder.png                  |  Bin 0 -> 739 bytes
 gfx/title/nine.2bpp                                |  Bin 0 -> 16 bytes
 gfx/title/pikachu.tilemap                          |  Bin 108 -> 108 bytes
 gfx/title/pikachu_bg.2bpp                          |  Bin 0 -> 1024 bytes
 gfx/title/pikachu_bg.png                           |  Bin 528 -> 464 bytes
 gfx/title/pikachu_ob.2bpp                          |  Bin 0 -> 192 bytes
 gfx/title/pikachu_ob.png                           |  Bin 144 -> 80 bytes
 gfx/title/player.2bpp                              |  Bin 0 -> 560 bytes
 gfx/title/player.png                               |  Bin 450 -> 453 bytes
 gfx/title/pokemon_logo.2bpp                        |  Bin 0 -> 1760 bytes
 gfx/title/pokemon_logo.png                         |  Bin 1253 -> 1128 bytes
 gfx/title/pokemon_logo_corner.2bpp                 |  Bin 0 -> 48 bytes
 gfx/title/pokemon_logo_japan.2bpp                  |  Bin 0 -> 1536 bytes
 gfx/town_map/mon_nest_icon.1bpp                    |  Bin 0 -> 8 bytes
 gfx/town_map/town_map.2bpp                         |  Bin 0 -> 256 bytes
 gfx/town_map/town_map_cursor.1bpp                  |  Bin 0 -> 32 bytes
 gfx/town_map/up_arrow.1bpp                         |  Bin 0 -> 8 bytes
 gfx/trade/bubble.2bpp                              |  Bin 0 -> 128 bytes
 gfx/trade/cable_ball.2bpp                          |  Bin 0 -> 64 bytes
 gfx/trade/game_boy.2bpp                            |  Bin 0 -> 544 bytes
 gfx/trade/link_cable.2bpp                          |  Bin 0 -> 240 bytes
 gfx/trainer_card.asm                               |    2 -
 gfx/trainer_card/badge_numbers.2bpp                |  Bin 0 -> 128 bytes
 gfx/trainer_card/badges.2bpp                       |  Bin 0 -> 1024 bytes
 gfx/trainer_card/badges.png                        |  Bin 919 -> 2655 bytes
 gfx/trainer_card/blank_leader_names.png            |  Bin 73 -> 0 bytes
 gfx/trainer_card/circle_tile.2bpp                  |  Bin 0 -> 16 bytes
 gfx/trainer_card/trainer_info.2bpp                 |  Bin 0 -> 144 bytes
 gfx/trainers/agatha.2bpp                           |  Bin 0 -> 784 bytes
 gfx/trainers/agatha.pic                            |  Bin 0 -> 305 bytes
 gfx/trainers/beauty.2bpp                           |  Bin 0 -> 784 bytes
 gfx/trainers/beauty.pic                            |  Bin 0 -> 329 bytes
 gfx/trainers/biker.2bpp                            |  Bin 0 -> 784 bytes
 gfx/trainers/biker.pic                             |  Bin 0 -> 467 bytes
 gfx/trainers/birdkeeper.2bpp                       |  Bin 0 -> 784 bytes
 gfx/trainers/birdkeeper.pic                        |  Bin 0 -> 411 bytes
 gfx/trainers/blackbelt.2bpp                        |  Bin 0 -> 784 bytes
 gfx/trainers/blackbelt.pic                         |  Bin 0 -> 467 bytes
 gfx/trainers/blaine.2bpp                           |  Bin 0 -> 784 bytes
 gfx/trainers/blaine.pic                            |  Bin 0 -> 258 bytes
 gfx/trainers/blue.2bpp                             |  Bin 0 -> 784 bytes
 gfx/trainers/blue.pic                              |  Bin 0 -> 277 bytes
 gfx/trainers/blue.png                              |  Bin 0 -> 418 bytes
 gfx/trainers/brock.2bpp                            |  Bin 0 -> 784 bytes
 gfx/trainers/brock.pic                             |  Bin 0 -> 251 bytes
 gfx/trainers/bruno.2bpp                            |  Bin 0 -> 784 bytes
 gfx/trainers/bruno.pic                             |  Bin 0 -> 507 bytes
 gfx/trainers/bugcatcher.2bpp                       |  Bin 0 -> 784 bytes
 gfx/trainers/bugcatcher.pic                        |  Bin 0 -> 314 bytes
 gfx/trainers/burglar.2bpp                          |  Bin 0 -> 784 bytes
 gfx/trainers/burglar.pic                           |  Bin 0 -> 377 bytes
 gfx/trainers/channeler.2bpp                        |  Bin 0 -> 784 bytes
 gfx/trainers/channeler.pic                         |  Bin 0 -> 461 bytes
 gfx/trainers/cooltrainerf.2bpp                     |  Bin 0 -> 784 bytes
 gfx/trainers/cooltrainerf.pic                      |  Bin 0 -> 389 bytes
 gfx/trainers/cooltrainerm.2bpp                     |  Bin 0 -> 784 bytes
 gfx/trainers/cooltrainerm.pic                      |  Bin 0 -> 393 bytes
 gfx/trainers/cueball.2bpp                          |  Bin 0 -> 784 bytes
 gfx/trainers/cueball.pic                           |  Bin 0 -> 466 bytes
 gfx/trainers/engineer.2bpp                         |  Bin 0 -> 784 bytes
 gfx/trainers/engineer.pic                          |  Bin 0 -> 381 bytes
 gfx/trainers/erika.2bpp                            |  Bin 0 -> 784 bytes
 gfx/trainers/erika.pic                             |  Bin 0 -> 284 bytes
 gfx/trainers/fisher.2bpp                           |  Bin 0 -> 784 bytes
 gfx/trainers/fisher.pic                            |  Bin 0 -> 428 bytes
 gfx/trainers/gambler.2bpp                          |  Bin 0 -> 784 bytes
 gfx/trainers/gambler.pic                           |  Bin 0 -> 446 bytes
 gfx/trainers/gentleman.2bpp                        |  Bin 0 -> 784 bytes
 gfx/trainers/gentleman.pic                         |  Bin 0 -> 255 bytes
 gfx/trainers/giovanni.2bpp                         |  Bin 0 -> 784 bytes
 gfx/trainers/giovanni.pic                          |  Bin 0 -> 225 bytes
 gfx/trainers/green.2bpp                            |  Bin 0 -> 784 bytes
 gfx/trainers/green.pic                             |  Bin 0 -> 272 bytes
 gfx/trainers/green.png                             |  Bin 0 -> 573 bytes
 gfx/trainers/hiker.2bpp                            |  Bin 0 -> 784 bytes
 gfx/trainers/hiker.pic                             |  Bin 0 -> 471 bytes
 gfx/trainers/jessiejames.2bpp                      |  Bin 0 -> 784 bytes
 gfx/trainers/jessiejames.pic                       |  Bin 0 -> 504 bytes
 gfx/trainers/jr.trainerf.2bpp                      |  Bin 0 -> 784 bytes
 gfx/trainers/jr.trainerf.pic                       |  Bin 0 -> 321 bytes
 gfx/trainers/jr.trainerm.2bpp                      |  Bin 0 -> 784 bytes
 gfx/trainers/jr.trainerm.pic                       |  Bin 0 -> 312 bytes
 gfx/trainers/juggler.2bpp                          |  Bin 0 -> 784 bytes
 gfx/trainers/juggler.pic                           |  Bin 0 -> 465 bytes
 gfx/trainers/koga.2bpp                             |  Bin 0 -> 784 bytes
 gfx/trainers/koga.pic                              |  Bin 0 -> 378 bytes
 gfx/trainers/lance.2bpp                            |  Bin 0 -> 784 bytes
 gfx/trainers/lance.pic                             |  Bin 0 -> 354 bytes
 gfx/trainers/lass.2bpp                             |  Bin 0 -> 784 bytes
 gfx/trainers/lass.pic                              |  Bin 0 -> 219 bytes
 gfx/trainers/lorelei.2bpp                          |  Bin 0 -> 784 bytes
 gfx/trainers/lorelei.pic                           |  Bin 0 -> 299 bytes
 gfx/trainers/lt.surge.2bpp                         |  Bin 0 -> 784 bytes
 gfx/trainers/lt.surge.pic                          |  Bin 0 -> 389 bytes
 gfx/trainers/misty.2bpp                            |  Bin 0 -> 784 bytes
 gfx/trainers/misty.pic                             |  Bin 0 -> 268 bytes
 gfx/trainers/officer_jenny.2bpp                    |  Bin 0 -> 784 bytes
 gfx/trainers/officer_jenny.pic                     |  Bin 0 -> 298 bytes
 gfx/trainers/officer_jenny.png                     |  Bin 0 -> 447 bytes
 gfx/trainers/pokemaniac.2bpp                       |  Bin 0 -> 784 bytes
 gfx/trainers/pokemaniac.pic                        |  Bin 0 -> 296 bytes
 gfx/trainers/prof.oak.2bpp                         |  Bin 0 -> 784 bytes
 gfx/trainers/prof.oak.pic                          |  Bin 0 -> 286 bytes
 gfx/trainers/psychic.2bpp                          |  Bin 0 -> 784 bytes
 gfx/trainers/psychic.pic                           |  Bin 0 -> 283 bytes
 gfx/trainers/red.2bpp                              |  Bin 0 -> 784 bytes
 gfx/trainers/red.pic                               |  Bin 0 -> 255 bytes
 gfx/trainers/red.png                               |  Bin 0 -> 414 bytes
 gfx/trainers/rival1.2bpp                           |  Bin 0 -> 784 bytes
 gfx/trainers/rival1.pic                            |  Bin 0 -> 204 bytes
 gfx/trainers/rival1.png                            |  Bin 378 -> 386 bytes
 gfx/trainers/rival2.2bpp                           |  Bin 0 -> 784 bytes
 gfx/trainers/rival2.pic                            |  Bin 0 -> 259 bytes
 gfx/trainers/rival2.png                            |  Bin 445 -> 431 bytes
 gfx/trainers/rival3.2bpp                           |  Bin 0 -> 784 bytes
 gfx/trainers/rival3.pic                            |  Bin 0 -> 253 bytes
 gfx/trainers/rival3.png                            |  Bin 418 -> 1212 bytes
 gfx/trainers/rocker.2bpp                           |  Bin 0 -> 784 bytes
 gfx/trainers/rocker.pic                            |  Bin 0 -> 314 bytes
 gfx/trainers/rocket.2bpp                           |  Bin 0 -> 784 bytes
 gfx/trainers/rocket.pic                            |  Bin 0 -> 406 bytes
 gfx/trainers/sabrina.2bpp                          |  Bin 0 -> 784 bytes
 gfx/trainers/sabrina.pic                           |  Bin 0 -> 382 bytes
 gfx/trainers/sailor.2bpp                           |  Bin 0 -> 784 bytes
 gfx/trainers/sailor.pic                            |  Bin 0 -> 373 bytes
 gfx/trainers/scientist.2bpp                        |  Bin 0 -> 784 bytes
 gfx/trainers/scientist.pic                         |  Bin 0 -> 321 bytes
 gfx/trainers/supernerd.2bpp                        |  Bin 0 -> 784 bytes
 gfx/trainers/supernerd.pic                         |  Bin 0 -> 246 bytes
 gfx/trainers/swimmer.2bpp                          |  Bin 0 -> 784 bytes
 gfx/trainers/swimmer.pic                           |  Bin 0 -> 284 bytes
 gfx/trainers/tamer.2bpp                            |  Bin 0 -> 784 bytes
 gfx/trainers/tamer.pic                             |  Bin 0 -> 397 bytes
 gfx/trainers/youngster.2bpp                        |  Bin 0 -> 784 bytes
 gfx/trainers/youngster.pic                         |  Bin 0 -> 198 bytes
 home/.pikachu.asm.kate-swp                         |  Bin 0 -> 857 bytes
 home/.pokemon.asm.kate-swp                         |  Bin 0 -> 255 bytes
 home/.text_script.asm.kate-swp                     |  Bin 0 -> 171 bytes
 home/header.asm                                    |    5 +-
 home/load_font.asm                                 |   36 +-
 home/map_objects.asm                               |   32 +-
 home/names2.asm                                    |   16 +-
 home/overworld.asm                                 |   91 +-
 home/overworld_text.asm                            |   18 +
 home/pics.asm                                      |   10 +-
 home/pikachu.asm                                   |   50 +-
 home/pikachu_cries.asm                             |    4 +-
 home/pokemon.asm                                   |   11 +-
 home/serial.asm                                    |   11 +-
 home/text_script.asm                               |    6 +-
 home/trainers.asm                                  |    9 +-
 home/trainers2.asm                                 |    2 +-
 install.sh                                         |  318 ++++++
 layout.link                                        |   54 +-
 macros/.farcall.asm.kate-swp                       |  Bin 0 -> 306 bytes
 macros/.pikachu.asm.kate-swp                       |  Bin 0 -> 130 bytes
 macros/farcall.asm                                 |   20 +-
 macros/pikachu.asm                                 |    8 +-
 main.asm                                           |  154 ++-
 maps.asm                                           |  135 ++-
 maps/BillsHouse.blk                                |  Bin 16 -> 17 bytes
 maps/BondBridge.blk                                |  Bin 0 -> 320 bytes
 maps/CapeBrink.blk                                 |  Bin 0 -> 140 bytes
 maps/CeladonPokecenter.blk                         |  Bin 28 -> 28 bytes
 maps/CeruleanPokecenter.blk                        |  Bin 28 -> 28 bytes
 maps/CinnabarPokecenter.blk                        |  Bin 28 -> 28 bytes
 maps/Colosseum.blk                                 |  Bin 20 -> 40 bytes
 maps/DottedHole.blk                                |  Bin 0 -> 100 bytes
 maps/FarawayIslandExterior.blk                     |  Bin 0 -> 225 bytes
 maps/FarawayIslandInterior.blk                     |  Bin 0 -> 35 bytes
 maps/FiveIsland.blk                                |  Bin 0 -> 240 bytes
 maps/FiveIsleMeadow.blk                            |  Bin 0 -> 324 bytes
 maps/FourIsland.blk                                |  Bin 0 -> 240 bytes
 maps/FourIslandHouse.blk                           |  Bin 0 -> 28 bytes
 maps/FuchsiaPokecenter.blk                         |  Bin 28 -> 28 bytes
 maps/IcefallCave.blk                               |  Bin 0 -> 144 bytes
 maps/IndigoPlateauLobby.blk                        |  Bin 48 -> 25 bytes
 maps/KindleRoad.blk                                |  Bin 0 -> 270 bytes
 maps/LavenderPokecenter.blk                        |  Bin 28 -> 28 bytes
 maps/LostCave.blk                                  |  Bin 0 -> 100 bytes
 maps/{LoreleisRoom.blk => MistysRoom.blk}          |  Bin
 maps/MtEmberExterior.blk                           |  Bin 0 -> 288 bytes
 maps/MtEmberInterior.blk                           |  Bin 0 -> 100 bytes
 maps/MtMoonPokecenter.blk                          |  Bin 28 -> 28 bytes
 maps/OneIsland.blk                                 |  Bin 0 -> 240 bytes
 maps/OneIslandPC.blk                               |  Bin 0 -> 28 bytes
 maps/PewterPokecenter.blk                          |  Bin 28 -> 28 bytes
 maps/RockTunnelPokecenter.blk                      |  Bin 28 -> 28 bytes
 maps/RocketWarehouse.blk                           |  Bin 0 -> 100 bytes
 maps/SaffronPokecenter.blk                         |  Bin 28 -> 28 bytes
 maps/SevaultCanyon.blk                             |  Bin 0 -> 336 bytes
 maps/SevenIsland.blk                               |  Bin 0 -> 240 bytes
 maps/SeviiMart.blk                                 |  Bin 0 -> 16 bytes
 maps/SeviiPokecenter.blk                           |  Bin 0 -> 28 bytes
 maps/SixIsland.blk                                 |  Bin 0 -> 240 bytes
 maps/TanobyRuins.blk                               |  Bin 0 -> 100 bytes
 maps/ThreeIsland.blk                               |  Bin 0 -> 288 bytes
 maps/TwoIsland.blk                                 |  Bin 0 -> 210 bytes
 maps/TwoIslandHouse.blk                            |  Bin 0 -> 28 bytes
 maps/UnusedPokecenterCopy.blk                      |  Bin 28 -> 28 bytes
 maps/VermilionPokecenter.blk                       |  Bin 28 -> 28 bytes
 maps/ViridianPokecenter.blk                        |  Bin 28 -> 28 bytes
 maps/WaterPath.blk                                 |  Bin 0 -> 308 bytes
 part2a_blk.py                                      |   86 ++
 ram/hram.asm                                       |    2 +-
 ram/sram.asm                                       |    3 +-
 ram/wram.asm                                       |   98 +-
 scripts/.CeladonMansion1F.asm.kate-swp             |  Bin 0 -> 91 bytes
 scripts/.CeladonMansion1F_2.asm.kate-swp           |  Bin 0 -> 306 bytes
 scripts/.CeruleanMelaniesHouse.asm.kate-swp        |  Bin 0 -> 91 bytes
 scripts/.CinnabarGym.asm.kate-swp                  |  Bin 0 -> 747 bytes
 scripts/.Daycare.asm.kate-swp                      |  Bin 0 -> 291 bytes
 scripts/.GameCorner.asm.kate-swp                   |  Bin 0 -> 86 bytes
 scripts/.GameCorner_2.asm.kate-swp                 |  Bin 0 -> 357 bytes
 scripts/.MtMoonB2F_2.asm.kate-swp                  |  Bin 0 -> 207 bytes
 scripts/.Museum2F.asm.kate-swp                     |  Bin 0 -> 174 bytes
 scripts/.OaksLab.asm.kate-swp                      |  Bin 0 -> 282 bytes
 scripts/.PewterGym.asm.kate-swp                    |  Bin 0 -> 129 bytes
 scripts/.PewterPokecenter_2.asm.kate-swp           |  Bin 0 -> 167 bytes
 scripts/.PokemonTower2F_2.asm.kate-swp             |  Bin 0 -> 357 bytes
 scripts/.ViridianCity_2.asm.kate-swp               |  Bin 0 -> 319 bytes
 scripts/BillsHouse.asm                             |   82 +-
 scripts/BillsHouse_2.asm                           |   76 +-
 scripts/BondBridge.asm                             |   12 +
 scripts/CapeBrink.asm                              |    8 +
 scripts/CeladonMansion1F.asm                       |    2 +-
 scripts/CeladonMansion1F_2.asm                     |   12 +-
 scripts/CeruleanBadgeHouse.asm                     |   24 +-
 scripts/CeruleanGym.asm                            |   64 +-
 scripts/CeruleanMelaniesHouse.asm                  |    2 +-
 scripts/ChampionsRoom.asm                          |    5 +-
 scripts/CinnabarGym.asm                            |   42 +-
 scripts/CinnabarPokecenter.asm                     |   50 +
 scripts/Colosseum.asm                              |   16 +-
 scripts/Daycare.asm                                |   20 +-
 scripts/DottedHole.asm                             |   12 +
 scripts/FarawayIslandExterior.asm                  |   32 +
 scripts/FarawayIslandInterior.asm                  |   38 +
 scripts/FiveIsland.asm                             |   27 +
 scripts/FiveIsleMeadow.asm                         |   12 +
 scripts/FourIsland.asm                             |   31 +
 scripts/FourIslandHouse.asm                        |   12 +
 scripts/FuchsiaGym.asm                             |   18 +-
 scripts/GameCorner.asm                             |    2 +-
 scripts/GameCorner_2.asm                           |   18 +-
 scripts/HallOfFame.asm                             |    4 +-
 scripts/IcefallCave.asm                            |   12 +
 scripts/IndigoPlateauLobby.asm                     |    4 -
 scripts/KindleRoad.asm                             |   12 +
 scripts/LoreleisRoom.asm                           |  150 ---
 scripts/LostCave.asm                               |   12 +
 scripts/MistysRoom.asm                             |  150 +++
 scripts/MtEmberExterior.asm                        |   12 +
 scripts/MtEmberInterior.asm                        |   12 +
 scripts/MtMoonB2F.asm                              |   32 +-
 scripts/MtMoonB2F_2.asm                            |   10 +-
 scripts/Museum2F.asm                               |    6 +-
 scripts/OaksLab.asm                                |   55 +-
 scripts/OaksLab_2.asm                              |   34 +-
 scripts/OneIsland.asm                              |   31 +
 scripts/OneIslandPC.asm                            |   15 +
 scripts/PalletTown.asm                             |   14 +-
 scripts/PewterCity.asm                             |    4 +-
 scripts/PewterGym.asm                              |   10 +-
 scripts/PewterPokecenter.asm                       |    4 +-
 scripts/PewterPokecenter_2.asm                     |    8 +-
 scripts/PokemonFanClub.asm                         |   58 +-
 scripts/PokemonTower2F.asm                         |    5 +-
 scripts/PokemonTower2F_2.asm                       |   18 +-
 scripts/PowerPlant.asm                             |   53 +
 scripts/RedsHouse1F_2.asm                          |   29 +-
 scripts/RocketWarehouse.asm                        |   16 +
 scripts/Route22.asm                                |    5 +-
 scripts/Route23.asm                                |   38 +-
 scripts/Route25.asm                                |   10 +-
 scripts/Route5Gate.asm                             |   52 +
 scripts/SaffronGym.asm                             |   18 +-
 scripts/SevaultCanyon.asm                          |   12 +
 scripts/SevenIsland.asm                            |   27 +
 scripts/SeviiMart.asm                              |    7 +
 scripts/SeviiPokecenter.asm                        |    7 +
 scripts/SilphCo7F.asm                              |    3 +-
 scripts/SixIsland.asm                              |   27 +
 scripts/SummerBeachHouse.asm                       |   58 +-
 scripts/TanobyRuins.asm                            |   12 +
 scripts/ThreeIsland.asm                            |   31 +
 scripts/TradeCenter.asm                            |   35 +-
 scripts/TwoIsland.asm                              |   27 +
 scripts/TwoIslandHouse.asm                         |   12 +
 scripts/VermilionCity.asm                          |   39 +-
 scripts/VictoryRoad1F.asm                          |    2 +-
 scripts/VictoryRoad2F.asm                          |    2 +-
 scripts/VictoryRoad3F.asm                          |    2 +-
 scripts/ViridianCity.asm                           |    2 +-
 scripts/ViridianCity_2.asm                         |   18 +-
 scripts/WaterPath.asm                              |   12 +
 text.asm                                           |  180 +++-
 text/BluesHouse.asm                                |    7 +-
 text/BondBridge.asm                                |    9 +
 text/CapeBrink.asm                                 |    4 +
 text/CeruleanBadgeHouse.asm                        |    2 +-
 text/CeruleanBadgeHouse_2.asm                      |    4 +-
 text/CeruleanCity.asm                              |   26 +-
 text/CeruleanGym.asm                               |  231 ++++-
 text/ChampionsRoom.asm                             |   68 +-
 text/CinnabarPokecenter.asm                        |   42 +
 text/DottedHole.asm                                |    8 +
 text/FarawayIslandExterior.asm                     |   11 +
 text/FarawayIslandInterior.asm                     |   17 +
 text/FiveIsland.asm                                |    9 +
 text/FiveIsleMeadow.asm                            |    8 +
 text/FourIsland.asm                                |   13 +
 text/FourIslandHouse.asm                           |    9 +
 text/FuchsiaGym.asm                                |    8 +-
 text/IcefallCave.asm                               |    8 +
 text/KindleRoad.asm                                |   10 +
 text/LancesRoom.asm                                |    6 +-
 text/LoreleisRoom.asm                              |   42 -
 text/LostCave.asm                                  |    9 +
 text/MistysRoom.asm                                |   68 ++
 text/MtEmberExterior.asm                           |    9 +
 text/MtEmberInterior.asm                           |    8 +
 text/MtMoonPokecenter.asm                          |   11 +-
 text/OaksLab.asm                                   |  132 +--
 text/OneIsland.asm                                 |   15 +
 text/OneIslandPC.asm                               |   10 +
 text/PalletTown.asm                                |    8 +-
 text/PewterGym.asm                                 |    2 +-
 text/PokemonMansion2F.asm                          |    6 +-
 text/PokemonTower2F.asm                            |   38 +-
 text/RedsHouse1F.asm                               |   37 +-
 text/RocketWarehouse.asm                           |   13 +
 text/Route22.asm                                   |   82 +-
 text/SSAnne2F.asm                                  |   40 +-
 text/SaffronGym.asm                                |    8 +-
 text/SevaultCanyon.asm                             |    8 +
 text/SevenIsland.asm                               |    9 +
 text/SeviiMart.asm                                 |    3 +
 text/SeviiPokecenter.asm                           |    3 +
 text/SilphCo6F.asm                                 |    8 +-
 text/SilphCo7F.asm                                 |   62 +-
 text/SixIsland.asm                                 |    9 +
 text/SummerBeachHouse.asm                          |    2 +-
 text/TanobyRuins.asm                               |    8 +
 text/ThreeIsland.asm                               |   13 +
 text/TwoIsland.asm                                 |   10 +
 text/TwoIslandHouse.asm                            |   10 +
 text/VermilionCity.asm                             |   28 +-
 text/VermilionGym.asm                              |    2 +-
 text/ViridianPokecenter.asm                        |    8 +-
 text/WaterPath.asm                                 |    9 +
 2046 files changed, 12109 insertions(+), 4659 deletions(-)
```

## 2. vs. pret/pokeyellow Changed Files

```text
M	.github/checkdiff.sh
M	.gitignore
A	CREDITS.md
M	Makefile
A	NOTICE
A	__pycache__/_fr.cpython-314.pyc
A	__pycache__/_npc.cpython-314.pyc
A	_fr.py
M	audio.asm
M	audio/headers/musicheaders4.asm
M	audio/music/surfingpikachu.asm
M	audio/music/unusedsong.asm
M	audio/pikachu_cries.asm
A	audio/pikachu_cries/pikachu_cry_1.pcm
M	audio/pikachu_cries/pikachu_cry_1.wav
A	audio/pikachu_cries/pikachu_cry_10.pcm
M	audio/pikachu_cries/pikachu_cry_10.wav
A	audio/pikachu_cries/pikachu_cry_11.pcm
M	audio/pikachu_cries/pikachu_cry_11.wav
A	audio/pikachu_cries/pikachu_cry_12.pcm
M	audio/pikachu_cries/pikachu_cry_12.wav
A	audio/pikachu_cries/pikachu_cry_13.pcm
M	audio/pikachu_cries/pikachu_cry_13.wav
A	audio/pikachu_cries/pikachu_cry_14.pcm
M	audio/pikachu_cries/pikachu_cry_14.wav
A	audio/pikachu_cries/pikachu_cry_15.pcm
M	audio/pikachu_cries/pikachu_cry_15.wav
A	audio/pikachu_cries/pikachu_cry_16.pcm
M	audio/pikachu_cries/pikachu_cry_16.wav
A	audio/pikachu_cries/pikachu_cry_17.pcm
M	audio/pikachu_cries/pikachu_cry_17.wav
A	audio/pikachu_cries/pikachu_cry_18.pcm
M	audio/pikachu_cries/pikachu_cry_18.wav
A	audio/pikachu_cries/pikachu_cry_19.pcm
M	audio/pikachu_cries/pikachu_cry_19.wav
A	audio/pikachu_cries/pikachu_cry_2.pcm
M	audio/pikachu_cries/pikachu_cry_2.wav
A	audio/pikachu_cries/pikachu_cry_20.pcm
M	audio/pikachu_cries/pikachu_cry_20.wav
A	audio/pikachu_cries/pikachu_cry_21.pcm
M	audio/pikachu_cries/pikachu_cry_21.wav
A	audio/pikachu_cries/pikachu_cry_22.pcm
M	audio/pikachu_cries/pikachu_cry_22.wav
A	audio/pikachu_cries/pikachu_cry_23.pcm
M	audio/pikachu_cries/pikachu_cry_23.wav
A	audio/pikachu_cries/pikachu_cry_24.pcm
M	audio/pikachu_cries/pikachu_cry_24.wav
A	audio/pikachu_cries/pikachu_cry_25.pcm
M	audio/pikachu_cries/pikachu_cry_25.wav
A	audio/pikachu_cries/pikachu_cry_26.pcm
M	audio/pikachu_cries/pikachu_cry_26.wav
A	audio/pikachu_cries/pikachu_cry_27.pcm
M	audio/pikachu_cries/pikachu_cry_27.wav
A	audio/pikachu_cries/pikachu_cry_28.pcm
M	audio/pikachu_cries/pikachu_cry_28.wav
A	audio/pikachu_cries/pikachu_cry_29.pcm
M	audio/pikachu_cries/pikachu_cry_29.wav
A	audio/pikachu_cries/pikachu_cry_3.pcm
M	audio/pikachu_cries/pikachu_cry_3.wav
A	audio/pikachu_cries/pikachu_cry_30.pcm
M	audio/pikachu_cries/pikachu_cry_30.wav
A	audio/pikachu_cries/pikachu_cry_31.pcm
M	audio/pikachu_cries/pikachu_cry_31.wav
A	audio/pikachu_cries/pikachu_cry_32.pcm
M	audio/pikachu_cries/pikachu_cry_32.wav
A	audio/pikachu_cries/pikachu_cry_33.pcm
M	audio/pikachu_cries/pikachu_cry_33.wav
A	audio/pikachu_cries/pikachu_cry_34.pcm
M	audio/pikachu_cries/pikachu_cry_34.wav
A	audio/pikachu_cries/pikachu_cry_35.pcm
M	audio/pikachu_cries/pikachu_cry_35.wav
A	audio/pikachu_cries/pikachu_cry_36.pcm
M	audio/pikachu_cries/pikachu_cry_36.wav
A	audio/pikachu_cries/pikachu_cry_37.pcm
M	audio/pikachu_cries/pikachu_cry_37.wav
A	audio/pikachu_cries/pikachu_cry_38.pcm
M	audio/pikachu_cries/pikachu_cry_38.wav
A	audio/pikachu_cries/pikachu_cry_39.pcm
M	audio/pikachu_cries/pikachu_cry_39.wav
A	audio/pikachu_cries/pikachu_cry_4.pcm
M	audio/pikachu_cries/pikachu_cry_4.wav
A	audio/pikachu_cries/pikachu_cry_40.pcm
M	audio/pikachu_cries/pikachu_cry_40.wav
A	audio/pikachu_cries/pikachu_cry_41.pcm
M	audio/pikachu_cries/pikachu_cry_41.wav
A	audio/pikachu_cries/pikachu_cry_42.pcm
M	audio/pikachu_cries/pikachu_cry_42.wav
A	audio/pikachu_cries/pikachu_cry_5.pcm
M	audio/pikachu_cries/pikachu_cry_5.wav
A	audio/pikachu_cries/pikachu_cry_6.pcm
M	audio/pikachu_cries/pikachu_cry_6.wav
A	audio/pikachu_cries/pikachu_cry_7.pcm
M	audio/pikachu_cries/pikachu_cry_7.wav
A	audio/pikachu_cries/pikachu_cry_8.pcm
M	audio/pikachu_cries/pikachu_cry_8.wav
A	audio/pikachu_cries/pikachu_cry_9.pcm
M	audio/pikachu_cries/pikachu_cry_9.wav
M	audio/pikachu_cries_pointers.asm
M	audio/pikachu_pcm.asm
M	audio/play_battle_music.asm
M	constants/battle_constants.asm
M	constants/charmap.asm
M	constants/credits_constants.asm
M	constants/event_constants.asm
M	constants/item_constants.asm
M	constants/map_constants.asm
M	constants/map_object_constants.asm
M	constants/menu_constants.asm
M	constants/move_constants.asm
M	constants/move_effect_constants.asm
M	constants/music_constants.asm
M	constants/palette_constants.asm
M	constants/pikachu_emotion_constants.asm
M	constants/player_constants.asm
M	constants/pokedex_constants.asm
M	constants/pokemon_constants.asm
M	constants/ram_constants.asm
M	constants/sprite_anim_constants.asm
M	constants/sprite_constants.asm
M	constants/text_constants.asm
M	constants/tileset_constants.asm
M	constants/toggle_constants.asm
M	constants/trainer_constants.asm
M	constants/type_constants.asm
M	data/cgb/bg_map_attributes.asm
M	data/credits/credits_order.asm
M	data/credits/credits_text.asm
M	data/events/bench_guys.asm
M	data/events/hidden_events.asm
M	data/events/hidden_item_coords.asm
M	data/items/key_items.asm
M	data/items/marts.asm
M	data/items/names.asm
M	data/items/prices.asm
M	data/items/tm_prices.asm
M	data/items/use_party.asm
A	data/maps/.sprite_sets.asm.kate-swp
M	data/maps/badge_maps.asm
M	data/maps/bit_5_maps.asm
A	data/maps/headers/BondBridge.asm
A	data/maps/headers/CapeBrink.asm
M	data/maps/headers/CeladonPokecenter.asm
M	data/maps/headers/CeruleanPokecenter.asm
M	data/maps/headers/CinnabarPokecenter.asm
A	data/maps/headers/DottedHole.asm
A	data/maps/headers/FarawayIslandExterior.asm
A	data/maps/headers/FarawayIslandInterior.asm
A	data/maps/headers/FiveIsland.asm
A	data/maps/headers/FiveIsleMeadow.asm
A	data/maps/headers/FourIsland.asm
A	data/maps/headers/FourIslandHouse.asm
M	data/maps/headers/FuchsiaPokecenter.asm
A	data/maps/headers/IcefallCave.asm
A	data/maps/headers/KindleRoad.asm
M	data/maps/headers/LavenderPokecenter.asm
D	data/maps/headers/LoreleisRoom.asm
A	data/maps/headers/LostCave.asm
A	data/maps/headers/MistysRoom.asm
A	data/maps/headers/MtEmberExterior.asm
A	data/maps/headers/MtEmberInterior.asm
M	data/maps/headers/MtMoonPokecenter.asm
A	data/maps/headers/OneIsland.asm
A	data/maps/headers/OneIslandPC.asm
M	data/maps/headers/PewterPokecenter.asm
M	data/maps/headers/RockTunnelPokecenter.asm
A	data/maps/headers/RocketWarehouse.asm
M	data/maps/headers/SaffronPokecenter.asm
A	data/maps/headers/SevaultCanyon.asm
A	data/maps/headers/SevenIsland.asm
A	data/maps/headers/SeviiMart.asm
A	data/maps/headers/SeviiPokecenter.asm
A	data/maps/headers/SixIsland.asm
A	data/maps/headers/TanobyRuins.asm
A	data/maps/headers/ThreeIsland.asm
A	data/maps/headers/TwoIsland.asm
A	data/maps/headers/TwoIslandHouse.asm
M	data/maps/headers/VermilionPokecenter.asm
M	data/maps/headers/ViridianPokecenter.asm
A	data/maps/headers/WaterPath.asm
M	data/maps/map_header_banks.asm
M	data/maps/map_header_pointers.asm
A	data/maps/objects/.BluesHouse.asm.kate-swp
A	data/maps/objects/.CeruleanCity.asm.kate-swp
A	data/maps/objects/.ChampionsRoom.asm.kate-swp
A	data/maps/objects/.OaksLab.asm.kate-swp
A	data/maps/objects/.PokemonTower2F.asm.kate-swp
A	data/maps/objects/.Route22.asm.kate-swp
A	data/maps/objects/.SSAnne2F.asm.kate-swp
A	data/maps/objects/.SilphCo7F.asm.kate-swp
A	data/maps/objects/BondBridge.asm
M	data/maps/objects/BrunosRoom.asm
A	data/maps/objects/CapeBrink.asm
M	data/maps/objects/CeladonPokecenter.asm
M	data/maps/objects/CeruleanGym.asm
M	data/maps/objects/CeruleanPokecenter.asm
M	data/maps/objects/CinnabarPokecenter.asm
M	data/maps/objects/Colosseum.asm
A	data/maps/objects/DottedHole.asm
A	data/maps/objects/FarawayIslandExterior.asm
A	data/maps/objects/FarawayIslandInterior.asm
A	data/maps/objects/FiveIsland.asm
A	data/maps/objects/FiveIsleMeadow.asm
A	data/maps/objects/FourIsland.asm
A	data/maps/objects/FourIslandHouse.asm
M	data/maps/objects/FuchsiaPokecenter.asm
A	data/maps/objects/IcefallCave.asm
M	data/maps/objects/IndigoPlateauLobby.asm
A	data/maps/objects/KindleRoad.asm
M	data/maps/objects/LavenderPokecenter.asm
A	data/maps/objects/LostCave.asm
R059	data/maps/objects/LoreleisRoom.asm	data/maps/objects/MistysRoom.asm
A	data/maps/objects/MtEmberExterior.asm
A	data/maps/objects/MtEmberInterior.asm
M	data/maps/objects/MtMoonPokecenter.asm
A	data/maps/objects/OneIsland.asm
A	data/maps/objects/OneIslandPC.asm
M	data/maps/objects/PewterPokecenter.asm
M	data/maps/objects/PowerPlant.asm
M	data/maps/objects/RockTunnelPokecenter.asm
A	data/maps/objects/RocketWarehouse.asm
M	data/maps/objects/Route5Gate.asm
M	data/maps/objects/SaffronPokecenter.asm
A	data/maps/objects/SevaultCanyon.asm
A	data/maps/objects/SevenIsland.asm
A	data/maps/objects/SeviiMart.asm
A	data/maps/objects/SeviiPokecenter.asm
M	data/maps/objects/SilphCoElevator.asm
A	data/maps/objects/SixIsland.asm
A	data/maps/objects/TanobyRuins.asm
A	data/maps/objects/ThreeIsland.asm
M	data/maps/objects/TradeCenter.asm
A	data/maps/objects/TwoIsland.asm
A	data/maps/objects/TwoIslandHouse.asm
M	data/maps/objects/VermilionGym.asm
M	data/maps/objects/VermilionPokecenter.asm
M	data/maps/objects/ViridianPokecenter.asm
A	data/maps/objects/WaterPath.asm
M	data/maps/songs.asm
M	data/maps/sprite_sets.asm
M	data/maps/toggleable_objects.asm
M	data/moves/animations.asm
M	data/moves/effects_pointers.asm
D	data/moves/grammar.asm
M	data/moves/moves.asm
M	data/moves/names.asm
M	data/moves/sfx.asm
M	data/pikachu/pikachu_emotions.asm
M	data/pikachu/pikachu_pic_animation.asm
M	data/player/names.asm
M	data/player/names_list.asm
M	data/pokemon/base_stats.asm
M	data/pokemon/base_stats/aerodactyl.asm
A	data/pokemon/base_stats/animon.asm
A	data/pokemon/base_stats/aqua.asm
A	data/pokemon/base_stats/aquaria.asm
M	data/pokemon/base_stats/arbok.asm
M	data/pokemon/base_stats/arcanine.asm
M	data/pokemon/base_stats/articuno.asm
M	data/pokemon/base_stats/beedrill.asm
M	data/pokemon/base_stats/blastoise.asm
A	data/pokemon/base_stats/bombseeker.asm
M	data/pokemon/base_stats/bulbasaur.asm
M	data/pokemon/base_stats/butterfree.asm
A	data/pokemon/base_stats/champeon.asm
M	data/pokemon/base_stats/charizard.asm
M	data/pokemon/base_stats/clefable.asm
M	data/pokemon/base_stats/clefairy.asm
M	data/pokemon/base_stats/cloyster.asm
A	data/pokemon/base_stats/cruise.asm
M	data/pokemon/base_stats/cubone.asm
M	data/pokemon/base_stats/dewgong.asm
M	data/pokemon/base_stats/dodrio.asm
M	data/pokemon/base_stats/doduo.asm
M	data/pokemon/base_stats/dragonite.asm
M	data/pokemon/base_stats/drowzee.asm
A	data/pokemon/base_stats/dynabear.asm
M	data/pokemon/base_stats/ekans.asm
M	data/pokemon/base_stats/electabuzz.asm
M	data/pokemon/base_stats/electrode.asm
M	data/pokemon/base_stats/farfetchd.asm
M	data/pokemon/base_stats/fearow.asm
M	data/pokemon/base_stats/gastly.asm
M	data/pokemon/base_stats/gengar.asm
M	data/pokemon/base_stats/geodude.asm
M	data/pokemon/base_stats/gloom.asm
M	data/pokemon/base_stats/golduck.asm
M	data/pokemon/base_stats/golem.asm
M	data/pokemon/base_stats/graveler.asm
M	data/pokemon/base_stats/grimer.asm
A	data/pokemon/base_stats/grotesque.asm
M	data/pokemon/base_stats/gyarados.asm
M	data/pokemon/base_stats/haunter.asm
A	data/pokemon/base_stats/honoguma.asm
M	data/pokemon/base_stats/horsea.asm
M	data/pokemon/base_stats/hypno.asm
A	data/pokemon/base_stats/ikari.asm
M	data/pokemon/base_stats/ivysaur.asm
M	data/pokemon/base_stats/jynx.asm
M	data/pokemon/base_stats/kabuto.asm
M	data/pokemon/base_stats/kabutops.asm
M	data/pokemon/base_stats/kakuna.asm
M	data/pokemon/base_stats/kangaskhan.asm
M	data/pokemon/base_stats/kingler.asm
M	data/pokemon/base_stats/koffing.asm
A	data/pokemon/base_stats/kotora.asm
M	data/pokemon/base_stats/krabby.asm
A	data/pokemon/base_stats/kyonpan.asm
M	data/pokemon/base_stats/lapras.asm
M	data/pokemon/base_stats/lickitung.asm
A	data/pokemon/base_stats/madame.asm
M	data/pokemon/base_stats/magikarp.asm
M	data/pokemon/base_stats/magmar.asm
M	data/pokemon/base_stats/magnemite.asm
M	data/pokemon/base_stats/magneton.asm
M	data/pokemon/base_stats/marowak.asm
M	data/pokemon/base_stats/meowth.asm
M	data/pokemon/base_stats/mew.asm
M	data/pokemon/base_stats/mrmime.asm
M	data/pokemon/base_stats/muk.asm
M	data/pokemon/base_stats/nidoranf.asm
M	data/pokemon/base_stats/nidoranm.asm
M	data/pokemon/base_stats/nidorina.asm
M	data/pokemon/base_stats/nidorino.asm
M	data/pokemon/base_stats/ninetales.asm
A	data/pokemon/base_stats/norowara.asm
M	data/pokemon/base_stats/oddish.asm
M	data/pokemon/base_stats/omanyte.asm
M	data/pokemon/base_stats/omastar.asm
M	data/pokemon/base_stats/onix.asm
M	data/pokemon/base_stats/parasect.asm
M	data/pokemon/base_stats/persian.asm
M	data/pokemon/base_stats/pikachu.asm
M	data/pokemon/base_stats/pinsir.asm
A	data/pokemon/base_stats/plucks.asm
M	data/pokemon/base_stats/porygon.asm
M	data/pokemon/base_stats/primeape.asm
M	data/pokemon/base_stats/psyduck.asm
A	data/pokemon/base_stats/raitora.asm
M	data/pokemon/base_stats/rhydon.asm
M	data/pokemon/base_stats/rhyhorn.asm
M	data/pokemon/base_stats/sandshrew.asm
M	data/pokemon/base_stats/sandslash.asm
M	data/pokemon/base_stats/seadra.asm
M	data/pokemon/base_stats/seaking.asm
M	data/pokemon/base_stats/seel.asm
M	data/pokemon/base_stats/shellder.asm
M	data/pokemon/base_stats/slowbro.asm
M	data/pokemon/base_stats/slowpoke.asm
M	data/pokemon/base_stats/spearow.asm
M	data/pokemon/base_stats/starmie.asm
M	data/pokemon/base_stats/staryu.asm
M	data/pokemon/base_stats/tangela.asm
M	data/pokemon/base_stats/tauros.asm
A	data/pokemon/base_stats/tsubomitto.asm
A	data/pokemon/base_stats/turban.asm
A	data/pokemon/base_stats/twinz.asm
M	data/pokemon/base_stats/vaporeon.asm
M	data/pokemon/base_stats/venusaur.asm
M	data/pokemon/base_stats/vileplume.asm
A	data/pokemon/base_stats/volbear.asm
M	data/pokemon/base_stats/voltorb.asm
M	data/pokemon/base_stats/vulpix.asm
M	data/pokemon/base_stats/wartortle.asm
A	data/pokemon/base_stats/warwolf.asm
M	data/pokemon/base_stats/weedle.asm
M	data/pokemon/base_stats/weezing.asm
A	data/pokemon/base_stats/wolfman.asm
M	data/pokemon/cries.asm
M	data/pokemon/dex_entries.asm
M	data/pokemon/dex_order.asm
M	data/pokemon/dex_text.asm
M	data/pokemon/evos_moves.asm
M	data/pokemon/menu_icons.asm
M	data/pokemon/names.asm
M	data/pokemon/palettes.asm
A	data/pokemon/title_mons.asm
M	data/sgb/sgb_packets.asm
M	data/sgb/sgb_palettes.asm
M	data/sprite_anims/intro_frames.asm
M	data/sprite_anims/intro_oam.asm
M	data/sprite_anims/surfing_pikachu_frames.asm
M	data/sprite_anims/surfing_pikachu_oam.asm
M	data/sprites/sprites.asm
D	data/text/dakutens.asm
M	data/text/text_2.asm
M	data/text/text_3.asm
M	data/text/text_8.asm
M	data/text_predef_pointers.asm
M	data/tilesets/bookshelf_tile_ids.asm
M	data/tilesets/collision_tile_ids.asm
M	data/tilesets/tileset_headers.asm
M	data/tilesets/warp_tile_ids.asm
M	data/trainers/ai_pointers.asm
M	data/trainers/encounter_types.asm
M	data/trainers/move_choices.asm
M	data/trainers/name_pointers.asm
M	data/trainers/names.asm
M	data/trainers/parties.asm
M	data/trainers/pic_pointers_money.asm
M	data/trainers/special_moves.asm
M	data/types/type_matchups.asm
M	data/wild/grass_water.asm
A	data/wild/maps/DottedHole.asm
A	data/wild/maps/FiveIsland.asm
A	data/wild/maps/FiveIsleMeadow.asm
A	data/wild/maps/FourIsland.asm
A	data/wild/maps/IcefallCave.asm
A	data/wild/maps/LostCave.asm
A	data/wild/maps/OneIsland.asm
M	data/wild/maps/PokemonMansionB1F.asm
M	data/wild/maps/PowerPlant.asm
M	data/wild/maps/Route11.asm
M	data/wild/maps/Route16.asm
M	data/wild/maps/Route23.asm
M	data/wild/maps/Route4.asm
M	data/wild/maps/Route5.asm
M	data/wild/maps/Route6.asm
M	data/wild/maps/Route7.asm
M	data/wild/maps/SeafoamIslandsB3F.asm
M	data/wild/maps/SeafoamIslandsB4F.asm
A	data/wild/maps/SevaultCanyon.asm
A	data/wild/maps/SevenIsland.asm
A	data/wild/maps/SixIsland.asm
A	data/wild/maps/TanobyRuins.asm
M	data/wild/maps/VictoryRoad3F.asm
M	data/wild/maps/ViridianForest.asm
A	data/wild/maps/WaterPath.asm
M	data/yes_no_menu_strings.asm
M	docs/bugs_and_glitches.md
A	engine/battle/.experience.asm.kate-swp
A	engine/battle/.init_battle.asm.kate-swp
M	engine/battle/animations.asm
M	engine/battle/common_text.asm
M	engine/battle/core.asm
M	engine/battle/effects.asm
M	engine/battle/end_of_battle.asm
M	engine/battle/experience.asm
M	engine/battle/init_battle.asm
A	engine/battle/just_slot_machine_stuff.asm
M	engine/battle/move_effects/heal.asm
M	engine/battle/move_effects/substitute.asm
M	engine/battle/pikachu_entrance_anim.asm
M	engine/battle/read_trainer_party.asm
M	engine/battle/trainer_ai.asm
M	engine/battle/used_move_text.asm
M	engine/battle/wild_encounters.asm
M	engine/debug/debug_party.asm
M	engine/events/black_out.asm
M	engine/events/diploma2.asm
M	engine/events/hidden_events/bench_guys.asm
M	engine/events/hidden_events/bookshelves.asm
M	engine/events/hidden_events/pokecenter_pc.asm
M	engine/events/hidden_events/school_blackboard.asm
M	engine/events/pikachu_happiness.asm
M	engine/events/poison.asm
M	engine/events/pokecenter.asm
M	engine/events/starter_dex.asm
M	engine/events/try_pikachu_movement.asm
M	engine/gfx/bg_map_attributes.asm
A	engine/gfx/exp_bar.asm
M	engine/gfx/mon_icons.asm
M	engine/gfx/palettes.asm
M	engine/gfx/sprite_oam.asm
M	engine/items/item_effects.asm
M	engine/link/cable_club.asm
M	engine/link/cable_club_npc.asm
A	engine/link/stadium_tower.asm
A	engine/menus/.save.asm.kate-swp
M	engine/menus/draw_badges.asm
M	engine/menus/link_menu.asm
M	engine/menus/main_menu.asm
M	engine/menus/naming_screen.asm
M	engine/menus/options.asm
M	engine/menus/party_menu.asm
M	engine/menus/pc.asm
M	engine/menus/save.asm
M	engine/menus/start_sub_menus.asm
M	engine/minigame/surfing_pikachu.asm
A	engine/movie/.title_yellow.asm.kate-swp
M	engine/movie/hall_of_fame.asm
M	engine/movie/intro.asm
M	engine/movie/intro_yellow.asm
A	engine/movie/oak_speech/.init_player_data.asm.kate-swp
M	engine/movie/oak_speech/init_player_data.asm
M	engine/movie/oak_speech/oak_speech.asm
M	engine/movie/oak_speech/oak_speech2.asm
A	engine/movie/oak_speech/player_gender.asm
M	engine/movie/title.asm
M	engine/movie/title_rb.asm
A	engine/movie/title_rb_full.asm
M	engine/movie/title_yellow.asm
A	engine/overworld/.advance_player_sprite.asm.kate-swp
A	engine/overworld/.map_sprites.asm.kate-swp
M	engine/overworld/advance_player_sprite.asm
M	engine/overworld/cut.asm
M	engine/overworld/field_move_messages.asm
M	engine/overworld/map_sprites.asm
M	engine/overworld/player_animations.asm
M	engine/overworld/sprite_collisions.asm
M	engine/overworld/trainer_sight.asm
A	engine/pikachu/.respawn_overworld_pikachu.asm.kate-swp
M	engine/pikachu/pikachu_emotions.asm
M	engine/pikachu/pikachu_follow.asm
M	engine/pikachu/pikachu_movement.asm
M	engine/pikachu/pikachu_pic_animation.asm
M	engine/pikachu/pikachu_status.asm
M	engine/pikachu/respawn_overworld_pikachu.asm
A	engine/pokemon/.bills_pc.asm.kate-swp
A	engine/pokemon/.status_screen.asm.kate-swp
M	engine/pokemon/add_mon.asm
M	engine/pokemon/bills_pc.asm
M	engine/pokemon/evos_moves.asm
M	engine/pokemon/status_screen.asm
M	engine/printer/printer.asm
A	garbage/bank20.2bpp
A	garbage/bank30.2bpp
A	gfx/battle/balls.2bpp
A	gfx/battle/battle_hud_1.1bpp
A	gfx/battle/battle_hud_2.1bpp
A	gfx/battle/battle_hud_3.1bpp
A	gfx/battle/exp_bar.2bpp
A	gfx/battle/exp_bar.png
A	gfx/battle/ghost.2bpp
A	gfx/battle/ghost.pic
A	gfx/battle/move_anim_0.2bpp
A	gfx/battle/move_anim_1.2bpp
A	gfx/battle/oldmanb.2bpp
A	gfx/battle/oldmanb.pic
A	gfx/battle/prof.oakb.2bpp
A	gfx/battle/prof.oakb.pic
M	gfx/blocksets/pokecenter.bst
A	gfx/blocksets/pokecenter_netcafe.bst
A	gfx/clefairy.asm
A	gfx/clefairy/clefairy_2_hearts_1.2bpp
A	gfx/clefairy/clefairy_2_hearts_1.pic
A	gfx/clefairy/clefairy_2_hearts_1.png
A	gfx/clefairy/clefairy_2_hearts_2.2bpp
A	gfx/clefairy/clefairy_2_hearts_2.png
A	gfx/clefairy/clefairy_angry_bolt_1.2bpp
A	gfx/clefairy/clefairy_angry_bolt_1.pic
A	gfx/clefairy/clefairy_angry_bolt_1.png
A	gfx/clefairy/clefairy_angry_bolt_2.2bpp
A	gfx/clefairy/clefairy_angry_bolt_2.png
A	gfx/clefairy/clefairy_back_turn_1.2bpp
A	gfx/clefairy/clefairy_back_turn_1.pic
A	gfx/clefairy/clefairy_back_turn_1.png
A	gfx/clefairy/clefairy_back_turn_2.2bpp
A	gfx/clefairy/clefairy_back_turn_2.png
A	gfx/clefairy/clefairy_blink_1.2bpp
A	gfx/clefairy/clefairy_blink_1.pic
A	gfx/clefairy/clefairy_blink_1.png
A	gfx/clefairy/clefairy_blink_2.2bpp
A	gfx/clefairy/clefairy_blink_2.png
A	gfx/clefairy/clefairy_bored_1.2bpp
A	gfx/clefairy/clefairy_bored_1.pic
A	gfx/clefairy/clefairy_bored_1.png
A	gfx/clefairy/clefairy_bored_2.2bpp
A	gfx/clefairy/clefairy_bored_2.png
A	gfx/clefairy/clefairy_bucket_1.2bpp
A	gfx/clefairy/clefairy_bucket_1.pic
R100	gfx/pikachu/pikachu_bucket_1.png	gfx/clefairy/clefairy_bucket_1.png
A	gfx/clefairy/clefairy_bucket_2.2bpp
A	gfx/clefairy/clefairy_bucket_2.png
A	gfx/clefairy/clefairy_bucket_3.2bpp
A	gfx/clefairy/clefairy_bucket_3.png
A	gfx/clefairy/clefairy_bucket_4.2bpp
A	gfx/clefairy/clefairy_bucket_4.png
A	gfx/clefairy/clefairy_bucket_5.2bpp
A	gfx/clefairy/clefairy_bucket_5.png
A	gfx/clefairy/clefairy_confused_1.2bpp
A	gfx/clefairy/clefairy_confused_1.png
A	gfx/clefairy/clefairy_confused_2.2bpp
A	gfx/clefairy/clefairy_confused_2.png
A	gfx/clefairy/clefairy_cry_1.2bpp
A	gfx/clefairy/clefairy_cry_1.pic
A	gfx/clefairy/clefairy_cry_1.png
A	gfx/clefairy/clefairy_cry_2.2bpp
A	gfx/clefairy/clefairy_cry_2.png
A	gfx/clefairy/clefairy_ear_twitch_1.2bpp
A	gfx/clefairy/clefairy_ear_twitch_1.pic
A	gfx/clefairy/clefairy_ear_twitch_1.png
A	gfx/clefairy/clefairy_ear_twitch_2.2bpp
A	gfx/clefairy/clefairy_ear_twitch_2.png
A	gfx/clefairy/clefairy_excited_1.2bpp
A	gfx/clefairy/clefairy_excited_1.pic
A	gfx/clefairy/clefairy_excited_1.png
A	gfx/clefairy/clefairy_excited_2.2bpp
A	gfx/clefairy/clefairy_excited_2.png
A	gfx/clefairy/clefairy_fist_pump_1.2bpp
A	gfx/clefairy/clefairy_fist_pump_1.pic
A	gfx/clefairy/clefairy_fist_pump_1.png
A	gfx/clefairy/clefairy_fist_pump_2.2bpp
A	gfx/clefairy/clefairy_fist_pump_2.png
A	gfx/clefairy/clefairy_happy_1.2bpp
A	gfx/clefairy/clefairy_happy_1.pic
A	gfx/clefairy/clefairy_happy_1.png
A	gfx/clefairy/clefairy_happy_2.2bpp
A	gfx/clefairy/clefairy_happy_2.png
A	gfx/clefairy/clefairy_head_shake_1.2bpp
A	gfx/clefairy/clefairy_head_shake_1.png
A	gfx/clefairy/clefairy_head_shake_2.2bpp
A	gfx/clefairy/clefairy_head_shake_2.png
A	gfx/clefairy/clefairy_heart_1.2bpp
A	gfx/clefairy/clefairy_heart_1.pic
A	gfx/clefairy/clefairy_heart_1.png
A	gfx/clefairy/clefairy_heart_2.2bpp
A	gfx/clefairy/clefairy_heart_2.png
A	gfx/clefairy/clefairy_joy_1.2bpp
A	gfx/clefairy/clefairy_joy_1.pic
A	gfx/clefairy/clefairy_joy_1.png
A	gfx/clefairy/clefairy_joy_2.2bpp
A	gfx/clefairy/clefairy_joy_2.png
A	gfx/clefairy/clefairy_joy_3.2bpp
A	gfx/clefairy/clefairy_joy_3.png
A	gfx/clefairy/clefairy_jump_1.2bpp
A	gfx/clefairy/clefairy_jump_1.pic
A	gfx/clefairy/clefairy_jump_1.png
A	gfx/clefairy/clefairy_jump_2.2bpp
A	gfx/clefairy/clefairy_jump_2.png
A	gfx/clefairy/clefairy_lightning_1.2bpp
A	gfx/clefairy/clefairy_lightning_1.pic
A	gfx/clefairy/clefairy_lightning_1.png
A	gfx/clefairy/clefairy_lightning_2.2bpp
A	gfx/clefairy/clefairy_lightning_2.png
A	gfx/clefairy/clefairy_lightning_3.2bpp
A	gfx/clefairy/clefairy_lightning_3.png
A	gfx/clefairy/clefairy_love_1.2bpp
A	gfx/clefairy/clefairy_love_1.pic
A	gfx/clefairy/clefairy_love_1.png
A	gfx/clefairy/clefairy_love_2.2bpp
A	gfx/clefairy/clefairy_love_2.png
A	gfx/clefairy/clefairy_mad_1.2bpp
A	gfx/clefairy/clefairy_mad_1.pic
A	gfx/clefairy/clefairy_mad_1.png
A	gfx/clefairy/clefairy_mad_2.2bpp
A	gfx/clefairy/clefairy_mad_2.png
A	gfx/clefairy/clefairy_sad_1.2bpp
A	gfx/clefairy/clefairy_sad_1.pic
A	gfx/clefairy/clefairy_sad_1.png
A	gfx/clefairy/clefairy_sad_2.2bpp
A	gfx/clefairy/clefairy_sad_2.png
A	gfx/clefairy/clefairy_scared_1.2bpp
A	gfx/clefairy/clefairy_scared_1.png
A	gfx/clefairy/clefairy_scared_2.2bpp
A	gfx/clefairy/clefairy_scared_2.png
A	gfx/clefairy/clefairy_side_1.2bpp
A	gfx/clefairy/clefairy_side_1.pic
A	gfx/clefairy/clefairy_side_1.png
A	gfx/clefairy/clefairy_side_2.2bpp
A	gfx/clefairy/clefairy_side_2.png
A	gfx/clefairy/clefairy_side_blink_1.2bpp
A	gfx/clefairy/clefairy_side_blink_1.pic
A	gfx/clefairy/clefairy_side_blink_1.png
A	gfx/clefairy/clefairy_side_blink_2.2bpp
A	gfx/clefairy/clefairy_side_blink_2.png
A	gfx/clefairy/clefairy_sleep_1.2bpp
A	gfx/clefairy/clefairy_sleep_1.pic
A	gfx/clefairy/clefairy_sleep_1.png
A	gfx/clefairy/clefairy_sleep_2.2bpp
A	gfx/clefairy/clefairy_sleep_2.png
A	gfx/clefairy/clefairy_smile_1.2bpp
A	gfx/clefairy/clefairy_smile_1.pic
A	gfx/clefairy/clefairy_smile_1.png
A	gfx/clefairy/clefairy_smile_2.2bpp
A	gfx/clefairy/clefairy_smile_2.png
A	gfx/clefairy/clefairy_surprised_1.2bpp
A	gfx/clefairy/clefairy_surprised_1.pic
A	gfx/clefairy/clefairy_surprised_1.png
A	gfx/clefairy/clefairy_surprised_2.2bpp
A	gfx/clefairy/clefairy_surprised_2.png
A	gfx/clefairy/clefairy_wake_up_1.2bpp
A	gfx/clefairy/clefairy_wake_up_1.png
A	gfx/clefairy/clefairy_wake_up_2.2bpp
A	gfx/clefairy/clefairy_wake_up_2.png
A	gfx/clefairy/clefairy_wink_1.2bpp
A	gfx/clefairy/clefairy_wink_1.png
A	gfx/clefairy/clefairy_wink_2.2bpp
A	gfx/clefairy/clefairy_wink_2.png
A	gfx/credits/the_end.2bpp
A	gfx/diploma/diploma.2bpp
A	gfx/emotes/bolt.2bpp
A	gfx/emotes/fish.2bpp
A	gfx/emotes/happy.2bpp
A	gfx/emotes/heart.2bpp
A	gfx/emotes/question.2bpp
A	gfx/emotes/shock.2bpp
A	gfx/emotes/skull.2bpp
A	gfx/emotes/zzz.2bpp
M	gfx/fishing.asm
M	gfx/font.asm
A	gfx/font/AB.2bpp
A	gfx/font/ED.1bpp
D	gfx/font/P.png
A	gfx/font/font.1bpp
A	gfx/font/font_battle_extra.2bpp
M	gfx/font/font_battle_extra.png
A	gfx/font/font_extra.2bpp
A	gfx/icons/bug.2bpp
A	gfx/icons/plant.2bpp
A	gfx/icons/quadruped.2bpp
A	gfx/icons/snake.2bpp
A	gfx/intro/blue_jigglypuff_1.png
A	gfx/intro/blue_jigglypuff_2.png
A	gfx/intro/blue_jigglypuff_3.png
A	gfx/intro/clouds.2bpp
A	gfx/intro/gengar.2bpp
A	gfx/intro/gengar.png
A	gfx/intro/red_nidorino_1.2bpp
A	gfx/intro/red_nidorino_1.png
A	gfx/intro/red_nidorino_2.2bpp
A	gfx/intro/red_nidorino_2.png
A	gfx/intro/red_nidorino_3.2bpp
A	gfx/intro/red_nidorino_3.png
A	gfx/intro/yellow_intro_1.2bpp
A	gfx/intro/yellow_intro_2.2bpp
A	gfx/overworld/battle_transition.2bpp
A	gfx/overworld/fishing_rod.2bpp
M	gfx/overworld/fishing_rod.png
A	gfx/overworld/heal_machine.2bpp
A	gfx/overworld/magenta_fish_back.2bpp
A	gfx/overworld/magenta_fish_back.png
A	gfx/overworld/magenta_fish_front.2bpp
A	gfx/overworld/magenta_fish_front.png
A	gfx/overworld/magenta_fish_side.2bpp
A	gfx/overworld/magenta_fish_side.png
A	gfx/overworld/pikachu_ball.2bpp
A	gfx/overworld/red_fish_back.2bpp
A	gfx/overworld/red_fish_front.2bpp
A	gfx/overworld/red_fish_side.2bpp
A	gfx/overworld/shadow.1bpp
A	gfx/overworld/smoke.2bpp
A	gfx/overworld/spinners.2bpp
M	gfx/pics.asm
D	gfx/pikachu.asm
D	gfx/pikachu/pikachu_2_hearts_1.png
D	gfx/pikachu/pikachu_2_hearts_2.png
D	gfx/pikachu/pikachu_angry_bolt_1.png
D	gfx/pikachu/pikachu_angry_bolt_2.png
D	gfx/pikachu/pikachu_back_turn_1.png
D	gfx/pikachu/pikachu_back_turn_2.png
D	gfx/pikachu/pikachu_blink_1.png
D	gfx/pikachu/pikachu_blink_2.png
D	gfx/pikachu/pikachu_bored_1.png
D	gfx/pikachu/pikachu_bored_2.png
D	gfx/pikachu/pikachu_bucket_2.png
D	gfx/pikachu/pikachu_bucket_3.png
D	gfx/pikachu/pikachu_bucket_4.png
D	gfx/pikachu/pikachu_bucket_5.png
D	gfx/pikachu/pikachu_confused_1.png
D	gfx/pikachu/pikachu_confused_2.png
D	gfx/pikachu/pikachu_cry_1.png
D	gfx/pikachu/pikachu_cry_2.png
D	gfx/pikachu/pikachu_ear_twitch_1.png
D	gfx/pikachu/pikachu_ear_twitch_2.png
D	gfx/pikachu/pikachu_excited_1.png
D	gfx/pikachu/pikachu_excited_2.png
D	gfx/pikachu/pikachu_fist_pump_1.png
D	gfx/pikachu/pikachu_fist_pump_2.png
D	gfx/pikachu/pikachu_happy_1.png
D	gfx/pikachu/pikachu_happy_2.png
D	gfx/pikachu/pikachu_head_shake_1.png
D	gfx/pikachu/pikachu_head_shake_2.png
D	gfx/pikachu/pikachu_heart_1.png
D	gfx/pikachu/pikachu_heart_2.png
D	gfx/pikachu/pikachu_joy_1.png
D	gfx/pikachu/pikachu_joy_2.png
D	gfx/pikachu/pikachu_joy_3.png
D	gfx/pikachu/pikachu_jump_1.png
D	gfx/pikachu/pikachu_jump_2.png
D	gfx/pikachu/pikachu_lightning_1.png
D	gfx/pikachu/pikachu_lightning_2.png
D	gfx/pikachu/pikachu_lightning_3.png
D	gfx/pikachu/pikachu_love_1.png
D	gfx/pikachu/pikachu_love_2.png
D	gfx/pikachu/pikachu_mad_1.png
D	gfx/pikachu/pikachu_mad_2.png
D	gfx/pikachu/pikachu_sad_1.png
D	gfx/pikachu/pikachu_sad_2.png
D	gfx/pikachu/pikachu_scared_1.png
D	gfx/pikachu/pikachu_scared_2.png
D	gfx/pikachu/pikachu_side_1.png
D	gfx/pikachu/pikachu_side_2.png
D	gfx/pikachu/pikachu_side_blink_1.png
D	gfx/pikachu/pikachu_side_blink_2.png
D	gfx/pikachu/pikachu_sleep_1.png
D	gfx/pikachu/pikachu_sleep_2.png
D	gfx/pikachu/pikachu_smile_1.png
D	gfx/pikachu/pikachu_smile_2.png
D	gfx/pikachu/pikachu_surprised_1.png
D	gfx/pikachu/pikachu_surprised_2.png
D	gfx/pikachu/pikachu_wake_up_1.png
D	gfx/pikachu/pikachu_wake_up_2.png
D	gfx/pikachu/pikachu_wink_1.png
D	gfx/pikachu/pikachu_wink_2.png
M	gfx/player.asm
A	gfx/player/magenta.2bpp
A	gfx/player/magenta.pic
A	gfx/player/magenta.png
A	gfx/player/magentab.2bpp
A	gfx/player/magentab.pic
A	gfx/player/magentab.png
A	gfx/player/red.2bpp
A	gfx/player/red.pic
A	gfx/player/redb.2bpp
A	gfx/player/redb.pic
A	gfx/player/shrink1.2bpp
A	gfx/player/shrink1.pic
A	gfx/player/shrink2.2bpp
A	gfx/player/shrink2.pic
A	gfx/pokedex/pokedex.2bpp
A	gfx/pokemon/back/abrab.2bpp
A	gfx/pokemon/back/abrab.pic
A	gfx/pokemon/back/aerodactylb.2bpp
A	gfx/pokemon/back/aerodactylb.pic
A	gfx/pokemon/back/alakazamb.2bpp
A	gfx/pokemon/back/alakazamb.pic
A	gfx/pokemon/back/animonb.2bpp
A	gfx/pokemon/back/animonb.pic
A	gfx/pokemon/back/animonb.png
A	gfx/pokemon/back/aquab.2bpp
A	gfx/pokemon/back/aquab.pic
A	gfx/pokemon/back/aquab.png
A	gfx/pokemon/back/aquariab.2bpp
A	gfx/pokemon/back/aquariab.pic
A	gfx/pokemon/back/aquariab.png
A	gfx/pokemon/back/arbokb.2bpp
A	gfx/pokemon/back/arbokb.pic
A	gfx/pokemon/back/arcanineb.2bpp
A	gfx/pokemon/back/arcanineb.pic
A	gfx/pokemon/back/articunob.2bpp
A	gfx/pokemon/back/articunob.pic
A	gfx/pokemon/back/beedrillb.2bpp
A	gfx/pokemon/back/beedrillb.pic
A	gfx/pokemon/back/bellsproutb.2bpp
A	gfx/pokemon/back/bellsproutb.pic
A	gfx/pokemon/back/blastoiseb.2bpp
A	gfx/pokemon/back/blastoiseb.pic
A	gfx/pokemon/back/bombseekerb.2bpp
A	gfx/pokemon/back/bombseekerb.pic
A	gfx/pokemon/back/bombseekerb.png
A	gfx/pokemon/back/bulbasaurb.2bpp
A	gfx/pokemon/back/bulbasaurb.pic
A	gfx/pokemon/back/butterfreeb.2bpp
A	gfx/pokemon/back/butterfreeb.pic
A	gfx/pokemon/back/caterpieb.2bpp
A	gfx/pokemon/back/caterpieb.pic
A	gfx/pokemon/back/champeonb.2bpp
A	gfx/pokemon/back/champeonb.pic
A	gfx/pokemon/back/champeonb.png
A	gfx/pokemon/back/chanseyb.2bpp
A	gfx/pokemon/back/chanseyb.pic
A	gfx/pokemon/back/charizardb.2bpp
A	gfx/pokemon/back/charizardb.pic
A	gfx/pokemon/back/charmanderb.2bpp
A	gfx/pokemon/back/charmanderb.pic
A	gfx/pokemon/back/charmeleonb.2bpp
A	gfx/pokemon/back/charmeleonb.pic
A	gfx/pokemon/back/clefableb.2bpp
A	gfx/pokemon/back/clefableb.pic
A	gfx/pokemon/back/clefairyb.2bpp
A	gfx/pokemon/back/clefairyb.pic
A	gfx/pokemon/back/cloysterb.2bpp
A	gfx/pokemon/back/cloysterb.pic
A	gfx/pokemon/back/cruiseb.2bpp
A	gfx/pokemon/back/cruiseb.pic
A	gfx/pokemon/back/cruiseb.png
A	gfx/pokemon/back/cuboneb.2bpp
A	gfx/pokemon/back/cuboneb.pic
A	gfx/pokemon/back/dewgongb.2bpp
A	gfx/pokemon/back/dewgongb.pic
A	gfx/pokemon/back/diglettb.2bpp
A	gfx/pokemon/back/diglettb.pic
A	gfx/pokemon/back/dittob.2bpp
A	gfx/pokemon/back/dittob.pic
A	gfx/pokemon/back/dodriob.2bpp
A	gfx/pokemon/back/dodriob.pic
A	gfx/pokemon/back/doduob.2bpp
A	gfx/pokemon/back/doduob.pic
A	gfx/pokemon/back/dragonairb.2bpp
A	gfx/pokemon/back/dragonairb.pic
A	gfx/pokemon/back/dragoniteb.2bpp
A	gfx/pokemon/back/dragoniteb.pic
A	gfx/pokemon/back/dratinib.2bpp
A	gfx/pokemon/back/dratinib.pic
A	gfx/pokemon/back/drowzeeb.2bpp
A	gfx/pokemon/back/drowzeeb.pic
A	gfx/pokemon/back/dugtriob.2bpp
A	gfx/pokemon/back/dugtriob.pic
A	gfx/pokemon/back/dynabearb.2bpp
A	gfx/pokemon/back/dynabearb.pic
A	gfx/pokemon/back/dynabearb.png
A	gfx/pokemon/back/eeveeb.2bpp
A	gfx/pokemon/back/eeveeb.pic
A	gfx/pokemon/back/ekansb.2bpp
A	gfx/pokemon/back/ekansb.pic
A	gfx/pokemon/back/electabuzzb.2bpp
A	gfx/pokemon/back/electabuzzb.pic
A	gfx/pokemon/back/electrodeb.2bpp
A	gfx/pokemon/back/electrodeb.pic
A	gfx/pokemon/back/exeggcuteb.2bpp
A	gfx/pokemon/back/exeggcuteb.pic
A	gfx/pokemon/back/exeggutorb.2bpp
A	gfx/pokemon/back/exeggutorb.pic
A	gfx/pokemon/back/farfetchdb.2bpp
A	gfx/pokemon/back/farfetchdb.pic
A	gfx/pokemon/back/fearowb.2bpp
A	gfx/pokemon/back/fearowb.pic
A	gfx/pokemon/back/flareonb.2bpp
A	gfx/pokemon/back/flareonb.pic
A	gfx/pokemon/back/gastlyb.2bpp
A	gfx/pokemon/back/gastlyb.pic
A	gfx/pokemon/back/gengarb.2bpp
A	gfx/pokemon/back/gengarb.pic
A	gfx/pokemon/back/geodudeb.2bpp
A	gfx/pokemon/back/geodudeb.pic
A	gfx/pokemon/back/gloomb.2bpp
A	gfx/pokemon/back/gloomb.pic
A	gfx/pokemon/back/golbatb.2bpp
A	gfx/pokemon/back/golbatb.pic
A	gfx/pokemon/back/goldeenb.2bpp
A	gfx/pokemon/back/goldeenb.pic
A	gfx/pokemon/back/golduckb.2bpp
A	gfx/pokemon/back/golduckb.pic
A	gfx/pokemon/back/golemb.2bpp
A	gfx/pokemon/back/golemb.pic
A	gfx/pokemon/back/gravelerb.2bpp
A	gfx/pokemon/back/gravelerb.pic
A	gfx/pokemon/back/grimerb.2bpp
A	gfx/pokemon/back/grimerb.pic
A	gfx/pokemon/back/grotesqueb.2bpp
A	gfx/pokemon/back/grotesqueb.pic
A	gfx/pokemon/back/grotesqueb.png
A	gfx/pokemon/back/growlitheb.2bpp
A	gfx/pokemon/back/growlitheb.pic
A	gfx/pokemon/back/gyaradosb.2bpp
A	gfx/pokemon/back/gyaradosb.pic
A	gfx/pokemon/back/haunterb.2bpp
A	gfx/pokemon/back/haunterb.pic
A	gfx/pokemon/back/hitmonchanb.2bpp
A	gfx/pokemon/back/hitmonchanb.pic
A	gfx/pokemon/back/hitmonleeb.2bpp
A	gfx/pokemon/back/hitmonleeb.pic
A	gfx/pokemon/back/honogumab.2bpp
A	gfx/pokemon/back/honogumab.pic
A	gfx/pokemon/back/honogumab.png
A	gfx/pokemon/back/horseab.2bpp
A	gfx/pokemon/back/horseab.pic
A	gfx/pokemon/back/hypnob.2bpp
A	gfx/pokemon/back/hypnob.pic
A	gfx/pokemon/back/ikarib.2bpp
A	gfx/pokemon/back/ikarib.pic
A	gfx/pokemon/back/ikarib.png
A	gfx/pokemon/back/ivysaurb.2bpp
A	gfx/pokemon/back/ivysaurb.pic
A	gfx/pokemon/back/jigglypuffb.2bpp
A	gfx/pokemon/back/jigglypuffb.pic
A	gfx/pokemon/back/jolteonb.2bpp
A	gfx/pokemon/back/jolteonb.pic
A	gfx/pokemon/back/jynxb.2bpp
A	gfx/pokemon/back/jynxb.pic
A	gfx/pokemon/back/kabutob.2bpp
A	gfx/pokemon/back/kabutob.pic
A	gfx/pokemon/back/kabutopsb.2bpp
A	gfx/pokemon/back/kabutopsb.pic
A	gfx/pokemon/back/kadabrab.2bpp
A	gfx/pokemon/back/kadabrab.pic
A	gfx/pokemon/back/kakunab.2bpp
A	gfx/pokemon/back/kakunab.pic
A	gfx/pokemon/back/kangaskhanb.2bpp
A	gfx/pokemon/back/kangaskhanb.pic
A	gfx/pokemon/back/kinglerb.2bpp
A	gfx/pokemon/back/kinglerb.pic
A	gfx/pokemon/back/koffingb.2bpp
A	gfx/pokemon/back/koffingb.pic
A	gfx/pokemon/back/kotorab.2bpp
A	gfx/pokemon/back/kotorab.pic
A	gfx/pokemon/back/kotorab.png
A	gfx/pokemon/back/krabbyb.2bpp
A	gfx/pokemon/back/krabbyb.pic
A	gfx/pokemon/back/kyonpanb.2bpp
A	gfx/pokemon/back/kyonpanb.pic
A	gfx/pokemon/back/kyonpanb.png
A	gfx/pokemon/back/laprasb.2bpp
A	gfx/pokemon/back/laprasb.pic
A	gfx/pokemon/back/lickitungb.2bpp
A	gfx/pokemon/back/lickitungb.pic
A	gfx/pokemon/back/machampb.2bpp
A	gfx/pokemon/back/machampb.pic
A	gfx/pokemon/back/machokeb.2bpp
A	gfx/pokemon/back/machokeb.pic
A	gfx/pokemon/back/machopb.2bpp
A	gfx/pokemon/back/machopb.pic
A	gfx/pokemon/back/madameb.2bpp
A	gfx/pokemon/back/madameb.pic
A	gfx/pokemon/back/madameb.png
A	gfx/pokemon/back/magikarpb.2bpp
A	gfx/pokemon/back/magikarpb.pic
A	gfx/pokemon/back/magmarb.2bpp
A	gfx/pokemon/back/magmarb.pic
A	gfx/pokemon/back/magnemiteb.2bpp
A	gfx/pokemon/back/magnemiteb.pic
A	gfx/pokemon/back/magnetonb.2bpp
A	gfx/pokemon/back/magnetonb.pic
A	gfx/pokemon/back/mankeyb.2bpp
A	gfx/pokemon/back/mankeyb.pic
A	gfx/pokemon/back/marowakb.2bpp
A	gfx/pokemon/back/marowakb.pic
A	gfx/pokemon/back/meowthb.2bpp
A	gfx/pokemon/back/meowthb.pic
A	gfx/pokemon/back/metapodb.2bpp
A	gfx/pokemon/back/metapodb.pic
A	gfx/pokemon/back/mewb.2bpp
A	gfx/pokemon/back/mewb.pic
A	gfx/pokemon/back/mewtwob.2bpp
A	gfx/pokemon/back/mewtwob.pic
A	gfx/pokemon/back/moltresb.2bpp
A	gfx/pokemon/back/moltresb.pic
A	gfx/pokemon/back/mr.mimeb.2bpp
A	gfx/pokemon/back/mr.mimeb.pic
A	gfx/pokemon/back/mukb.2bpp
A	gfx/pokemon/back/mukb.pic
A	gfx/pokemon/back/nidokingb.2bpp
A	gfx/pokemon/back/nidokingb.pic
A	gfx/pokemon/back/nidoqueenb.2bpp
A	gfx/pokemon/back/nidoqueenb.pic
A	gfx/pokemon/back/nidoranfb.2bpp
A	gfx/pokemon/back/nidoranfb.pic
A	gfx/pokemon/back/nidoranmb.2bpp
A	gfx/pokemon/back/nidoranmb.pic
A	gfx/pokemon/back/nidorinab.2bpp
A	gfx/pokemon/back/nidorinab.pic
A	gfx/pokemon/back/nidorinob.2bpp
A	gfx/pokemon/back/nidorinob.pic
A	gfx/pokemon/back/ninetalesb.2bpp
A	gfx/pokemon/back/ninetalesb.pic
A	gfx/pokemon/back/norowarab.2bpp
A	gfx/pokemon/back/norowarab.pic
A	gfx/pokemon/back/norowarab.png
A	gfx/pokemon/back/oddishb.2bpp
A	gfx/pokemon/back/oddishb.pic
A	gfx/pokemon/back/omanyteb.2bpp
A	gfx/pokemon/back/omanyteb.pic
A	gfx/pokemon/back/omastarb.2bpp
A	gfx/pokemon/back/omastarb.pic
A	gfx/pokemon/back/onixb.2bpp
A	gfx/pokemon/back/onixb.pic
A	gfx/pokemon/back/parasb.2bpp
A	gfx/pokemon/back/parasb.pic
A	gfx/pokemon/back/parasectb.2bpp
A	gfx/pokemon/back/parasectb.pic
A	gfx/pokemon/back/persianb.2bpp
A	gfx/pokemon/back/persianb.pic
A	gfx/pokemon/back/pidgeotb.2bpp
A	gfx/pokemon/back/pidgeotb.pic
A	gfx/pokemon/back/pidgeottob.2bpp
A	gfx/pokemon/back/pidgeottob.pic
A	gfx/pokemon/back/pidgeyb.2bpp
A	gfx/pokemon/back/pidgeyb.pic
A	gfx/pokemon/back/pikachub.2bpp
A	gfx/pokemon/back/pikachub.pic
A	gfx/pokemon/back/pinsirb.2bpp
A	gfx/pokemon/back/pinsirb.pic
A	gfx/pokemon/back/plucksb.2bpp
A	gfx/pokemon/back/plucksb.pic
A	gfx/pokemon/back/plucksb.png
A	gfx/pokemon/back/poliwagb.2bpp
A	gfx/pokemon/back/poliwagb.pic
A	gfx/pokemon/back/poliwhirlb.2bpp
A	gfx/pokemon/back/poliwhirlb.pic
A	gfx/pokemon/back/poliwrathb.2bpp
A	gfx/pokemon/back/poliwrathb.pic
A	gfx/pokemon/back/ponytab.2bpp
A	gfx/pokemon/back/ponytab.pic
A	gfx/pokemon/back/porygonb.2bpp
A	gfx/pokemon/back/porygonb.pic
A	gfx/pokemon/back/primeapeb.2bpp
A	gfx/pokemon/back/primeapeb.pic
A	gfx/pokemon/back/psyduckb.2bpp
A	gfx/pokemon/back/psyduckb.pic
A	gfx/pokemon/back/raichub.2bpp
A	gfx/pokemon/back/raichub.pic
A	gfx/pokemon/back/raitorab.2bpp
A	gfx/pokemon/back/raitorab.pic
A	gfx/pokemon/back/raitorab.png
A	gfx/pokemon/back/rapidashb.2bpp
A	gfx/pokemon/back/rapidashb.pic
A	gfx/pokemon/back/raticateb.2bpp
A	gfx/pokemon/back/raticateb.pic
A	gfx/pokemon/back/rattatab.2bpp
A	gfx/pokemon/back/rattatab.pic
A	gfx/pokemon/back/rhydonb.2bpp
A	gfx/pokemon/back/rhydonb.pic
A	gfx/pokemon/back/rhyhornb.2bpp
A	gfx/pokemon/back/rhyhornb.pic
A	gfx/pokemon/back/sandshrewb.2bpp
A	gfx/pokemon/back/sandshrewb.pic
A	gfx/pokemon/back/sandslashb.2bpp
A	gfx/pokemon/back/sandslashb.pic
A	gfx/pokemon/back/scytherb.2bpp
A	gfx/pokemon/back/scytherb.pic
A	gfx/pokemon/back/seadrab.2bpp
A	gfx/pokemon/back/seadrab.pic
A	gfx/pokemon/back/seakingb.2bpp
A	gfx/pokemon/back/seakingb.pic
A	gfx/pokemon/back/seelb.2bpp
A	gfx/pokemon/back/seelb.pic
A	gfx/pokemon/back/shellderb.2bpp
A	gfx/pokemon/back/shellderb.pic
A	gfx/pokemon/back/slowbrob.2bpp
A	gfx/pokemon/back/slowbrob.pic
A	gfx/pokemon/back/slowpokeb.2bpp
A	gfx/pokemon/back/slowpokeb.pic
A	gfx/pokemon/back/snorlaxb.2bpp
A	gfx/pokemon/back/snorlaxb.pic
A	gfx/pokemon/back/spearowb.2bpp
A	gfx/pokemon/back/spearowb.pic
A	gfx/pokemon/back/squirtleb.2bpp
A	gfx/pokemon/back/squirtleb.pic
A	gfx/pokemon/back/starmieb.2bpp
A	gfx/pokemon/back/starmieb.pic
A	gfx/pokemon/back/staryub.2bpp
A	gfx/pokemon/back/staryub.pic
A	gfx/pokemon/back/tangelab.2bpp
A	gfx/pokemon/back/tangelab.pic
A	gfx/pokemon/back/taurosb.2bpp
A	gfx/pokemon/back/taurosb.pic
A	gfx/pokemon/back/tentacoolb.2bpp
A	gfx/pokemon/back/tentacoolb.pic
A	gfx/pokemon/back/tentacruelb.2bpp
A	gfx/pokemon/back/tentacruelb.pic
A	gfx/pokemon/back/tsubomittob.2bpp
A	gfx/pokemon/back/tsubomittob.pic
A	gfx/pokemon/back/tsubomittob.png
A	gfx/pokemon/back/turbanb.2bpp
A	gfx/pokemon/back/turbanb.pic
A	gfx/pokemon/back/turbanb.png
A	gfx/pokemon/back/twinzb.2bpp
A	gfx/pokemon/back/twinzb.pic
A	gfx/pokemon/back/twinzb.png
A	gfx/pokemon/back/vaporeonb.2bpp
A	gfx/pokemon/back/vaporeonb.pic
A	gfx/pokemon/back/venomothb.2bpp
A	gfx/pokemon/back/venomothb.pic
A	gfx/pokemon/back/venonatb.2bpp
A	gfx/pokemon/back/venonatb.pic
A	gfx/pokemon/back/venusaurb.2bpp
A	gfx/pokemon/back/venusaurb.pic
A	gfx/pokemon/back/victreebelb.2bpp
A	gfx/pokemon/back/victreebelb.pic
A	gfx/pokemon/back/vileplumeb.2bpp
A	gfx/pokemon/back/vileplumeb.pic
A	gfx/pokemon/back/volbearb.2bpp
A	gfx/pokemon/back/volbearb.pic
A	gfx/pokemon/back/volbearb.png
A	gfx/pokemon/back/voltorbb.2bpp
A	gfx/pokemon/back/voltorbb.pic
A	gfx/pokemon/back/vulpixb.2bpp
A	gfx/pokemon/back/vulpixb.pic
A	gfx/pokemon/back/wartortleb.2bpp
A	gfx/pokemon/back/wartortleb.pic
A	gfx/pokemon/back/warwolfb.2bpp
A	gfx/pokemon/back/warwolfb.pic
A	gfx/pokemon/back/warwolfb.png
A	gfx/pokemon/back/weedleb.2bpp
A	gfx/pokemon/back/weedleb.pic
A	gfx/pokemon/back/weepinbellb.2bpp
A	gfx/pokemon/back/weepinbellb.pic
A	gfx/pokemon/back/weezingb.2bpp
A	gfx/pokemon/back/weezingb.pic
A	gfx/pokemon/back/wigglytuffb.2bpp
A	gfx/pokemon/back/wigglytuffb.pic
A	gfx/pokemon/back/wolfmanb.2bpp
A	gfx/pokemon/back/wolfmanb.pic
A	gfx/pokemon/back/wolfmanb.png
A	gfx/pokemon/back/zapdosb.2bpp
A	gfx/pokemon/back/zapdosb.pic
A	gfx/pokemon/back/zubatb.2bpp
A	gfx/pokemon/back/zubatb.pic
A	gfx/pokemon/front/Champeon.png
A	gfx/pokemon/front/abra.2bpp
A	gfx/pokemon/front/abra.pic
A	gfx/pokemon/front/aerodactyl.2bpp
A	gfx/pokemon/front/aerodactyl.pic
A	gfx/pokemon/front/alakazam.2bpp
A	gfx/pokemon/front/alakazam.pic
A	gfx/pokemon/front/animon.2bpp
A	gfx/pokemon/front/animon.pic
A	gfx/pokemon/front/animon.png
A	gfx/pokemon/front/aqua.2bpp
A	gfx/pokemon/front/aqua.pic
A	gfx/pokemon/front/aqua.png
A	gfx/pokemon/front/aquaria.2bpp
A	gfx/pokemon/front/aquaria.pic
A	gfx/pokemon/front/aquaria.png
A	gfx/pokemon/front/arbok.2bpp
A	gfx/pokemon/front/arbok.pic
A	gfx/pokemon/front/arcanine.2bpp
A	gfx/pokemon/front/arcanine.pic
A	gfx/pokemon/front/articuno.2bpp
A	gfx/pokemon/front/articuno.pic
A	gfx/pokemon/front/beedrill.2bpp
A	gfx/pokemon/front/beedrill.pic
A	gfx/pokemon/front/bellsprout.2bpp
A	gfx/pokemon/front/bellsprout.pic
A	gfx/pokemon/front/blastoise.2bpp
A	gfx/pokemon/front/blastoise.pic
A	gfx/pokemon/front/bombseeker.2bpp
A	gfx/pokemon/front/bombseeker.pic
A	gfx/pokemon/front/bombseeker.png
A	gfx/pokemon/front/bulbasaur.2bpp
A	gfx/pokemon/front/bulbasaur.pic
A	gfx/pokemon/front/butterfree.2bpp
A	gfx/pokemon/front/butterfree.pic
A	gfx/pokemon/front/caterpie.2bpp
A	gfx/pokemon/front/caterpie.pic
A	gfx/pokemon/front/champeon.2bpp
A	gfx/pokemon/front/champeon.pic
A	gfx/pokemon/front/champeon.png
A	gfx/pokemon/front/chansey.2bpp
A	gfx/pokemon/front/chansey.pic
A	gfx/pokemon/front/charizard.2bpp
A	gfx/pokemon/front/charizard.pic
A	gfx/pokemon/front/charmander.2bpp
A	gfx/pokemon/front/charmander.pic
A	gfx/pokemon/front/charmeleon.2bpp
A	gfx/pokemon/front/charmeleon.pic
A	gfx/pokemon/front/clefable.2bpp
A	gfx/pokemon/front/clefable.pic
A	gfx/pokemon/front/clefairy.2bpp
A	gfx/pokemon/front/clefairy.pic
A	gfx/pokemon/front/cloyster.2bpp
A	gfx/pokemon/front/cloyster.pic
A	gfx/pokemon/front/cruise.2bpp
A	gfx/pokemon/front/cruise.pic
A	gfx/pokemon/front/cruise.png
A	gfx/pokemon/front/cubone.2bpp
A	gfx/pokemon/front/cubone.pic
A	gfx/pokemon/front/dewgong.2bpp
A	gfx/pokemon/front/dewgong.pic
A	gfx/pokemon/front/diglett.2bpp
A	gfx/pokemon/front/diglett.pic
A	gfx/pokemon/front/ditto.2bpp
A	gfx/pokemon/front/ditto.pic
A	gfx/pokemon/front/dodrio.2bpp
A	gfx/pokemon/front/dodrio.pic
A	gfx/pokemon/front/doduo.2bpp
A	gfx/pokemon/front/doduo.pic
A	gfx/pokemon/front/dragonair.2bpp
A	gfx/pokemon/front/dragonair.pic
A	gfx/pokemon/front/dragonite.2bpp
A	gfx/pokemon/front/dragonite.pic
A	gfx/pokemon/front/dratini.2bpp
A	gfx/pokemon/front/dratini.pic
A	gfx/pokemon/front/drowzee.2bpp
A	gfx/pokemon/front/drowzee.pic
A	gfx/pokemon/front/dugtrio.2bpp
A	gfx/pokemon/front/dugtrio.pic
A	gfx/pokemon/front/dynabear.2bpp
A	gfx/pokemon/front/dynabear.pic
A	gfx/pokemon/front/dynabear.png
A	gfx/pokemon/front/eevee.2bpp
A	gfx/pokemon/front/eevee.pic
A	gfx/pokemon/front/ekans.2bpp
A	gfx/pokemon/front/ekans.pic
A	gfx/pokemon/front/electabuzz.2bpp
A	gfx/pokemon/front/electabuzz.pic
A	gfx/pokemon/front/electrode.2bpp
A	gfx/pokemon/front/electrode.pic
A	gfx/pokemon/front/exeggcute.2bpp
A	gfx/pokemon/front/exeggcute.pic
A	gfx/pokemon/front/exeggutor.2bpp
A	gfx/pokemon/front/exeggutor.pic
A	gfx/pokemon/front/farfetchd.2bpp
A	gfx/pokemon/front/farfetchd.pic
A	gfx/pokemon/front/fearow.2bpp
A	gfx/pokemon/front/fearow.pic
A	gfx/pokemon/front/flareon.2bpp
A	gfx/pokemon/front/flareon.pic
A	gfx/pokemon/front/fossilaerodactyl.2bpp
A	gfx/pokemon/front/fossilaerodactyl.pic
A	gfx/pokemon/front/fossilkabutops.2bpp
A	gfx/pokemon/front/fossilkabutops.pic
A	gfx/pokemon/front/gastly.2bpp
A	gfx/pokemon/front/gastly.pic
A	gfx/pokemon/front/gengar.2bpp
A	gfx/pokemon/front/gengar.pic
A	gfx/pokemon/front/geodude.2bpp
A	gfx/pokemon/front/geodude.pic
A	gfx/pokemon/front/gloom.2bpp
A	gfx/pokemon/front/gloom.pic
A	gfx/pokemon/front/golbat.2bpp
A	gfx/pokemon/front/golbat.pic
A	gfx/pokemon/front/goldeen.2bpp
A	gfx/pokemon/front/goldeen.pic
A	gfx/pokemon/front/golduck.2bpp
A	gfx/pokemon/front/golduck.pic
A	gfx/pokemon/front/golem.2bpp
A	gfx/pokemon/front/golem.pic
A	gfx/pokemon/front/graveler.2bpp
A	gfx/pokemon/front/graveler.pic
A	gfx/pokemon/front/grimer.2bpp
A	gfx/pokemon/front/grimer.pic
A	gfx/pokemon/front/grotesque.2bpp
A	gfx/pokemon/front/grotesque.pic
A	gfx/pokemon/front/grotesque.png
A	gfx/pokemon/front/growlithe.2bpp
A	gfx/pokemon/front/growlithe.pic
A	gfx/pokemon/front/gyarados.2bpp
A	gfx/pokemon/front/gyarados.pic
A	gfx/pokemon/front/haunter.2bpp
A	gfx/pokemon/front/haunter.pic
A	gfx/pokemon/front/hitmonchan.2bpp
A	gfx/pokemon/front/hitmonchan.pic
A	gfx/pokemon/front/hitmonlee.2bpp
A	gfx/pokemon/front/hitmonlee.pic
A	gfx/pokemon/front/honoguma.2bpp
A	gfx/pokemon/front/honoguma.pic
A	gfx/pokemon/front/honoguma.png
A	gfx/pokemon/front/horsea.2bpp
A	gfx/pokemon/front/horsea.pic
A	gfx/pokemon/front/hypno.2bpp
A	gfx/pokemon/front/hypno.pic
A	gfx/pokemon/front/ikari.2bpp
A	gfx/pokemon/front/ikari.pic
A	gfx/pokemon/front/ikari.png
A	gfx/pokemon/front/ivysaur.2bpp
A	gfx/pokemon/front/ivysaur.pic
A	gfx/pokemon/front/jigglypuff.2bpp
A	gfx/pokemon/front/jigglypuff.pic
A	gfx/pokemon/front/jolteon.2bpp
A	gfx/pokemon/front/jolteon.pic
A	gfx/pokemon/front/jynx.2bpp
A	gfx/pokemon/front/jynx.pic
A	gfx/pokemon/front/kabuto.2bpp
A	gfx/pokemon/front/kabuto.pic
A	gfx/pokemon/front/kabutops.2bpp
A	gfx/pokemon/front/kabutops.pic
A	gfx/pokemon/front/kadabra.2bpp
A	gfx/pokemon/front/kadabra.pic
A	gfx/pokemon/front/kakuna.2bpp
A	gfx/pokemon/front/kakuna.pic
A	gfx/pokemon/front/kangaskhan.2bpp
A	gfx/pokemon/front/kangaskhan.pic
A	gfx/pokemon/front/kingler.2bpp
A	gfx/pokemon/front/kingler.pic
A	gfx/pokemon/front/koffing.2bpp
A	gfx/pokemon/front/koffing.pic
A	gfx/pokemon/front/kotora.2bpp
A	gfx/pokemon/front/kotora.pic
A	gfx/pokemon/front/kotora.png
A	gfx/pokemon/front/krabby.2bpp
A	gfx/pokemon/front/krabby.pic
A	gfx/pokemon/front/kyonpan.2bpp
A	gfx/pokemon/front/kyonpan.pic
A	gfx/pokemon/front/kyonpan.png
A	gfx/pokemon/front/lapras.2bpp
A	gfx/pokemon/front/lapras.pic
A	gfx/pokemon/front/lickitung.2bpp
A	gfx/pokemon/front/lickitung.pic
A	gfx/pokemon/front/machamp.2bpp
A	gfx/pokemon/front/machamp.pic
A	gfx/pokemon/front/machoke.2bpp
A	gfx/pokemon/front/machoke.pic
A	gfx/pokemon/front/machop.2bpp
A	gfx/pokemon/front/machop.pic
A	gfx/pokemon/front/madame.2bpp
A	gfx/pokemon/front/madame.pic
A	gfx/pokemon/front/madame.png
A	gfx/pokemon/front/magikarp.2bpp
A	gfx/pokemon/front/magikarp.pic
A	gfx/pokemon/front/magmar.2bpp
A	gfx/pokemon/front/magmar.pic
A	gfx/pokemon/front/magnemite.2bpp
A	gfx/pokemon/front/magnemite.pic
A	gfx/pokemon/front/magneton.2bpp
A	gfx/pokemon/front/magneton.pic
A	gfx/pokemon/front/mankey.2bpp
A	gfx/pokemon/front/mankey.pic
A	gfx/pokemon/front/marowak.2bpp
A	gfx/pokemon/front/marowak.pic
A	gfx/pokemon/front/meowth.2bpp
A	gfx/pokemon/front/meowth.pic
A	gfx/pokemon/front/metapod.2bpp
A	gfx/pokemon/front/metapod.pic
A	gfx/pokemon/front/mew.2bpp
A	gfx/pokemon/front/mew.pic
A	gfx/pokemon/front/mewtwo.2bpp
A	gfx/pokemon/front/mewtwo.pic
A	gfx/pokemon/front/moltres.2bpp
A	gfx/pokemon/front/moltres.pic
A	gfx/pokemon/front/mr.mime.2bpp
A	gfx/pokemon/front/mr.mime.pic
A	gfx/pokemon/front/muk.2bpp
A	gfx/pokemon/front/muk.pic
A	gfx/pokemon/front/nidoking.2bpp
A	gfx/pokemon/front/nidoking.pic
A	gfx/pokemon/front/nidoqueen.2bpp
A	gfx/pokemon/front/nidoqueen.pic
A	gfx/pokemon/front/nidoranf.2bpp
A	gfx/pokemon/front/nidoranf.pic
A	gfx/pokemon/front/nidoranm.2bpp
A	gfx/pokemon/front/nidoranm.pic
A	gfx/pokemon/front/nidorina.2bpp
A	gfx/pokemon/front/nidorina.pic
A	gfx/pokemon/front/nidorino.2bpp
A	gfx/pokemon/front/nidorino.pic
A	gfx/pokemon/front/ninetales.2bpp
A	gfx/pokemon/front/ninetales.pic
A	gfx/pokemon/front/norowara.2bpp
A	gfx/pokemon/front/norowara.pic
A	gfx/pokemon/front/norowara.png
A	gfx/pokemon/front/oddish.2bpp
A	gfx/pokemon/front/oddish.pic
A	gfx/pokemon/front/omanyte.2bpp
A	gfx/pokemon/front/omanyte.pic
A	gfx/pokemon/front/omastar.2bpp
A	gfx/pokemon/front/omastar.pic
A	gfx/pokemon/front/onix.2bpp
A	gfx/pokemon/front/onix.pic
A	gfx/pokemon/front/paras.2bpp
A	gfx/pokemon/front/paras.pic
A	gfx/pokemon/front/parasect.2bpp
A	gfx/pokemon/front/parasect.pic
A	gfx/pokemon/front/persian.2bpp
A	gfx/pokemon/front/persian.pic
A	gfx/pokemon/front/pidgeot.2bpp
A	gfx/pokemon/front/pidgeot.pic
A	gfx/pokemon/front/pidgeotto.2bpp
A	gfx/pokemon/front/pidgeotto.pic
A	gfx/pokemon/front/pidgey.2bpp
A	gfx/pokemon/front/pidgey.pic
A	gfx/pokemon/front/pikachu.2bpp
A	gfx/pokemon/front/pikachu.pic
A	gfx/pokemon/front/pinsir.2bpp
A	gfx/pokemon/front/pinsir.pic
A	gfx/pokemon/front/plucks.2bpp
A	gfx/pokemon/front/plucks.pic
A	gfx/pokemon/front/plucks.png
A	gfx/pokemon/front/poliwag.2bpp
A	gfx/pokemon/front/poliwag.pic
A	gfx/pokemon/front/poliwhirl.2bpp
A	gfx/pokemon/front/poliwhirl.pic
A	gfx/pokemon/front/poliwrath.2bpp
A	gfx/pokemon/front/poliwrath.pic
A	gfx/pokemon/front/ponyta.2bpp
A	gfx/pokemon/front/ponyta.pic
A	gfx/pokemon/front/porygon.2bpp
A	gfx/pokemon/front/porygon.pic
A	gfx/pokemon/front/primeape.2bpp
A	gfx/pokemon/front/primeape.pic
A	gfx/pokemon/front/psyduck.2bpp
A	gfx/pokemon/front/psyduck.pic
A	gfx/pokemon/front/raichu.2bpp
A	gfx/pokemon/front/raichu.pic
A	gfx/pokemon/front/raitora.2bpp
A	gfx/pokemon/front/raitora.pic
A	gfx/pokemon/front/raitora.png
A	gfx/pokemon/front/rapidash.2bpp
A	gfx/pokemon/front/rapidash.pic
A	gfx/pokemon/front/raticate.2bpp
A	gfx/pokemon/front/raticate.pic
A	gfx/pokemon/front/rattata.2bpp
A	gfx/pokemon/front/rattata.pic
A	gfx/pokemon/front/rhydon.2bpp
A	gfx/pokemon/front/rhydon.pic
A	gfx/pokemon/front/rhyhorn.2bpp
A	gfx/pokemon/front/rhyhorn.pic
A	gfx/pokemon/front/sandshrew.2bpp
A	gfx/pokemon/front/sandshrew.pic
A	gfx/pokemon/front/sandslash.2bpp
A	gfx/pokemon/front/sandslash.pic
A	gfx/pokemon/front/scyther.2bpp
A	gfx/pokemon/front/scyther.pic
A	gfx/pokemon/front/seadra.2bpp
A	gfx/pokemon/front/seadra.pic
A	gfx/pokemon/front/seaking.2bpp
A	gfx/pokemon/front/seaking.pic
A	gfx/pokemon/front/seel.2bpp
A	gfx/pokemon/front/seel.pic
A	gfx/pokemon/front/shellder.2bpp
A	gfx/pokemon/front/shellder.pic
A	gfx/pokemon/front/slowbro.2bpp
A	gfx/pokemon/front/slowbro.pic
A	gfx/pokemon/front/slowpoke.2bpp
A	gfx/pokemon/front/slowpoke.pic
A	gfx/pokemon/front/snorlax.2bpp
A	gfx/pokemon/front/snorlax.pic
A	gfx/pokemon/front/spearow.2bpp
A	gfx/pokemon/front/spearow.pic
A	gfx/pokemon/front/squirtle.2bpp
A	gfx/pokemon/front/squirtle.pic
A	gfx/pokemon/front/starmie.2bpp
A	gfx/pokemon/front/starmie.pic
A	gfx/pokemon/front/staryu.2bpp
A	gfx/pokemon/front/staryu.pic
A	gfx/pokemon/front/tangela.2bpp
A	gfx/pokemon/front/tangela.pic
A	gfx/pokemon/front/tauros.2bpp
A	gfx/pokemon/front/tauros.pic
A	gfx/pokemon/front/tentacool.2bpp
A	gfx/pokemon/front/tentacool.pic
A	gfx/pokemon/front/tentacruel.2bpp
A	gfx/pokemon/front/tentacruel.pic
A	gfx/pokemon/front/tsubomitto.2bpp
A	gfx/pokemon/front/tsubomitto.pic
A	gfx/pokemon/front/tsubomitto.png
A	gfx/pokemon/front/turban.2bpp
A	gfx/pokemon/front/turban.pic
A	gfx/pokemon/front/turban.png
A	gfx/pokemon/front/twinz.2bpp
A	gfx/pokemon/front/twinz.pic
A	gfx/pokemon/front/twinz.png
A	gfx/pokemon/front/vaporeon.2bpp
A	gfx/pokemon/front/vaporeon.pic
A	gfx/pokemon/front/venomoth.2bpp
A	gfx/pokemon/front/venomoth.pic
A	gfx/pokemon/front/venonat.2bpp
A	gfx/pokemon/front/venonat.pic
A	gfx/pokemon/front/venusaur.2bpp
A	gfx/pokemon/front/venusaur.pic
A	gfx/pokemon/front/victreebel.2bpp
A	gfx/pokemon/front/victreebel.pic
A	gfx/pokemon/front/vileplume.2bpp
A	gfx/pokemon/front/vileplume.pic
A	gfx/pokemon/front/volbear.2bpp
A	gfx/pokemon/front/volbear.pic
A	gfx/pokemon/front/volbear.png
A	gfx/pokemon/front/voltorb.2bpp
A	gfx/pokemon/front/voltorb.pic
A	gfx/pokemon/front/vulpix.2bpp
A	gfx/pokemon/front/vulpix.pic
A	gfx/pokemon/front/wartortle.2bpp
A	gfx/pokemon/front/wartortle.pic
A	gfx/pokemon/front/warwolf.2bpp
A	gfx/pokemon/front/warwolf.pic
A	gfx/pokemon/front/warwolf.png
A	gfx/pokemon/front/weedle.2bpp
A	gfx/pokemon/front/weedle.pic
A	gfx/pokemon/front/weepinbell.2bpp
A	gfx/pokemon/front/weepinbell.pic
A	gfx/pokemon/front/weezing.2bpp
A	gfx/pokemon/front/weezing.pic
A	gfx/pokemon/front/wigglytuff.2bpp
A	gfx/pokemon/front/wigglytuff.pic
A	gfx/pokemon/front/wolfman.2bpp
A	gfx/pokemon/front/wolfman.pic
A	gfx/pokemon/front/wolfman.png
A	gfx/pokemon/front/zapdos.2bpp
A	gfx/pokemon/front/zapdos.pic
A	gfx/pokemon/front/zubat.2bpp
A	gfx/pokemon/front/zubat.pic
A	gfx/printer/01.2bpp
A	gfx/printer/hp.1bpp
A	gfx/printer/lv.1bpp
A	gfx/sgb/border.2bpp
A	gfx/slots/slots_1.2bpp
A	gfx/slots/slots_2.2bpp
A	gfx/splash/copyright.2bpp
A	gfx/splash/falling_star.2bpp
A	gfx/splash/gamefreak_logo.2bpp
A	gfx/splash/gamefreak_presents.2bpp
M	gfx/sprites.asm
A	gfx/sprites/agatha.2bpp
A	gfx/sprites/arena_r.2bpp
A	gfx/sprites/arena_r.png
A	gfx/sprites/arena_tl.2bpp
A	gfx/sprites/arena_tl.png
A	gfx/sprites/arena_top.2bpp
A	gfx/sprites/arena_top.png
A	gfx/sprites/arena_tr.2bpp
A	gfx/sprites/arena_tr.png
A	gfx/sprites/balding_guy.2bpp
A	gfx/sprites/beauty.2bpp
A	gfx/sprites/bike_shop_clerk.2bpp
A	gfx/sprites/biker.2bpp
A	gfx/sprites/bird.2bpp
A	gfx/sprites/blue.2bpp
A	gfx/sprites/boulder.2bpp
A	gfx/sprites/brunette_girl.2bpp
A	gfx/sprites/bruno.2bpp
A	gfx/sprites/bulbasaur.2bpp
A	gfx/sprites/cable_wall_sign.2bpp
A	gfx/sprites/cable_wall_sign.png
A	gfx/sprites/captain.2bpp
A	gfx/sprites/channeler.2bpp
A	gfx/sprites/chansey.2bpp
A	gfx/sprites/clerk.2bpp
A	gfx/sprites/clipboard.2bpp
A	gfx/sprites/club_stool.2bpp
A	gfx/sprites/club_stool.png
A	gfx/sprites/cook.2bpp
A	gfx/sprites/cooltrainer_f.2bpp
A	gfx/sprites/cooltrainer_m.2bpp
A	gfx/sprites/daisy.2bpp
A	gfx/sprites/fairy.2bpp
A	gfx/sprites/fisher.2bpp
A	gfx/sprites/fishing_guru.2bpp
A	gfx/sprites/fossil.2bpp
A	gfx/sprites/gambler.2bpp
A	gfx/sprites/gambler_asleep.2bpp
A	gfx/sprites/gameboy_kid.2bpp
A	gfx/sprites/gentleman.2bpp
A	gfx/sprites/giovanni.2bpp
A	gfx/sprites/girl.2bpp
A	gfx/sprites/gramps.2bpp
A	gfx/sprites/granny.2bpp
A	gfx/sprites/guard.2bpp
A	gfx/sprites/gym_guide.2bpp
A	gfx/sprites/hiker.2bpp
A	gfx/sprites/james.2bpp
A	gfx/sprites/jessie.2bpp
A	gfx/sprites/jigglypuff.2bpp
A	gfx/sprites/koga.2bpp
A	gfx/sprites/lance.2bpp
A	gfx/sprites/link_console_l.2bpp
A	gfx/sprites/link_console_l.png
A	gfx/sprites/link_console_r.2bpp
A	gfx/sprites/link_console_r.png
A	gfx/sprites/link_receptionist.2bpp
A	gfx/sprites/little_boy.2bpp
A	gfx/sprites/little_girl.2bpp
A	gfx/sprites/lorelei.2bpp
A	gfx/sprites/magenta.2bpp
A	gfx/sprites/magenta.png
A	gfx/sprites/magenta_bike.2bpp
A	gfx/sprites/magenta_bike.png
A	gfx/sprites/middle_aged_man.2bpp
A	gfx/sprites/middle_aged_woman.2bpp
A	gfx/sprites/mom.2bpp
A	gfx/sprites/monster.2bpp
A	gfx/sprites/mr_fuji.2bpp
A	gfx/sprites/nurse.2bpp
A	gfx/sprites/oak.2bpp
A	gfx/sprites/oddish.2bpp
A	gfx/sprites/officer_jenny.2bpp
A	gfx/sprites/old_amber.2bpp
A	gfx/sprites/paper.2bpp
A	gfx/sprites/pikachu.2bpp
A	gfx/sprites/poke_ball.2bpp
A	gfx/sprites/pokedex.2bpp
A	gfx/sprites/question_mark.2bpp
A	gfx/sprites/red.2bpp
A	gfx/sprites/red_bike.2bpp
A	gfx/sprites/rocker.2bpp
A	gfx/sprites/rocket.2bpp
A	gfx/sprites/safari_zone_worker.2bpp
A	gfx/sprites/sailor.2bpp
A	gfx/sprites/sandshrew.2bpp
A	gfx/sprites/scientist.2bpp
A	gfx/sprites/seel.2bpp
A	gfx/sprites/silph_president.2bpp
A	gfx/sprites/silph_worker_f.2bpp
A	gfx/sprites/silph_worker_m.2bpp
A	gfx/sprites/snorlax.2bpp
A	gfx/sprites/super_nerd.2bpp
A	gfx/sprites/surfing_pikachu.2bpp
A	gfx/sprites/swimmer.2bpp
A	gfx/sprites/waiter.2bpp
A	gfx/sprites/warden.2bpp
A	gfx/sprites/youngster.2bpp
M	gfx/surfing_pikachu.asm
A	gfx/surfing_pikachu/surfing_pikachu_1a.2bpp
A	gfx/surfing_pikachu/surfing_pikachu_1b.2bpp
A	gfx/surfing_pikachu/surfing_pikachu_1c.2bpp
A	gfx/surfing_pikachu/surfing_pikachu_2.2bpp
M	gfx/tilesets.asm
A	gfx/tilesets/beach_house.2bpp
A	gfx/tilesets/cavern.2bpp
A	gfx/tilesets/cemetery.2bpp
A	gfx/tilesets/club.2bpp
A	gfx/tilesets/facility.2bpp
A	gfx/tilesets/flower/flower1.2bpp
A	gfx/tilesets/flower/flower2.2bpp
A	gfx/tilesets/flower/flower3.2bpp
A	gfx/tilesets/forest.2bpp
A	gfx/tilesets/gate.2bpp
A	gfx/tilesets/gym.2bpp
A	gfx/tilesets/house.2bpp
A	gfx/tilesets/interior.2bpp
A	gfx/tilesets/lab.2bpp
A	gfx/tilesets/lobby.2bpp
A	gfx/tilesets/mansion.2bpp
A	gfx/tilesets/overworld.2bpp
A	gfx/tilesets/plateau.2bpp
A	gfx/tilesets/pokecenter.2bpp
A	gfx/tilesets/pokecenter_netcafe.2bpp
A	gfx/tilesets/pokecenter_netcafe.png
A	gfx/tilesets/reds_house.2bpp
A	gfx/tilesets/ship.2bpp
A	gfx/tilesets/ship_port.2bpp
A	gfx/tilesets/underground.2bpp
A	gfx/title/blue_version.1bpp
M	gfx/title/blue_version.png
A	gfx/title/gamefreak_inc.2bpp
A	gfx/title/magenta_placeholder.2bpp
A	gfx/title/magenta_placeholder.png
A	gfx/title/nine.2bpp
M	gfx/title/pikachu.tilemap
A	gfx/title/pikachu_bg.2bpp
M	gfx/title/pikachu_bg.png
A	gfx/title/pikachu_ob.2bpp
M	gfx/title/pikachu_ob.png
A	gfx/title/player.2bpp
M	gfx/title/player.png
A	gfx/title/pokemon_logo.2bpp
M	gfx/title/pokemon_logo.png
A	gfx/title/pokemon_logo_corner.2bpp
A	gfx/title/pokemon_logo_japan.2bpp
A	gfx/town_map/mon_nest_icon.1bpp
A	gfx/town_map/town_map.2bpp
A	gfx/town_map/town_map_cursor.1bpp
A	gfx/town_map/up_arrow.1bpp
A	gfx/trade/bubble.2bpp
A	gfx/trade/cable_ball.2bpp
A	gfx/trade/game_boy.2bpp
A	gfx/trade/link_cable.2bpp
M	gfx/trainer_card.asm
A	gfx/trainer_card/badge_numbers.2bpp
A	gfx/trainer_card/badges.2bpp
M	gfx/trainer_card/badges.png
D	gfx/trainer_card/blank_leader_names.png
A	gfx/trainer_card/circle_tile.2bpp
A	gfx/trainer_card/trainer_info.2bpp
A	gfx/trainers/agatha.2bpp
A	gfx/trainers/agatha.pic
A	gfx/trainers/beauty.2bpp
A	gfx/trainers/beauty.pic
A	gfx/trainers/biker.2bpp
A	gfx/trainers/biker.pic
A	gfx/trainers/birdkeeper.2bpp
A	gfx/trainers/birdkeeper.pic
A	gfx/trainers/blackbelt.2bpp
A	gfx/trainers/blackbelt.pic
A	gfx/trainers/blaine.2bpp
A	gfx/trainers/blaine.pic
A	gfx/trainers/blue.2bpp
A	gfx/trainers/blue.pic
A	gfx/trainers/blue.png
A	gfx/trainers/brock.2bpp
A	gfx/trainers/brock.pic
A	gfx/trainers/bruno.2bpp
A	gfx/trainers/bruno.pic
A	gfx/trainers/bugcatcher.2bpp
A	gfx/trainers/bugcatcher.pic
A	gfx/trainers/burglar.2bpp
A	gfx/trainers/burglar.pic
A	gfx/trainers/channeler.2bpp
A	gfx/trainers/channeler.pic
A	gfx/trainers/cooltrainerf.2bpp
A	gfx/trainers/cooltrainerf.pic
A	gfx/trainers/cooltrainerm.2bpp
A	gfx/trainers/cooltrainerm.pic
A	gfx/trainers/cueball.2bpp
A	gfx/trainers/cueball.pic
A	gfx/trainers/engineer.2bpp
A	gfx/trainers/engineer.pic
A	gfx/trainers/erika.2bpp
A	gfx/trainers/erika.pic
A	gfx/trainers/fisher.2bpp
A	gfx/trainers/fisher.pic
A	gfx/trainers/gambler.2bpp
A	gfx/trainers/gambler.pic
A	gfx/trainers/gentleman.2bpp
A	gfx/trainers/gentleman.pic
A	gfx/trainers/giovanni.2bpp
A	gfx/trainers/giovanni.pic
A	gfx/trainers/green.2bpp
A	gfx/trainers/green.pic
A	gfx/trainers/green.png
A	gfx/trainers/hiker.2bpp
A	gfx/trainers/hiker.pic
A	gfx/trainers/jessiejames.2bpp
A	gfx/trainers/jessiejames.pic
A	gfx/trainers/jr.trainerf.2bpp
A	gfx/trainers/jr.trainerf.pic
A	gfx/trainers/jr.trainerm.2bpp
A	gfx/trainers/jr.trainerm.pic
A	gfx/trainers/juggler.2bpp
A	gfx/trainers/juggler.pic
A	gfx/trainers/koga.2bpp
A	gfx/trainers/koga.pic
A	gfx/trainers/lance.2bpp
A	gfx/trainers/lance.pic
A	gfx/trainers/lass.2bpp
A	gfx/trainers/lass.pic
A	gfx/trainers/lorelei.2bpp
A	gfx/trainers/lorelei.pic
A	gfx/trainers/lt.surge.2bpp
A	gfx/trainers/lt.surge.pic
A	gfx/trainers/misty.2bpp
A	gfx/trainers/misty.pic
A	gfx/trainers/officer_jenny.2bpp
A	gfx/trainers/officer_jenny.pic
A	gfx/trainers/officer_jenny.png
A	gfx/trainers/pokemaniac.2bpp
A	gfx/trainers/pokemaniac.pic
A	gfx/trainers/prof.oak.2bpp
A	gfx/trainers/prof.oak.pic
A	gfx/trainers/psychic.2bpp
A	gfx/trainers/psychic.pic
A	gfx/trainers/red.2bpp
A	gfx/trainers/red.pic
A	gfx/trainers/red.png
A	gfx/trainers/rival1.2bpp
A	gfx/trainers/rival1.pic
M	gfx/trainers/rival1.png
A	gfx/trainers/rival2.2bpp
A	gfx/trainers/rival2.pic
M	gfx/trainers/rival2.png
A	gfx/trainers/rival3.2bpp
A	gfx/trainers/rival3.pic
M	gfx/trainers/rival3.png
A	gfx/trainers/rocker.2bpp
A	gfx/trainers/rocker.pic
A	gfx/trainers/rocket.2bpp
A	gfx/trainers/rocket.pic
A	gfx/trainers/sabrina.2bpp
A	gfx/trainers/sabrina.pic
A	gfx/trainers/sailor.2bpp
A	gfx/trainers/sailor.pic
A	gfx/trainers/scientist.2bpp
A	gfx/trainers/scientist.pic
A	gfx/trainers/supernerd.2bpp
A	gfx/trainers/supernerd.pic
A	gfx/trainers/swimmer.2bpp
A	gfx/trainers/swimmer.pic
A	gfx/trainers/tamer.2bpp
A	gfx/trainers/tamer.pic
A	gfx/trainers/youngster.2bpp
A	gfx/trainers/youngster.pic
A	home/.pikachu.asm.kate-swp
A	home/.pokemon.asm.kate-swp
A	home/.text_script.asm.kate-swp
M	home/header.asm
M	home/load_font.asm
M	home/map_objects.asm
M	home/names2.asm
M	home/overworld.asm
M	home/overworld_text.asm
M	home/pics.asm
M	home/pikachu.asm
M	home/pikachu_cries.asm
M	home/pokemon.asm
M	home/serial.asm
M	home/text_script.asm
M	home/trainers.asm
M	home/trainers2.asm
A	install.sh
M	layout.link
A	macros/.farcall.asm.kate-swp
A	macros/.pikachu.asm.kate-swp
M	macros/farcall.asm
M	macros/pikachu.asm
M	main.asm
M	maps.asm
M	maps/BillsHouse.blk
A	maps/BondBridge.blk
A	maps/CapeBrink.blk
M	maps/CeladonPokecenter.blk
M	maps/CeruleanPokecenter.blk
M	maps/CinnabarPokecenter.blk
M	maps/Colosseum.blk
A	maps/DottedHole.blk
A	maps/FarawayIslandExterior.blk
A	maps/FarawayIslandInterior.blk
A	maps/FiveIsland.blk
A	maps/FiveIsleMeadow.blk
A	maps/FourIsland.blk
A	maps/FourIslandHouse.blk
M	maps/FuchsiaPokecenter.blk
A	maps/IcefallCave.blk
M	maps/IndigoPlateauLobby.blk
A	maps/KindleRoad.blk
M	maps/LavenderPokecenter.blk
A	maps/LostCave.blk
R100	maps/LoreleisRoom.blk	maps/MistysRoom.blk
A	maps/MtEmberExterior.blk
A	maps/MtEmberInterior.blk
M	maps/MtMoonPokecenter.blk
A	maps/OneIsland.blk
A	maps/OneIslandPC.blk
M	maps/PewterPokecenter.blk
M	maps/RockTunnelPokecenter.blk
A	maps/RocketWarehouse.blk
M	maps/SaffronPokecenter.blk
A	maps/SevaultCanyon.blk
A	maps/SevenIsland.blk
A	maps/SeviiMart.blk
A	maps/SeviiPokecenter.blk
A	maps/SixIsland.blk
A	maps/TanobyRuins.blk
A	maps/ThreeIsland.blk
A	maps/TwoIsland.blk
A	maps/TwoIslandHouse.blk
M	maps/UnusedPokecenterCopy.blk
M	maps/VermilionPokecenter.blk
M	maps/ViridianPokecenter.blk
A	maps/WaterPath.blk
A	part2a_blk.py
M	ram/hram.asm
M	ram/sram.asm
M	ram/wram.asm
A	scripts/.CeladonMansion1F.asm.kate-swp
A	scripts/.CeladonMansion1F_2.asm.kate-swp
A	scripts/.CeruleanMelaniesHouse.asm.kate-swp
A	scripts/.CinnabarGym.asm.kate-swp
A	scripts/.Daycare.asm.kate-swp
A	scripts/.GameCorner.asm.kate-swp
A	scripts/.GameCorner_2.asm.kate-swp
A	scripts/.MtMoonB2F_2.asm.kate-swp
A	scripts/.Museum2F.asm.kate-swp
A	scripts/.OaksLab.asm.kate-swp
A	scripts/.PewterGym.asm.kate-swp
A	scripts/.PewterPokecenter_2.asm.kate-swp
A	scripts/.PokemonTower2F_2.asm.kate-swp
A	scripts/.ViridianCity_2.asm.kate-swp
M	scripts/BillsHouse.asm
M	scripts/BillsHouse_2.asm
A	scripts/BondBridge.asm
A	scripts/CapeBrink.asm
M	scripts/CeladonMansion1F.asm
M	scripts/CeladonMansion1F_2.asm
M	scripts/CeruleanBadgeHouse.asm
M	scripts/CeruleanGym.asm
M	scripts/CeruleanMelaniesHouse.asm
M	scripts/ChampionsRoom.asm
M	scripts/CinnabarGym.asm
M	scripts/CinnabarPokecenter.asm
M	scripts/Colosseum.asm
M	scripts/Daycare.asm
A	scripts/DottedHole.asm
A	scripts/FarawayIslandExterior.asm
A	scripts/FarawayIslandInterior.asm
A	scripts/FiveIsland.asm
A	scripts/FiveIsleMeadow.asm
A	scripts/FourIsland.asm
A	scripts/FourIslandHouse.asm
M	scripts/FuchsiaGym.asm
M	scripts/GameCorner.asm
M	scripts/GameCorner_2.asm
M	scripts/HallOfFame.asm
A	scripts/IcefallCave.asm
M	scripts/IndigoPlateauLobby.asm
A	scripts/KindleRoad.asm
D	scripts/LoreleisRoom.asm
A	scripts/LostCave.asm
A	scripts/MistysRoom.asm
A	scripts/MtEmberExterior.asm
A	scripts/MtEmberInterior.asm
M	scripts/MtMoonB2F.asm
M	scripts/MtMoonB2F_2.asm
M	scripts/Museum2F.asm
M	scripts/OaksLab.asm
M	scripts/OaksLab_2.asm
A	scripts/OneIsland.asm
A	scripts/OneIslandPC.asm
M	scripts/PalletTown.asm
M	scripts/PewterCity.asm
M	scripts/PewterGym.asm
M	scripts/PewterPokecenter.asm
M	scripts/PewterPokecenter_2.asm
M	scripts/PokemonFanClub.asm
M	scripts/PokemonTower2F.asm
M	scripts/PokemonTower2F_2.asm
M	scripts/PowerPlant.asm
M	scripts/RedsHouse1F_2.asm
A	scripts/RocketWarehouse.asm
M	scripts/Route22.asm
M	scripts/Route23.asm
M	scripts/Route25.asm
M	scripts/Route5Gate.asm
M	scripts/SaffronGym.asm
A	scripts/SevaultCanyon.asm
A	scripts/SevenIsland.asm
A	scripts/SeviiMart.asm
A	scripts/SeviiPokecenter.asm
M	scripts/SilphCo7F.asm
A	scripts/SixIsland.asm
M	scripts/SummerBeachHouse.asm
A	scripts/TanobyRuins.asm
A	scripts/ThreeIsland.asm
M	scripts/TradeCenter.asm
A	scripts/TwoIsland.asm
A	scripts/TwoIslandHouse.asm
M	scripts/VermilionCity.asm
M	scripts/VictoryRoad1F.asm
M	scripts/VictoryRoad2F.asm
M	scripts/VictoryRoad3F.asm
M	scripts/ViridianCity.asm
M	scripts/ViridianCity_2.asm
A	scripts/WaterPath.asm
M	text.asm
M	text/BluesHouse.asm
A	text/BondBridge.asm
A	text/CapeBrink.asm
M	text/CeruleanBadgeHouse.asm
M	text/CeruleanBadgeHouse_2.asm
M	text/CeruleanCity.asm
M	text/CeruleanGym.asm
M	text/ChampionsRoom.asm
M	text/CinnabarPokecenter.asm
A	text/DottedHole.asm
A	text/FarawayIslandExterior.asm
A	text/FarawayIslandInterior.asm
A	text/FiveIsland.asm
A	text/FiveIsleMeadow.asm
A	text/FourIsland.asm
A	text/FourIslandHouse.asm
M	text/FuchsiaGym.asm
A	text/IcefallCave.asm
A	text/KindleRoad.asm
M	text/LancesRoom.asm
D	text/LoreleisRoom.asm
A	text/LostCave.asm
A	text/MistysRoom.asm
A	text/MtEmberExterior.asm
A	text/MtEmberInterior.asm
M	text/MtMoonPokecenter.asm
M	text/OaksLab.asm
A	text/OneIsland.asm
A	text/OneIslandPC.asm
M	text/PalletTown.asm
M	text/PewterGym.asm
M	text/PokemonMansion2F.asm
M	text/PokemonTower2F.asm
M	text/RedsHouse1F.asm
A	text/RocketWarehouse.asm
M	text/Route22.asm
M	text/SSAnne2F.asm
M	text/SaffronGym.asm
A	text/SevaultCanyon.asm
A	text/SevenIsland.asm
A	text/SeviiMart.asm
A	text/SeviiPokecenter.asm
M	text/SilphCo6F.asm
M	text/SilphCo7F.asm
A	text/SixIsland.asm
M	text/SummerBeachHouse.asm
A	text/TanobyRuins.asm
A	text/ThreeIsland.asm
A	text/TwoIsland.asm
A	text/TwoIslandHouse.asm
M	text/VermilionCity.asm
M	text/VermilionGym.asm
M	text/ViridianPokecenter.asm
A	text/WaterPath.asm
```

## 3. vs. pret/pokered Changed Files

```text
M	.gitattributes
M	.github/ISSUE_TEMPLATE/blank_issue.md
M	.github/ISSUE_TEMPLATE/config.yml
M	.github/checkdiff.sh
M	.gitignore
A	CREDITS.md
M	INSTALL.md
M	Makefile
A	NOTICE
M	README.md
A	__pycache__/_fr.cpython-314.pyc
A	__pycache__/_npc.cpython-314.pyc
A	_fr.py
M	audio.asm
M	audio/alternate_tempo.asm
M	audio/engine_1.asm
M	audio/engine_2.asm
M	audio/engine_3.asm
A	audio/engine_4.asm
M	audio/headers/musicheaders3.asm
A	audio/headers/musicheaders4.asm
A	audio/headers/sfxheaders4.asm
M	audio/music/dungeon1.asm
A	audio/music/meetjessiejames.asm
A	audio/music/printer.asm
A	audio/music/surfingpikachu.asm
M	audio/music/unusedsong.asm
A	audio/music/yellowintro.asm
A	audio/music/yellowunusedsong.asm
A	audio/pikachu_cries.asm
A	audio/pikachu_cries/pikachu_cry_1.pcm
A	audio/pikachu_cries/pikachu_cry_1.wav
A	audio/pikachu_cries/pikachu_cry_10.pcm
A	audio/pikachu_cries/pikachu_cry_10.wav
A	audio/pikachu_cries/pikachu_cry_11.pcm
A	audio/pikachu_cries/pikachu_cry_11.wav
A	audio/pikachu_cries/pikachu_cry_12.pcm
A	audio/pikachu_cries/pikachu_cry_12.wav
A	audio/pikachu_cries/pikachu_cry_13.pcm
A	audio/pikachu_cries/pikachu_cry_13.wav
A	audio/pikachu_cries/pikachu_cry_14.pcm
A	audio/pikachu_cries/pikachu_cry_14.wav
A	audio/pikachu_cries/pikachu_cry_15.pcm
A	audio/pikachu_cries/pikachu_cry_15.wav
A	audio/pikachu_cries/pikachu_cry_16.pcm
A	audio/pikachu_cries/pikachu_cry_16.wav
A	audio/pikachu_cries/pikachu_cry_17.pcm
A	audio/pikachu_cries/pikachu_cry_17.wav
A	audio/pikachu_cries/pikachu_cry_18.pcm
A	audio/pikachu_cries/pikachu_cry_18.wav
A	audio/pikachu_cries/pikachu_cry_19.pcm
A	audio/pikachu_cries/pikachu_cry_19.wav
A	audio/pikachu_cries/pikachu_cry_2.pcm
A	audio/pikachu_cries/pikachu_cry_2.wav
A	audio/pikachu_cries/pikachu_cry_20.pcm
A	audio/pikachu_cries/pikachu_cry_20.wav
A	audio/pikachu_cries/pikachu_cry_21.pcm
A	audio/pikachu_cries/pikachu_cry_21.wav
A	audio/pikachu_cries/pikachu_cry_22.pcm
A	audio/pikachu_cries/pikachu_cry_22.wav
A	audio/pikachu_cries/pikachu_cry_23.pcm
A	audio/pikachu_cries/pikachu_cry_23.wav
A	audio/pikachu_cries/pikachu_cry_24.pcm
A	audio/pikachu_cries/pikachu_cry_24.wav
A	audio/pikachu_cries/pikachu_cry_25.pcm
A	audio/pikachu_cries/pikachu_cry_25.wav
A	audio/pikachu_cries/pikachu_cry_26.pcm
A	audio/pikachu_cries/pikachu_cry_26.wav
A	audio/pikachu_cries/pikachu_cry_27.pcm
A	audio/pikachu_cries/pikachu_cry_27.wav
A	audio/pikachu_cries/pikachu_cry_28.pcm
A	audio/pikachu_cries/pikachu_cry_28.wav
A	audio/pikachu_cries/pikachu_cry_29.pcm
A	audio/pikachu_cries/pikachu_cry_29.wav
A	audio/pikachu_cries/pikachu_cry_3.pcm
A	audio/pikachu_cries/pikachu_cry_3.wav
A	audio/pikachu_cries/pikachu_cry_30.pcm
A	audio/pikachu_cries/pikachu_cry_30.wav
A	audio/pikachu_cries/pikachu_cry_31.pcm
A	audio/pikachu_cries/pikachu_cry_31.wav
A	audio/pikachu_cries/pikachu_cry_32.pcm
A	audio/pikachu_cries/pikachu_cry_32.wav
A	audio/pikachu_cries/pikachu_cry_33.pcm
A	audio/pikachu_cries/pikachu_cry_33.wav
A	audio/pikachu_cries/pikachu_cry_34.pcm
A	audio/pikachu_cries/pikachu_cry_34.wav
A	audio/pikachu_cries/pikachu_cry_35.pcm
A	audio/pikachu_cries/pikachu_cry_35.wav
A	audio/pikachu_cries/pikachu_cry_36.pcm
A	audio/pikachu_cries/pikachu_cry_36.wav
A	audio/pikachu_cries/pikachu_cry_37.pcm
A	audio/pikachu_cries/pikachu_cry_37.wav
A	audio/pikachu_cries/pikachu_cry_38.pcm
A	audio/pikachu_cries/pikachu_cry_38.wav
A	audio/pikachu_cries/pikachu_cry_39.pcm
A	audio/pikachu_cries/pikachu_cry_39.wav
A	audio/pikachu_cries/pikachu_cry_4.pcm
A	audio/pikachu_cries/pikachu_cry_4.wav
A	audio/pikachu_cries/pikachu_cry_40.pcm
A	audio/pikachu_cries/pikachu_cry_40.wav
A	audio/pikachu_cries/pikachu_cry_41.pcm
A	audio/pikachu_cries/pikachu_cry_41.wav
A	audio/pikachu_cries/pikachu_cry_42.pcm
A	audio/pikachu_cries/pikachu_cry_42.wav
A	audio/pikachu_cries/pikachu_cry_5.pcm
A	audio/pikachu_cries/pikachu_cry_5.wav
A	audio/pikachu_cries/pikachu_cry_6.pcm
A	audio/pikachu_cries/pikachu_cry_6.wav
A	audio/pikachu_cries/pikachu_cry_7.pcm
A	audio/pikachu_cries/pikachu_cry_7.wav
A	audio/pikachu_cries/pikachu_cry_8.pcm
A	audio/pikachu_cries/pikachu_cry_8.wav
A	audio/pikachu_cries/pikachu_cry_9.pcm
A	audio/pikachu_cries/pikachu_cry_9.wav
A	audio/pikachu_cries_pointers.asm
A	audio/pikachu_pcm.asm
M	audio/play_battle_music.asm
M	audio/pokedex_rating_sfx.asm
A	audio/sfx/cry00_4.asm
A	audio/sfx/cry01_4.asm
A	audio/sfx/cry02_4.asm
A	audio/sfx/cry03_4.asm
A	audio/sfx/cry04_4.asm
A	audio/sfx/cry05_4.asm
A	audio/sfx/cry06_4.asm
A	audio/sfx/cry07_4.asm
A	audio/sfx/cry08_4.asm
A	audio/sfx/cry09_4.asm
A	audio/sfx/cry0a_4.asm
A	audio/sfx/cry0b_4.asm
A	audio/sfx/cry0c_4.asm
A	audio/sfx/cry0d_4.asm
A	audio/sfx/cry0e_4.asm
A	audio/sfx/cry0f_4.asm
A	audio/sfx/cry10_4.asm
A	audio/sfx/cry11_4.asm
A	audio/sfx/cry12_4.asm
A	audio/sfx/cry13_4.asm
A	audio/sfx/cry14_4.asm
A	audio/sfx/cry15_4.asm
A	audio/sfx/cry16_4.asm
A	audio/sfx/cry17_4.asm
A	audio/sfx/cry18_4.asm
A	audio/sfx/cry19_4.asm
A	audio/sfx/cry1a_4.asm
A	audio/sfx/cry1b_4.asm
A	audio/sfx/cry1c_4.asm
A	audio/sfx/cry1d_4.asm
A	audio/sfx/cry1e_4.asm
A	audio/sfx/cry1f_4.asm
A	audio/sfx/cry20_4.asm
A	audio/sfx/cry21_4.asm
A	audio/sfx/cry22_4.asm
A	audio/sfx/cry23_4.asm
A	audio/sfx/cry24_4.asm
A	audio/sfx/cry25_4.asm
A	audio/sfx/get_item1_4.asm
A	audio/sfx/get_item1_4_2.asm
A	audio/sfx/get_item2_4.asm
A	audio/sfx/get_item2_4_2.asm
A	audio/sfx/heal_ailment_4.asm
A	audio/sfx/heal_hp_4.asm
A	audio/sfx/noise_instrument01_4.asm
A	audio/sfx/noise_instrument02_4.asm
A	audio/sfx/noise_instrument03_4.asm
A	audio/sfx/noise_instrument04_4.asm
A	audio/sfx/noise_instrument05_4.asm
A	audio/sfx/noise_instrument06_4.asm
A	audio/sfx/noise_instrument07_4.asm
A	audio/sfx/noise_instrument08_4.asm
A	audio/sfx/noise_instrument09_4.asm
A	audio/sfx/noise_instrument10_4.asm
A	audio/sfx/noise_instrument11_4.asm
A	audio/sfx/noise_instrument12_4.asm
A	audio/sfx/noise_instrument13_4.asm
A	audio/sfx/noise_instrument14_4.asm
A	audio/sfx/noise_instrument15_4.asm
A	audio/sfx/noise_instrument16_4.asm
A	audio/sfx/noise_instrument17_4.asm
A	audio/sfx/noise_instrument18_4.asm
A	audio/sfx/noise_instrument19_4.asm
A	audio/sfx/press_ab_4.asm
M	audio/sfx/save_3.asm
M	audio/sfx/shooting_star.asm
A	audio/sfx/start_menu_4.asm
A	audio/sfx/surfing_crash.asm
A	audio/sfx/surfing_flip.asm
A	audio/sfx/surfing_jump.asm
A	audio/sfx/surfing_land.asm
A	audio/sfx/surfing_unused.asm
A	audio/sfx/swap_2.asm
A	audio/sfx/tink_4.asm
A	audio/sfx/unused_cry_4.asm
M	audio/wave_samples.asm
M	constants/audio_constants.asm
M	constants/battle_constants.asm
M	constants/charmap.asm
M	constants/credits_constants.asm
M	constants/event_constants.asm
M	constants/gfx_constants.asm
M	constants/icon_constants.asm
M	constants/item_constants.asm
M	constants/map_constants.asm
M	constants/map_object_constants.asm
M	constants/menu_constants.asm
M	constants/move_constants.asm
M	constants/move_effect_constants.asm
M	constants/music_constants.asm
M	constants/oam_constants.asm
M	constants/palette_constants.asm
A	constants/pikachu_emotion_constants.asm
M	constants/player_constants.asm
M	constants/pokedex_constants.asm
M	constants/pokemon_constants.asm
M	constants/pokemon_data_constants.asm
M	constants/ram_constants.asm
M	constants/script_constants.asm
A	constants/sprite_anim_constants.asm
M	constants/sprite_constants.asm
M	constants/sprite_data_constants.asm
M	constants/text_constants.asm
M	constants/tileset_constants.asm
M	constants/toggle_constants.asm
M	constants/trainer_constants.asm
M	constants/type_constants.asm
M	data/battle_anims/special_effects.asm
A	data/cgb/bg_map_attributes.asm
M	data/credits/credits_mons.asm
M	data/credits/credits_order.asm
M	data/credits/credits_text.asm
M	data/events/bench_guys.asm
M	data/events/hidden_events.asm
M	data/events/hidden_item_coords.asm
M	data/events/prize_mon_levels.asm
M	data/events/prizes.asm
M	data/events/trades.asm
M	data/icon_pointers.asm
M	data/items/key_items.asm
M	data/items/marts.asm
M	data/items/names.asm
M	data/items/prices.asm
M	data/items/tm_prices.asm
M	data/items/use_party.asm
A	data/maps/.sprite_sets.asm.kate-swp
M	data/maps/badge_maps.asm
A	data/maps/bit_5_maps.asm
A	data/maps/headers/BondBridge.asm
A	data/maps/headers/CapeBrink.asm
M	data/maps/headers/CeladonPokecenter.asm
A	data/maps/headers/CeruleanMelaniesHouse.asm
M	data/maps/headers/CeruleanPokecenter.asm
D	data/maps/headers/CeruleanTradeHouse.asm
M	data/maps/headers/CinnabarPokecenter.asm
A	data/maps/headers/DottedHole.asm
A	data/maps/headers/FarawayIslandExterior.asm
A	data/maps/headers/FarawayIslandInterior.asm
A	data/maps/headers/FiveIsland.asm
A	data/maps/headers/FiveIsleMeadow.asm
A	data/maps/headers/FourIsland.asm
A	data/maps/headers/FourIslandHouse.asm
M	data/maps/headers/FuchsiaPokecenter.asm
A	data/maps/headers/IcefallCave.asm
A	data/maps/headers/KindleRoad.asm
M	data/maps/headers/LavenderPokecenter.asm
D	data/maps/headers/LoreleisRoom.asm
A	data/maps/headers/LostCave.asm
A	data/maps/headers/MistysRoom.asm
A	data/maps/headers/MtEmberExterior.asm
A	data/maps/headers/MtEmberInterior.asm
M	data/maps/headers/MtMoonPokecenter.asm
A	data/maps/headers/OneIsland.asm
A	data/maps/headers/OneIslandPC.asm
M	data/maps/headers/PewterPokecenter.asm
M	data/maps/headers/RockTunnelPokecenter.asm
A	data/maps/headers/RocketWarehouse.asm
M	data/maps/headers/SaffronPokecenter.asm
A	data/maps/headers/SevaultCanyon.asm
A	data/maps/headers/SevenIsland.asm
A	data/maps/headers/SeviiMart.asm
A	data/maps/headers/SeviiPokecenter.asm
A	data/maps/headers/SixIsland.asm
A	data/maps/headers/SummerBeachHouse.asm
A	data/maps/headers/TanobyRuins.asm
A	data/maps/headers/ThreeIsland.asm
A	data/maps/headers/TwoIsland.asm
A	data/maps/headers/TwoIslandHouse.asm
M	data/maps/headers/VermilionPokecenter.asm
M	data/maps/headers/ViridianPokecenter.asm
A	data/maps/headers/WaterPath.asm
M	data/maps/map_header_banks.asm
M	data/maps/map_header_pointers.asm
A	data/maps/objects/.BluesHouse.asm.kate-swp
A	data/maps/objects/.CeruleanCity.asm.kate-swp
A	data/maps/objects/.ChampionsRoom.asm.kate-swp
A	data/maps/objects/.OaksLab.asm.kate-swp
A	data/maps/objects/.PokemonTower2F.asm.kate-swp
A	data/maps/objects/.Route22.asm.kate-swp
A	data/maps/objects/.SSAnne2F.asm.kate-swp
A	data/maps/objects/.SilphCo7F.asm.kate-swp
M	data/maps/objects/BluesHouse.asm
A	data/maps/objects/BondBridge.asm
M	data/maps/objects/BrunosRoom.asm
A	data/maps/objects/CapeBrink.asm
M	data/maps/objects/CeladonPokecenter.asm
M	data/maps/objects/CeruleanCave1F.asm
M	data/maps/objects/CeruleanCave2F.asm
M	data/maps/objects/CeruleanCaveB1F.asm
M	data/maps/objects/CeruleanCity.asm
M	data/maps/objects/CeruleanGym.asm
A	data/maps/objects/CeruleanMelaniesHouse.asm
M	data/maps/objects/CeruleanPokecenter.asm
D	data/maps/objects/CeruleanTradeHouse.asm
M	data/maps/objects/CinnabarGym.asm
M	data/maps/objects/CinnabarPokecenter.asm
M	data/maps/objects/Colosseum.asm
M	data/maps/objects/CopycatsHouse1F.asm
A	data/maps/objects/DottedHole.asm
A	data/maps/objects/FarawayIslandExterior.asm
A	data/maps/objects/FarawayIslandInterior.asm
A	data/maps/objects/FiveIsland.asm
A	data/maps/objects/FiveIsleMeadow.asm
A	data/maps/objects/FourIsland.asm
A	data/maps/objects/FourIslandHouse.asm
M	data/maps/objects/FuchsiaCity.asm
M	data/maps/objects/FuchsiaGym.asm
M	data/maps/objects/FuchsiaPokecenter.asm
M	data/maps/objects/GameCorner.asm
A	data/maps/objects/IcefallCave.asm
M	data/maps/objects/IndigoPlateauLobby.asm
A	data/maps/objects/KindleRoad.asm
M	data/maps/objects/LavenderPokecenter.asm
A	data/maps/objects/LostCave.asm
R059	data/maps/objects/LoreleisRoom.asm	data/maps/objects/MistysRoom.asm
A	data/maps/objects/MtEmberExterior.asm
A	data/maps/objects/MtEmberInterior.asm
M	data/maps/objects/MtMoonB2F.asm
M	data/maps/objects/MtMoonPokecenter.asm
M	data/maps/objects/OaksLab.asm
A	data/maps/objects/OneIsland.asm
A	data/maps/objects/OneIslandPC.asm
M	data/maps/objects/PalletTown.asm
M	data/maps/objects/PewterPokecenter.asm
M	data/maps/objects/PokemonFanClub.asm
M	data/maps/objects/PokemonTower7F.asm
M	data/maps/objects/PowerPlant.asm
M	data/maps/objects/RedsHouse2F.asm
M	data/maps/objects/RockTunnelPokecenter.asm
M	data/maps/objects/RocketHideoutB4F.asm
A	data/maps/objects/RocketWarehouse.asm
M	data/maps/objects/Route11.asm
M	data/maps/objects/Route12.asm
M	data/maps/objects/Route15.asm
M	data/maps/objects/Route16.asm
M	data/maps/objects/Route18.asm
M	data/maps/objects/Route18Gate2F.asm
M	data/maps/objects/Route19.asm
M	data/maps/objects/Route2.asm
M	data/maps/objects/Route22Gate.asm
M	data/maps/objects/Route24.asm
M	data/maps/objects/Route5.asm
M	data/maps/objects/Route5Gate.asm
M	data/maps/objects/Route6.asm
M	data/maps/objects/Route7.asm
M	data/maps/objects/Route7Gate.asm
M	data/maps/objects/Route8.asm
M	data/maps/objects/Route8Gate.asm
M	data/maps/objects/Route9.asm
M	data/maps/objects/SSAnne1FRooms.asm
M	data/maps/objects/SaffronCity.asm
M	data/maps/objects/SaffronGym.asm
M	data/maps/objects/SaffronPokecenter.asm
M	data/maps/objects/SeafoamIslands1F.asm
A	data/maps/objects/SevaultCanyon.asm
A	data/maps/objects/SevenIsland.asm
A	data/maps/objects/SeviiMart.asm
A	data/maps/objects/SeviiPokecenter.asm
M	data/maps/objects/SilphCo11F.asm
M	data/maps/objects/SilphCoElevator.asm
A	data/maps/objects/SixIsland.asm
A	data/maps/objects/SummerBeachHouse.asm
A	data/maps/objects/TanobyRuins.asm
A	data/maps/objects/ThreeIsland.asm
M	data/maps/objects/TradeCenter.asm
A	data/maps/objects/TwoIsland.asm
A	data/maps/objects/TwoIslandHouse.asm
M	data/maps/objects/VermilionCity.asm
M	data/maps/objects/VermilionGym.asm
M	data/maps/objects/VermilionPokecenter.asm
M	data/maps/objects/VermilionTradeHouse.asm
M	data/maps/objects/ViridianCity.asm
M	data/maps/objects/ViridianForest.asm
M	data/maps/objects/ViridianForestSouthGate.asm
M	data/maps/objects/ViridianPokecenter.asm
M	data/maps/objects/ViridianSchoolHouse.asm
A	data/maps/objects/WaterPath.asm
M	data/maps/songs.asm
M	data/maps/sprite_sets.asm
M	data/maps/toggleable_objects.asm
M	data/maps/town_map_entries.asm
M	data/moves/animations.asm
M	data/moves/effects_pointers.asm
D	data/moves/grammar.asm
M	data/moves/moves.asm
M	data/moves/names.asm
M	data/moves/sfx.asm
M	data/moves/tmhm_moves.asm
A	data/pikachu/pikachu_emotions.asm
A	data/pikachu/pikachu_pic_animation.asm
A	data/pikachu/pikachu_pic_objects.asm
A	data/pikachu/pikachu_pic_tilemaps.asm
M	data/player/names.asm
M	data/player/names_list.asm
M	data/pokemon/base_stats.asm
M	data/pokemon/base_stats/aerodactyl.asm
M	data/pokemon/base_stats/alakazam.asm
A	data/pokemon/base_stats/animon.asm
A	data/pokemon/base_stats/aqua.asm
A	data/pokemon/base_stats/aquaria.asm
M	data/pokemon/base_stats/arbok.asm
M	data/pokemon/base_stats/arcanine.asm
M	data/pokemon/base_stats/articuno.asm
M	data/pokemon/base_stats/beedrill.asm
M	data/pokemon/base_stats/blastoise.asm
A	data/pokemon/base_stats/bombseeker.asm
M	data/pokemon/base_stats/bulbasaur.asm
M	data/pokemon/base_stats/butterfree.asm
A	data/pokemon/base_stats/champeon.asm
M	data/pokemon/base_stats/chansey.asm
M	data/pokemon/base_stats/charizard.asm
M	data/pokemon/base_stats/clefable.asm
M	data/pokemon/base_stats/clefairy.asm
M	data/pokemon/base_stats/cloyster.asm
A	data/pokemon/base_stats/cruise.asm
M	data/pokemon/base_stats/cubone.asm
M	data/pokemon/base_stats/dewgong.asm
M	data/pokemon/base_stats/diglett.asm
M	data/pokemon/base_stats/dodrio.asm
M	data/pokemon/base_stats/doduo.asm
M	data/pokemon/base_stats/dragonair.asm
M	data/pokemon/base_stats/dragonite.asm
M	data/pokemon/base_stats/drowzee.asm
M	data/pokemon/base_stats/dugtrio.asm
A	data/pokemon/base_stats/dynabear.asm
M	data/pokemon/base_stats/eevee.asm
M	data/pokemon/base_stats/ekans.asm
M	data/pokemon/base_stats/electabuzz.asm
M	data/pokemon/base_stats/electrode.asm
M	data/pokemon/base_stats/farfetchd.asm
M	data/pokemon/base_stats/fearow.asm
M	data/pokemon/base_stats/flareon.asm
M	data/pokemon/base_stats/gastly.asm
M	data/pokemon/base_stats/gengar.asm
M	data/pokemon/base_stats/geodude.asm
M	data/pokemon/base_stats/gloom.asm
M	data/pokemon/base_stats/golduck.asm
M	data/pokemon/base_stats/golem.asm
M	data/pokemon/base_stats/graveler.asm
M	data/pokemon/base_stats/grimer.asm
A	data/pokemon/base_stats/grotesque.asm
M	data/pokemon/base_stats/gyarados.asm
M	data/pokemon/base_stats/haunter.asm
A	data/pokemon/base_stats/honoguma.asm
M	data/pokemon/base_stats/horsea.asm
M	data/pokemon/base_stats/hypno.asm
A	data/pokemon/base_stats/ikari.asm
M	data/pokemon/base_stats/ivysaur.asm
M	data/pokemon/base_stats/jolteon.asm
M	data/pokemon/base_stats/jynx.asm
M	data/pokemon/base_stats/kabuto.asm
M	data/pokemon/base_stats/kabutops.asm
M	data/pokemon/base_stats/kadabra.asm
M	data/pokemon/base_stats/kakuna.asm
M	data/pokemon/base_stats/kangaskhan.asm
M	data/pokemon/base_stats/kingler.asm
M	data/pokemon/base_stats/koffing.asm
A	data/pokemon/base_stats/kotora.asm
M	data/pokemon/base_stats/krabby.asm
A	data/pokemon/base_stats/kyonpan.asm
M	data/pokemon/base_stats/lapras.asm
M	data/pokemon/base_stats/lickitung.asm
A	data/pokemon/base_stats/madame.asm
M	data/pokemon/base_stats/magikarp.asm
M	data/pokemon/base_stats/magmar.asm
M	data/pokemon/base_stats/magnemite.asm
M	data/pokemon/base_stats/magneton.asm
M	data/pokemon/base_stats/marowak.asm
M	data/pokemon/base_stats/meowth.asm
M	data/pokemon/base_stats/mew.asm
M	data/pokemon/base_stats/mewtwo.asm
M	data/pokemon/base_stats/mrmime.asm
M	data/pokemon/base_stats/muk.asm
M	data/pokemon/base_stats/nidoranf.asm
M	data/pokemon/base_stats/nidoranm.asm
M	data/pokemon/base_stats/nidorina.asm
M	data/pokemon/base_stats/nidorino.asm
M	data/pokemon/base_stats/ninetales.asm
A	data/pokemon/base_stats/norowara.asm
M	data/pokemon/base_stats/oddish.asm
M	data/pokemon/base_stats/omanyte.asm
M	data/pokemon/base_stats/omastar.asm
M	data/pokemon/base_stats/onix.asm
M	data/pokemon/base_stats/parasect.asm
M	data/pokemon/base_stats/persian.asm
M	data/pokemon/base_stats/pikachu.asm
M	data/pokemon/base_stats/pinsir.asm
A	data/pokemon/base_stats/plucks.asm
M	data/pokemon/base_stats/porygon.asm
M	data/pokemon/base_stats/primeape.asm
M	data/pokemon/base_stats/psyduck.asm
A	data/pokemon/base_stats/raitora.asm
M	data/pokemon/base_stats/rhydon.asm
M	data/pokemon/base_stats/rhyhorn.asm
M	data/pokemon/base_stats/sandshrew.asm
M	data/pokemon/base_stats/sandslash.asm
M	data/pokemon/base_stats/seadra.asm
M	data/pokemon/base_stats/seaking.asm
M	data/pokemon/base_stats/seel.asm
M	data/pokemon/base_stats/shellder.asm
M	data/pokemon/base_stats/slowbro.asm
M	data/pokemon/base_stats/slowpoke.asm
M	data/pokemon/base_stats/spearow.asm
M	data/pokemon/base_stats/starmie.asm
M	data/pokemon/base_stats/staryu.asm
M	data/pokemon/base_stats/tangela.asm
M	data/pokemon/base_stats/tauros.asm
A	data/pokemon/base_stats/tsubomitto.asm
A	data/pokemon/base_stats/turban.asm
A	data/pokemon/base_stats/twinz.asm
M	data/pokemon/base_stats/vaporeon.asm
M	data/pokemon/base_stats/venomoth.asm
M	data/pokemon/base_stats/venonat.asm
M	data/pokemon/base_stats/venusaur.asm
M	data/pokemon/base_stats/vileplume.asm
A	data/pokemon/base_stats/volbear.asm
M	data/pokemon/base_stats/voltorb.asm
M	data/pokemon/base_stats/vulpix.asm
M	data/pokemon/base_stats/wartortle.asm
A	data/pokemon/base_stats/warwolf.asm
M	data/pokemon/base_stats/weedle.asm
M	data/pokemon/base_stats/weezing.asm
A	data/pokemon/base_stats/wolfman.asm
M	data/pokemon/cries.asm
A	data/pokemon/debug_ignore_lv1.asm
M	data/pokemon/dex_entries.asm
M	data/pokemon/dex_order.asm
M	data/pokemon/dex_text.asm
M	data/pokemon/evos_moves.asm
M	data/pokemon/menu_icons.asm
D	data/pokemon/mew.asm
M	data/pokemon/names.asm
M	data/pokemon/palettes.asm
M	data/pokemon/title_mons.asm
M	data/sgb/sgb_border.asm
M	data/sgb/sgb_packets.asm
M	data/sgb/sgb_palettes.asm
A	data/sprite_anims/intro_frames.asm
A	data/sprite_anims/intro_oam.asm
A	data/sprite_anims/surfing_pikachu_frames.asm
A	data/sprite_anims/surfing_pikachu_oam.asm
M	data/sprites/facings.asm
M	data/sprites/sprites.asm
D	data/text/dakutens.asm
M	data/text/text_1.asm
M	data/text/text_2.asm
M	data/text/text_3.asm
M	data/text/text_4.asm
M	data/text/text_5.asm
M	data/text/text_6.asm
M	data/text/text_7.asm
A	data/text/text_8.asm
A	data/text/text_9.asm
M	data/text_predef_pointers.asm
M	data/tilesets/bookshelf_tile_ids.asm
M	data/tilesets/collision_tile_ids.asm
M	data/tilesets/door_tile_ids.asm
M	data/tilesets/tileset_headers.asm
M	data/tilesets/warp_tile_ids.asm
M	data/tilesets/water_tilesets.asm
M	data/trainers/ai_pointers.asm
M	data/trainers/encounter_types.asm
M	data/trainers/move_choices.asm
M	data/trainers/name_pointers.asm
M	data/trainers/names.asm
M	data/trainers/parties.asm
M	data/trainers/pic_pointers_money.asm
M	data/trainers/special_moves.asm
M	data/types/type_matchups.asm
M	data/wild/grass_water.asm
M	data/wild/maps/CeruleanCave1F.asm
M	data/wild/maps/CeruleanCave2F.asm
M	data/wild/maps/CeruleanCaveB1F.asm
A	data/wild/maps/DottedHole.asm
A	data/wild/maps/FiveIsland.asm
A	data/wild/maps/FiveIsleMeadow.asm
A	data/wild/maps/FourIsland.asm
A	data/wild/maps/IcefallCave.asm
A	data/wild/maps/LostCave.asm
M	data/wild/maps/MtMoon1F.asm
M	data/wild/maps/MtMoonB1F.asm
M	data/wild/maps/MtMoonB2F.asm
A	data/wild/maps/OneIsland.asm
M	data/wild/maps/PokemonMansion1F.asm
M	data/wild/maps/PokemonMansion2F.asm
M	data/wild/maps/PokemonMansion3F.asm
M	data/wild/maps/PokemonMansionB1F.asm
M	data/wild/maps/PokemonTower3F.asm
M	data/wild/maps/PokemonTower4F.asm
M	data/wild/maps/PokemonTower5F.asm
M	data/wild/maps/PokemonTower6F.asm
M	data/wild/maps/PokemonTower7F.asm
M	data/wild/maps/PowerPlant.asm
M	data/wild/maps/RockTunnel1F.asm
M	data/wild/maps/RockTunnelB1F.asm
M	data/wild/maps/Route1.asm
M	data/wild/maps/Route10.asm
M	data/wild/maps/Route11.asm
M	data/wild/maps/Route12.asm
M	data/wild/maps/Route13.asm
M	data/wild/maps/Route14.asm
M	data/wild/maps/Route15.asm
M	data/wild/maps/Route16.asm
M	data/wild/maps/Route17.asm
M	data/wild/maps/Route18.asm
R094	data/wild/maps/SeaRoutes.asm	data/wild/maps/Route19.asm
M	data/wild/maps/Route2.asm
A	data/wild/maps/Route20.asm
M	data/wild/maps/Route21.asm
M	data/wild/maps/Route22.asm
M	data/wild/maps/Route23.asm
M	data/wild/maps/Route24.asm
M	data/wild/maps/Route25.asm
M	data/wild/maps/Route3.asm
M	data/wild/maps/Route4.asm
M	data/wild/maps/Route5.asm
M	data/wild/maps/Route6.asm
M	data/wild/maps/Route7.asm
M	data/wild/maps/Route8.asm
M	data/wild/maps/Route9.asm
M	data/wild/maps/SafariZoneCenter.asm
M	data/wild/maps/SafariZoneEast.asm
M	data/wild/maps/SafariZoneNorth.asm
M	data/wild/maps/SafariZoneWest.asm
M	data/wild/maps/SeafoamIslands1F.asm
M	data/wild/maps/SeafoamIslandsB1F.asm
M	data/wild/maps/SeafoamIslandsB2F.asm
M	data/wild/maps/SeafoamIslandsB3F.asm
M	data/wild/maps/SeafoamIslandsB4F.asm
A	data/wild/maps/SevaultCanyon.asm
A	data/wild/maps/SevenIsland.asm
A	data/wild/maps/SixIsland.asm
A	data/wild/maps/TanobyRuins.asm
M	data/wild/maps/VictoryRoad1F.asm
M	data/wild/maps/VictoryRoad2F.asm
M	data/wild/maps/VictoryRoad3F.asm
M	data/wild/maps/ViridianForest.asm
A	data/wild/maps/WaterPath.asm
M	data/wild/super_rod.asm
M	data/yes_no_menu_strings.asm
A	docs/bugs_and_glitches.md
A	engine/battle/.experience.asm.kate-swp
A	engine/battle/.init_battle.asm.kate-swp
M	engine/battle/animations.asm
M	engine/battle/battle_transitions.asm
M	engine/battle/common_text.asm
M	engine/battle/core.asm
M	engine/battle/draw_hud_pokeball_gfx.asm
M	engine/battle/effects.asm
M	engine/battle/end_of_battle.asm
M	engine/battle/experience.asm
M	engine/battle/ghost_marowak_anim.asm
A	engine/battle/init_battle.asm
A	engine/battle/just_slot_machine_stuff.asm
M	engine/battle/link_battle_versus_text.asm
M	engine/battle/misc.asm
M	engine/battle/move_effects/heal.asm
M	engine/battle/move_effects/substitute.asm
M	engine/battle/move_effects/transform.asm
A	engine/battle/pikachu_entrance_anim.asm
M	engine/battle/read_trainer_party.asm
M	engine/battle/scale_sprites.asm
M	engine/battle/trainer_ai.asm
M	engine/battle/used_move_text.asm
M	engine/battle/wild_encounters.asm
M	engine/debug/debug_menu.asm
M	engine/debug/debug_party.asm
A	engine/debug/fight_debug_menu.asm
A	engine/debug/set_box_debug_menu.asm
M	engine/events/black_out.asm
M	engine/events/card_key.asm
M	engine/events/diploma.asm
A	engine/events/diploma2.asm
M	engine/events/elevator.asm
D	engine/events/evolve_trade.asm
M	engine/events/give_pokemon.asm
M	engine/events/hidden_events/bench_guys.asm
M	engine/events/hidden_events/bills_house_pc.asm
M	engine/events/hidden_events/bookshelves.asm
M	engine/events/hidden_events/cinnabar_gym_quiz.asm
A	engine/events/hidden_events/fanclub_pictures.asm
M	engine/events/hidden_events/museum_fossils.asm
A	engine/events/hidden_events/museum_fossils2.asm
M	engine/events/hidden_events/oaks_lab_email.asm
M	engine/events/hidden_events/pokecenter_pc.asm
M	engine/events/hidden_events/route_15_binoculars.asm
M	engine/events/hidden_events/safari_game.asm
M	engine/events/hidden_events/school_blackboard.asm
M	engine/events/hidden_events/vermilion_gym_trash.asm
A	engine/events/hidden_events/vermilion_gym_trash2.asm
M	engine/events/hidden_items.asm
M	engine/events/in_game_trades.asm
A	engine/events/pikachu_happiness.asm
M	engine/events/poison.asm
M	engine/events/pokecenter.asm
A	engine/events/pokecenter_chansey.asm
M	engine/events/prize_menu.asm
M	engine/events/starter_dex.asm
A	engine/events/try_pikachu_movement.asm
M	engine/events/vending_machine.asm
A	engine/gfx/animated_objects.asm
A	engine/gfx/bg_map_attributes.asm
A	engine/gfx/exp_bar.asm
M	engine/gfx/hp_bar.asm
M	engine/gfx/mon_icons.asm
M	engine/gfx/palettes.asm
M	engine/gfx/screen_effects.asm
M	engine/gfx/sprite_oam.asm
M	engine/items/inventory.asm
M	engine/items/item_effects.asm
A	engine/items/super_rod.asm
M	engine/items/tms.asm
M	engine/items/town_map.asm
M	engine/joypad.asm
M	engine/link/cable_club.asm
M	engine/link/cable_club_npc.asm
M	engine/link/print_waiting_text.asm
A	engine/link/stadium_tower.asm
A	engine/menus/.save.asm.kate-swp
M	engine/menus/display_text_id_init.asm
M	engine/menus/draw_badges.asm
M	engine/menus/draw_start_menu.asm
M	engine/menus/league_pc.asm
A	engine/menus/link_menu.asm
M	engine/menus/main_menu.asm
M	engine/menus/naming_screen.asm
A	engine/menus/options.asm
M	engine/menus/party_menu.asm
M	engine/menus/pc.asm
M	engine/menus/players_pc.asm
M	engine/menus/pokedex.asm
M	engine/menus/save.asm
M	engine/menus/start_sub_menus.asm
M	engine/menus/text_box.asm
A	engine/menus/unused_input.asm
A	engine/minigame/surfing_pikachu.asm
A	engine/movie/.title_yellow.asm.kate-swp
M	engine/movie/credits.asm
M	engine/movie/evolution.asm
M	engine/movie/hall_of_fame.asm
M	engine/movie/intro.asm
A	engine/movie/intro_yellow.asm
A	engine/movie/oak_speech/.init_player_data.asm.kate-swp
M	engine/movie/oak_speech/clear_save.asm
M	engine/movie/oak_speech/init_player_data.asm
M	engine/movie/oak_speech/oak_speech.asm
M	engine/movie/oak_speech/oak_speech2.asm
A	engine/movie/oak_speech/player_gender.asm
M	engine/movie/splash.asm
M	engine/movie/title.asm
R088	engine/movie/title2.asm	engine/movie/title_rb.asm
A	engine/movie/title_rb_full.asm
A	engine/movie/title_yellow.asm
M	engine/movie/trade.asm
A	engine/overworld/.advance_player_sprite.asm.kate-swp
A	engine/overworld/.map_sprites.asm.kate-swp
A	engine/overworld/advance_player_sprite.asm
M	engine/overworld/auto_movement.asm
M	engine/overworld/cut.asm
M	engine/overworld/cut2.asm
A	engine/overworld/dungeon_warps.asm
M	engine/overworld/dust_smoke.asm
M	engine/overworld/elevator.asm
M	engine/overworld/emotion_bubbles.asm
M	engine/overworld/field_move_messages.asm
M	engine/overworld/healing_machine.asm
M	engine/overworld/hidden_events.asm
M	engine/overworld/ledges.asm
M	engine/overworld/map_sprites.asm
M	engine/overworld/movement.asm
A	engine/overworld/npc_movement_2.asm
M	engine/overworld/player_animations.asm
M	engine/overworld/player_state.asm
A	engine/overworld/specific_script_flags.asm
M	engine/overworld/sprite_collisions.asm
M	engine/overworld/tilesets.asm
M	engine/overworld/toggleable_objects.asm
M	engine/overworld/trainer_sight.asm
D	engine/overworld/turn_sprite.asm
A	engine/overworld/unused_load_toggleable_object_data.asm
A	engine/pikachu/.respawn_overworld_pikachu.asm.kate-swp
A	engine/pikachu/pikachu_emotions.asm
A	engine/pikachu/pikachu_follow.asm
A	engine/pikachu/pikachu_movement.asm
A	engine/pikachu/pikachu_pic_animation.asm
A	engine/pikachu/pikachu_status.asm
A	engine/pikachu/respawn_overworld_pikachu.asm
A	engine/pokemon/.bills_pc.asm.kate-swp
A	engine/pokemon/.status_screen.asm.kate-swp
M	engine/pokemon/add_mon.asm
M	engine/pokemon/bills_pc.asm
M	engine/pokemon/evos_moves.asm
M	engine/pokemon/learn_move.asm
M	engine/pokemon/load_mon_data.asm
M	engine/pokemon/status_screen.asm
A	engine/printer/printer.asm
A	engine/printer/printer2.asm
A	engine/printer/serial.asm
M	engine/slots/slot_machine.asm
A	garbage/bank20.2bpp
A	garbage/bank20.png
A	garbage/bank30.2bpp
A	garbage/bank30.png
A	gfx/battle/balls.2bpp
A	gfx/battle/battle_hud_1.1bpp
A	gfx/battle/battle_hud_2.1bpp
A	gfx/battle/battle_hud_3.1bpp
A	gfx/battle/exp_bar.2bpp
A	gfx/battle/exp_bar.png
A	gfx/battle/ghost.2bpp
A	gfx/battle/ghost.pic
A	gfx/battle/move_anim_0.2bpp
A	gfx/battle/move_anim_1.2bpp
A	gfx/battle/oldmanb.2bpp
A	gfx/battle/oldmanb.pic
A	gfx/battle/prof.oakb.2bpp
A	gfx/battle/prof.oakb.pic
A	gfx/battle/prof.oakb.png
A	gfx/blocksets/beach_house.bst
M	gfx/blocksets/gym.bst
M	gfx/blocksets/pokecenter.bst
A	gfx/blocksets/pokecenter_netcafe.bst
A	gfx/clefairy.asm
A	gfx/clefairy/clefairy_2_hearts_1.2bpp
A	gfx/clefairy/clefairy_2_hearts_1.pic
A	gfx/clefairy/clefairy_2_hearts_1.png
A	gfx/clefairy/clefairy_2_hearts_2.2bpp
A	gfx/clefairy/clefairy_2_hearts_2.png
A	gfx/clefairy/clefairy_angry_bolt_1.2bpp
A	gfx/clefairy/clefairy_angry_bolt_1.pic
A	gfx/clefairy/clefairy_angry_bolt_1.png
A	gfx/clefairy/clefairy_angry_bolt_2.2bpp
A	gfx/clefairy/clefairy_angry_bolt_2.png
A	gfx/clefairy/clefairy_back_turn_1.2bpp
A	gfx/clefairy/clefairy_back_turn_1.pic
A	gfx/clefairy/clefairy_back_turn_1.png
A	gfx/clefairy/clefairy_back_turn_2.2bpp
A	gfx/clefairy/clefairy_back_turn_2.png
A	gfx/clefairy/clefairy_blink_1.2bpp
A	gfx/clefairy/clefairy_blink_1.pic
A	gfx/clefairy/clefairy_blink_1.png
A	gfx/clefairy/clefairy_blink_2.2bpp
A	gfx/clefairy/clefairy_blink_2.png
A	gfx/clefairy/clefairy_bored_1.2bpp
A	gfx/clefairy/clefairy_bored_1.pic
A	gfx/clefairy/clefairy_bored_1.png
A	gfx/clefairy/clefairy_bored_2.2bpp
A	gfx/clefairy/clefairy_bored_2.png
A	gfx/clefairy/clefairy_bucket_1.2bpp
A	gfx/clefairy/clefairy_bucket_1.pic
A	gfx/clefairy/clefairy_bucket_1.png
A	gfx/clefairy/clefairy_bucket_2.2bpp
A	gfx/clefairy/clefairy_bucket_2.png
A	gfx/clefairy/clefairy_bucket_3.2bpp
A	gfx/clefairy/clefairy_bucket_3.png
A	gfx/clefairy/clefairy_bucket_4.2bpp
A	gfx/clefairy/clefairy_bucket_4.png
A	gfx/clefairy/clefairy_bucket_5.2bpp
A	gfx/clefairy/clefairy_bucket_5.png
A	gfx/clefairy/clefairy_confused_1.2bpp
A	gfx/clefairy/clefairy_confused_1.png
A	gfx/clefairy/clefairy_confused_2.2bpp
A	gfx/clefairy/clefairy_confused_2.png
A	gfx/clefairy/clefairy_cry_1.2bpp
A	gfx/clefairy/clefairy_cry_1.pic
A	gfx/clefairy/clefairy_cry_1.png
A	gfx/clefairy/clefairy_cry_2.2bpp
A	gfx/clefairy/clefairy_cry_2.png
A	gfx/clefairy/clefairy_ear_twitch_1.2bpp
A	gfx/clefairy/clefairy_ear_twitch_1.pic
A	gfx/clefairy/clefairy_ear_twitch_1.png
A	gfx/clefairy/clefairy_ear_twitch_2.2bpp
A	gfx/clefairy/clefairy_ear_twitch_2.png
A	gfx/clefairy/clefairy_excited_1.2bpp
A	gfx/clefairy/clefairy_excited_1.pic
A	gfx/clefairy/clefairy_excited_1.png
A	gfx/clefairy/clefairy_excited_2.2bpp
A	gfx/clefairy/clefairy_excited_2.png
A	gfx/clefairy/clefairy_fist_pump_1.2bpp
A	gfx/clefairy/clefairy_fist_pump_1.pic
A	gfx/clefairy/clefairy_fist_pump_1.png
A	gfx/clefairy/clefairy_fist_pump_2.2bpp
A	gfx/clefairy/clefairy_fist_pump_2.png
A	gfx/clefairy/clefairy_happy_1.2bpp
A	gfx/clefairy/clefairy_happy_1.pic
A	gfx/clefairy/clefairy_happy_1.png
A	gfx/clefairy/clefairy_happy_2.2bpp
A	gfx/clefairy/clefairy_happy_2.png
A	gfx/clefairy/clefairy_head_shake_1.2bpp
A	gfx/clefairy/clefairy_head_shake_1.png
A	gfx/clefairy/clefairy_head_shake_2.2bpp
A	gfx/clefairy/clefairy_head_shake_2.png
A	gfx/clefairy/clefairy_heart_1.2bpp
A	gfx/clefairy/clefairy_heart_1.pic
A	gfx/clefairy/clefairy_heart_1.png
A	gfx/clefairy/clefairy_heart_2.2bpp
A	gfx/clefairy/clefairy_heart_2.png
A	gfx/clefairy/clefairy_joy_1.2bpp
A	gfx/clefairy/clefairy_joy_1.pic
A	gfx/clefairy/clefairy_joy_1.png
A	gfx/clefairy/clefairy_joy_2.2bpp
A	gfx/clefairy/clefairy_joy_2.png
A	gfx/clefairy/clefairy_joy_3.2bpp
A	gfx/clefairy/clefairy_joy_3.png
A	gfx/clefairy/clefairy_jump_1.2bpp
A	gfx/clefairy/clefairy_jump_1.pic
A	gfx/clefairy/clefairy_jump_1.png
A	gfx/clefairy/clefairy_jump_2.2bpp
A	gfx/clefairy/clefairy_jump_2.png
A	gfx/clefairy/clefairy_lightning_1.2bpp
A	gfx/clefairy/clefairy_lightning_1.pic
A	gfx/clefairy/clefairy_lightning_1.png
A	gfx/clefairy/clefairy_lightning_2.2bpp
A	gfx/clefairy/clefairy_lightning_2.png
A	gfx/clefairy/clefairy_lightning_3.2bpp
A	gfx/clefairy/clefairy_lightning_3.png
A	gfx/clefairy/clefairy_love_1.2bpp
A	gfx/clefairy/clefairy_love_1.pic
A	gfx/clefairy/clefairy_love_1.png
A	gfx/clefairy/clefairy_love_2.2bpp
A	gfx/clefairy/clefairy_love_2.png
A	gfx/clefairy/clefairy_mad_1.2bpp
A	gfx/clefairy/clefairy_mad_1.pic
A	gfx/clefairy/clefairy_mad_1.png
A	gfx/clefairy/clefairy_mad_2.2bpp
A	gfx/clefairy/clefairy_mad_2.png
A	gfx/clefairy/clefairy_sad_1.2bpp
A	gfx/clefairy/clefairy_sad_1.pic
A	gfx/clefairy/clefairy_sad_1.png
A	gfx/clefairy/clefairy_sad_2.2bpp
A	gfx/clefairy/clefairy_sad_2.png
A	gfx/clefairy/clefairy_scared_1.2bpp
A	gfx/clefairy/clefairy_scared_1.png
A	gfx/clefairy/clefairy_scared_2.2bpp
A	gfx/clefairy/clefairy_scared_2.png
A	gfx/clefairy/clefairy_side_1.2bpp
A	gfx/clefairy/clefairy_side_1.pic
A	gfx/clefairy/clefairy_side_1.png
A	gfx/clefairy/clefairy_side_2.2bpp
A	gfx/clefairy/clefairy_side_2.png
A	gfx/clefairy/clefairy_side_blink_1.2bpp
A	gfx/clefairy/clefairy_side_blink_1.pic
A	gfx/clefairy/clefairy_side_blink_1.png
A	gfx/clefairy/clefairy_side_blink_2.2bpp
A	gfx/clefairy/clefairy_side_blink_2.png
A	gfx/clefairy/clefairy_sleep_1.2bpp
A	gfx/clefairy/clefairy_sleep_1.pic
A	gfx/clefairy/clefairy_sleep_1.png
A	gfx/clefairy/clefairy_sleep_2.2bpp
A	gfx/clefairy/clefairy_sleep_2.png
A	gfx/clefairy/clefairy_smile_1.2bpp
A	gfx/clefairy/clefairy_smile_1.pic
A	gfx/clefairy/clefairy_smile_1.png
A	gfx/clefairy/clefairy_smile_2.2bpp
A	gfx/clefairy/clefairy_smile_2.png
A	gfx/clefairy/clefairy_surprised_1.2bpp
A	gfx/clefairy/clefairy_surprised_1.pic
A	gfx/clefairy/clefairy_surprised_1.png
A	gfx/clefairy/clefairy_surprised_2.2bpp
A	gfx/clefairy/clefairy_surprised_2.png
A	gfx/clefairy/clefairy_wake_up_1.2bpp
A	gfx/clefairy/clefairy_wake_up_1.png
A	gfx/clefairy/clefairy_wake_up_2.2bpp
A	gfx/clefairy/clefairy_wake_up_2.png
A	gfx/clefairy/clefairy_wink_1.2bpp
A	gfx/clefairy/clefairy_wink_1.png
A	gfx/clefairy/clefairy_wink_2.2bpp
A	gfx/clefairy/clefairy_wink_2.png
A	gfx/credits/the_end.2bpp
A	gfx/diploma/diploma.2bpp
A	gfx/diploma/diploma.png
A	gfx/diploma/diploma_mew.tilemap
A	gfx/diploma/diploma_pikachu.tilemap
A	gfx/emotes/bolt.2bpp
A	gfx/emotes/bolt.png
A	gfx/emotes/fish.2bpp
A	gfx/emotes/fish.png
A	gfx/emotes/happy.2bpp
A	gfx/emotes/heart.2bpp
A	gfx/emotes/heart.png
A	gfx/emotes/question.2bpp
M	gfx/emotes/question.png
A	gfx/emotes/shock.2bpp
A	gfx/emotes/skull.2bpp
A	gfx/emotes/skull.png
A	gfx/emotes/zzz.2bpp
A	gfx/emotes/zzz.png
M	gfx/fishing.asm
M	gfx/font.asm
A	gfx/font/AB.2bpp
A	gfx/font/ED.1bpp
D	gfx/font/P.png
A	gfx/font/font.1bpp
A	gfx/font/font_battle_extra.2bpp
M	gfx/font/font_battle_extra.png
A	gfx/font/font_extra.2bpp
A	gfx/icons/bug.2bpp
A	gfx/icons/plant.2bpp
A	gfx/icons/quadruped.2bpp
A	gfx/icons/snake.2bpp
A	gfx/intro/cloud_pair.tilemap
A	gfx/intro/clouds.2bpp
A	gfx/intro/clouds.png
A	gfx/intro/clouds.tilemap
A	gfx/intro/gengar.2bpp
A	gfx/intro/red_nidorino_1.2bpp
A	gfx/intro/red_nidorino_2.2bpp
A	gfx/intro/red_nidorino_3.2bpp
A	gfx/intro/small_cloud.tilemap
A	gfx/intro/yellow_intro_1.2bpp
A	gfx/intro/yellow_intro_1.png
A	gfx/intro/yellow_intro_2.2bpp
A	gfx/intro/yellow_intro_2.png
A	gfx/overworld/battle_transition.2bpp
A	gfx/overworld/fishing_rod.2bpp
M	gfx/overworld/fishing_rod.png
A	gfx/overworld/heal_machine.2bpp
A	gfx/overworld/magenta_fish_back.2bpp
A	gfx/overworld/magenta_fish_back.png
A	gfx/overworld/magenta_fish_front.2bpp
A	gfx/overworld/magenta_fish_front.png
A	gfx/overworld/magenta_fish_side.2bpp
A	gfx/overworld/magenta_fish_side.png
A	gfx/overworld/pikachu_ball.2bpp
A	gfx/overworld/pikachu_ball.png
A	gfx/overworld/red_fish_back.2bpp
A	gfx/overworld/red_fish_front.2bpp
A	gfx/overworld/red_fish_side.2bpp
A	gfx/overworld/shadow.1bpp
M	gfx/overworld/shadow.png
A	gfx/overworld/smoke.2bpp
A	gfx/overworld/spinners.2bpp
M	gfx/pics.asm
M	gfx/player.asm
A	gfx/player/magenta.2bpp
A	gfx/player/magenta.pic
A	gfx/player/magenta.png
A	gfx/player/magentab.2bpp
A	gfx/player/magentab.pic
A	gfx/player/magentab.png
A	gfx/player/red.2bpp
A	gfx/player/red.pic
M	gfx/player/red.png
A	gfx/player/redb.2bpp
A	gfx/player/redb.pic
A	gfx/player/shrink1.2bpp
A	gfx/player/shrink1.pic
A	gfx/player/shrink2.2bpp
A	gfx/player/shrink2.pic
A	gfx/pokedex/pokedex.2bpp
A	gfx/pokemon/back/abrab.2bpp
A	gfx/pokemon/back/abrab.pic
A	gfx/pokemon/back/aerodactylb.2bpp
A	gfx/pokemon/back/aerodactylb.pic
A	gfx/pokemon/back/alakazamb.2bpp
A	gfx/pokemon/back/alakazamb.pic
A	gfx/pokemon/back/animonb.2bpp
A	gfx/pokemon/back/animonb.pic
A	gfx/pokemon/back/animonb.png
A	gfx/pokemon/back/aquab.2bpp
A	gfx/pokemon/back/aquab.pic
A	gfx/pokemon/back/aquab.png
A	gfx/pokemon/back/aquariab.2bpp
A	gfx/pokemon/back/aquariab.pic
A	gfx/pokemon/back/aquariab.png
A	gfx/pokemon/back/arbokb.2bpp
A	gfx/pokemon/back/arbokb.pic
A	gfx/pokemon/back/arcanineb.2bpp
A	gfx/pokemon/back/arcanineb.pic
A	gfx/pokemon/back/articunob.2bpp
A	gfx/pokemon/back/articunob.pic
A	gfx/pokemon/back/beedrillb.2bpp
A	gfx/pokemon/back/beedrillb.pic
A	gfx/pokemon/back/bellsproutb.2bpp
A	gfx/pokemon/back/bellsproutb.pic
A	gfx/pokemon/back/blastoiseb.2bpp
A	gfx/pokemon/back/blastoiseb.pic
A	gfx/pokemon/back/bombseekerb.2bpp
A	gfx/pokemon/back/bombseekerb.pic
A	gfx/pokemon/back/bombseekerb.png
A	gfx/pokemon/back/bulbasaurb.2bpp
A	gfx/pokemon/back/bulbasaurb.pic
A	gfx/pokemon/back/butterfreeb.2bpp
A	gfx/pokemon/back/butterfreeb.pic
A	gfx/pokemon/back/caterpieb.2bpp
A	gfx/pokemon/back/caterpieb.pic
A	gfx/pokemon/back/champeonb.2bpp
A	gfx/pokemon/back/champeonb.pic
A	gfx/pokemon/back/champeonb.png
A	gfx/pokemon/back/chanseyb.2bpp
A	gfx/pokemon/back/chanseyb.pic
A	gfx/pokemon/back/charizardb.2bpp
A	gfx/pokemon/back/charizardb.pic
A	gfx/pokemon/back/charmanderb.2bpp
A	gfx/pokemon/back/charmanderb.pic
A	gfx/pokemon/back/charmeleonb.2bpp
A	gfx/pokemon/back/charmeleonb.pic
A	gfx/pokemon/back/clefableb.2bpp
A	gfx/pokemon/back/clefableb.pic
A	gfx/pokemon/back/clefairyb.2bpp
A	gfx/pokemon/back/clefairyb.pic
A	gfx/pokemon/back/cloysterb.2bpp
A	gfx/pokemon/back/cloysterb.pic
A	gfx/pokemon/back/cruiseb.2bpp
A	gfx/pokemon/back/cruiseb.pic
A	gfx/pokemon/back/cruiseb.png
A	gfx/pokemon/back/cuboneb.2bpp
A	gfx/pokemon/back/cuboneb.pic
A	gfx/pokemon/back/dewgongb.2bpp
A	gfx/pokemon/back/dewgongb.pic
A	gfx/pokemon/back/diglettb.2bpp
A	gfx/pokemon/back/diglettb.pic
A	gfx/pokemon/back/dittob.2bpp
A	gfx/pokemon/back/dittob.pic
A	gfx/pokemon/back/dodriob.2bpp
A	gfx/pokemon/back/dodriob.pic
A	gfx/pokemon/back/doduob.2bpp
A	gfx/pokemon/back/doduob.pic
A	gfx/pokemon/back/dragonairb.2bpp
A	gfx/pokemon/back/dragonairb.pic
A	gfx/pokemon/back/dragoniteb.2bpp
A	gfx/pokemon/back/dragoniteb.pic
A	gfx/pokemon/back/dratinib.2bpp
A	gfx/pokemon/back/dratinib.pic
A	gfx/pokemon/back/drowzeeb.2bpp
A	gfx/pokemon/back/drowzeeb.pic
A	gfx/pokemon/back/dugtriob.2bpp
A	gfx/pokemon/back/dugtriob.pic
A	gfx/pokemon/back/dynabearb.2bpp
A	gfx/pokemon/back/dynabearb.pic
A	gfx/pokemon/back/dynabearb.png
A	gfx/pokemon/back/eeveeb.2bpp
A	gfx/pokemon/back/eeveeb.pic
A	gfx/pokemon/back/ekansb.2bpp
A	gfx/pokemon/back/ekansb.pic
A	gfx/pokemon/back/electabuzzb.2bpp
A	gfx/pokemon/back/electabuzzb.pic
A	gfx/pokemon/back/electrodeb.2bpp
A	gfx/pokemon/back/electrodeb.pic
A	gfx/pokemon/back/exeggcuteb.2bpp
A	gfx/pokemon/back/exeggcuteb.pic
A	gfx/pokemon/back/exeggutorb.2bpp
A	gfx/pokemon/back/exeggutorb.pic
A	gfx/pokemon/back/farfetchdb.2bpp
A	gfx/pokemon/back/farfetchdb.pic
A	gfx/pokemon/back/fearowb.2bpp
A	gfx/pokemon/back/fearowb.pic
A	gfx/pokemon/back/flareonb.2bpp
A	gfx/pokemon/back/flareonb.pic
A	gfx/pokemon/back/gastlyb.2bpp
A	gfx/pokemon/back/gastlyb.pic
A	gfx/pokemon/back/gengarb.2bpp
A	gfx/pokemon/back/gengarb.pic
A	gfx/pokemon/back/geodudeb.2bpp
A	gfx/pokemon/back/geodudeb.pic
A	gfx/pokemon/back/gloomb.2bpp
A	gfx/pokemon/back/gloomb.pic
A	gfx/pokemon/back/golbatb.2bpp
A	gfx/pokemon/back/golbatb.pic
A	gfx/pokemon/back/goldeenb.2bpp
A	gfx/pokemon/back/goldeenb.pic
A	gfx/pokemon/back/golduckb.2bpp
A	gfx/pokemon/back/golduckb.pic
A	gfx/pokemon/back/golemb.2bpp
A	gfx/pokemon/back/golemb.pic
A	gfx/pokemon/back/gravelerb.2bpp
A	gfx/pokemon/back/gravelerb.pic
A	gfx/pokemon/back/grimerb.2bpp
A	gfx/pokemon/back/grimerb.pic
A	gfx/pokemon/back/grotesqueb.2bpp
A	gfx/pokemon/back/grotesqueb.pic
A	gfx/pokemon/back/grotesqueb.png
A	gfx/pokemon/back/growlitheb.2bpp
A	gfx/pokemon/back/growlitheb.pic
A	gfx/pokemon/back/gyaradosb.2bpp
A	gfx/pokemon/back/gyaradosb.pic
A	gfx/pokemon/back/haunterb.2bpp
A	gfx/pokemon/back/haunterb.pic
A	gfx/pokemon/back/hitmonchanb.2bpp
A	gfx/pokemon/back/hitmonchanb.pic
A	gfx/pokemon/back/hitmonleeb.2bpp
A	gfx/pokemon/back/hitmonleeb.pic
A	gfx/pokemon/back/honogumab.2bpp
A	gfx/pokemon/back/honogumab.pic
A	gfx/pokemon/back/honogumab.png
A	gfx/pokemon/back/horseab.2bpp
A	gfx/pokemon/back/horseab.pic
A	gfx/pokemon/back/hypnob.2bpp
A	gfx/pokemon/back/hypnob.pic
A	gfx/pokemon/back/ikarib.2bpp
A	gfx/pokemon/back/ikarib.pic
A	gfx/pokemon/back/ikarib.png
A	gfx/pokemon/back/ivysaurb.2bpp
A	gfx/pokemon/back/ivysaurb.pic
A	gfx/pokemon/back/jigglypuffb.2bpp
A	gfx/pokemon/back/jigglypuffb.pic
A	gfx/pokemon/back/jolteonb.2bpp
A	gfx/pokemon/back/jolteonb.pic
A	gfx/pokemon/back/jynxb.2bpp
A	gfx/pokemon/back/jynxb.pic
A	gfx/pokemon/back/kabutob.2bpp
A	gfx/pokemon/back/kabutob.pic
A	gfx/pokemon/back/kabutopsb.2bpp
A	gfx/pokemon/back/kabutopsb.pic
A	gfx/pokemon/back/kadabrab.2bpp
A	gfx/pokemon/back/kadabrab.pic
A	gfx/pokemon/back/kakunab.2bpp
A	gfx/pokemon/back/kakunab.pic
A	gfx/pokemon/back/kangaskhanb.2bpp
A	gfx/pokemon/back/kangaskhanb.pic
A	gfx/pokemon/back/kinglerb.2bpp
A	gfx/pokemon/back/kinglerb.pic
A	gfx/pokemon/back/koffingb.2bpp
A	gfx/pokemon/back/koffingb.pic
A	gfx/pokemon/back/kotorab.2bpp
A	gfx/pokemon/back/kotorab.pic
A	gfx/pokemon/back/kotorab.png
A	gfx/pokemon/back/krabbyb.2bpp
A	gfx/pokemon/back/krabbyb.pic
A	gfx/pokemon/back/kyonpanb.2bpp
A	gfx/pokemon/back/kyonpanb.pic
A	gfx/pokemon/back/kyonpanb.png
A	gfx/pokemon/back/laprasb.2bpp
A	gfx/pokemon/back/laprasb.pic
A	gfx/pokemon/back/lickitungb.2bpp
A	gfx/pokemon/back/lickitungb.pic
A	gfx/pokemon/back/machampb.2bpp
A	gfx/pokemon/back/machampb.pic
A	gfx/pokemon/back/machokeb.2bpp
A	gfx/pokemon/back/machokeb.pic
A	gfx/pokemon/back/machopb.2bpp
A	gfx/pokemon/back/machopb.pic
A	gfx/pokemon/back/madameb.2bpp
A	gfx/pokemon/back/madameb.pic
A	gfx/pokemon/back/madameb.png
A	gfx/pokemon/back/magikarpb.2bpp
A	gfx/pokemon/back/magikarpb.pic
A	gfx/pokemon/back/magmarb.2bpp
A	gfx/pokemon/back/magmarb.pic
A	gfx/pokemon/back/magnemiteb.2bpp
A	gfx/pokemon/back/magnemiteb.pic
A	gfx/pokemon/back/magnetonb.2bpp
A	gfx/pokemon/back/magnetonb.pic
A	gfx/pokemon/back/mankeyb.2bpp
A	gfx/pokemon/back/mankeyb.pic
A	gfx/pokemon/back/marowakb.2bpp
A	gfx/pokemon/back/marowakb.pic
A	gfx/pokemon/back/meowthb.2bpp
A	gfx/pokemon/back/meowthb.pic
A	gfx/pokemon/back/metapodb.2bpp
A	gfx/pokemon/back/metapodb.pic
A	gfx/pokemon/back/mewb.2bpp
A	gfx/pokemon/back/mewb.pic
A	gfx/pokemon/back/mewtwob.2bpp
A	gfx/pokemon/back/mewtwob.pic
A	gfx/pokemon/back/moltresb.2bpp
A	gfx/pokemon/back/moltresb.pic
A	gfx/pokemon/back/mr.mimeb.2bpp
A	gfx/pokemon/back/mr.mimeb.pic
A	gfx/pokemon/back/mukb.2bpp
A	gfx/pokemon/back/mukb.pic
A	gfx/pokemon/back/nidokingb.2bpp
A	gfx/pokemon/back/nidokingb.pic
A	gfx/pokemon/back/nidoqueenb.2bpp
A	gfx/pokemon/back/nidoqueenb.pic
A	gfx/pokemon/back/nidoranfb.2bpp
A	gfx/pokemon/back/nidoranfb.pic
A	gfx/pokemon/back/nidoranmb.2bpp
A	gfx/pokemon/back/nidoranmb.pic
A	gfx/pokemon/back/nidorinab.2bpp
A	gfx/pokemon/back/nidorinab.pic
A	gfx/pokemon/back/nidorinob.2bpp
A	gfx/pokemon/back/nidorinob.pic
A	gfx/pokemon/back/ninetalesb.2bpp
A	gfx/pokemon/back/ninetalesb.pic
A	gfx/pokemon/back/norowarab.2bpp
A	gfx/pokemon/back/norowarab.pic
A	gfx/pokemon/back/norowarab.png
A	gfx/pokemon/back/oddishb.2bpp
A	gfx/pokemon/back/oddishb.pic
A	gfx/pokemon/back/omanyteb.2bpp
A	gfx/pokemon/back/omanyteb.pic
A	gfx/pokemon/back/omastarb.2bpp
A	gfx/pokemon/back/omastarb.pic
A	gfx/pokemon/back/onixb.2bpp
A	gfx/pokemon/back/onixb.pic
A	gfx/pokemon/back/parasb.2bpp
A	gfx/pokemon/back/parasb.pic
A	gfx/pokemon/back/parasectb.2bpp
A	gfx/pokemon/back/parasectb.pic
A	gfx/pokemon/back/persianb.2bpp
A	gfx/pokemon/back/persianb.pic
A	gfx/pokemon/back/pidgeotb.2bpp
A	gfx/pokemon/back/pidgeotb.pic
A	gfx/pokemon/back/pidgeottob.2bpp
A	gfx/pokemon/back/pidgeottob.pic
A	gfx/pokemon/back/pidgeyb.2bpp
A	gfx/pokemon/back/pidgeyb.pic
A	gfx/pokemon/back/pikachub.2bpp
A	gfx/pokemon/back/pikachub.pic
A	gfx/pokemon/back/pinsirb.2bpp
A	gfx/pokemon/back/pinsirb.pic
A	gfx/pokemon/back/plucksb.2bpp
A	gfx/pokemon/back/plucksb.pic
A	gfx/pokemon/back/plucksb.png
A	gfx/pokemon/back/poliwagb.2bpp
A	gfx/pokemon/back/poliwagb.pic
A	gfx/pokemon/back/poliwhirlb.2bpp
A	gfx/pokemon/back/poliwhirlb.pic
A	gfx/pokemon/back/poliwrathb.2bpp
A	gfx/pokemon/back/poliwrathb.pic
A	gfx/pokemon/back/ponytab.2bpp
A	gfx/pokemon/back/ponytab.pic
A	gfx/pokemon/back/porygonb.2bpp
A	gfx/pokemon/back/porygonb.pic
A	gfx/pokemon/back/primeapeb.2bpp
A	gfx/pokemon/back/primeapeb.pic
A	gfx/pokemon/back/psyduckb.2bpp
A	gfx/pokemon/back/psyduckb.pic
A	gfx/pokemon/back/raichub.2bpp
A	gfx/pokemon/back/raichub.pic
A	gfx/pokemon/back/raitorab.2bpp
A	gfx/pokemon/back/raitorab.pic
A	gfx/pokemon/back/raitorab.png
A	gfx/pokemon/back/rapidashb.2bpp
A	gfx/pokemon/back/rapidashb.pic
A	gfx/pokemon/back/raticateb.2bpp
A	gfx/pokemon/back/raticateb.pic
A	gfx/pokemon/back/rattatab.2bpp
A	gfx/pokemon/back/rattatab.pic
A	gfx/pokemon/back/rhydonb.2bpp
A	gfx/pokemon/back/rhydonb.pic
A	gfx/pokemon/back/rhyhornb.2bpp
A	gfx/pokemon/back/rhyhornb.pic
A	gfx/pokemon/back/sandshrewb.2bpp
A	gfx/pokemon/back/sandshrewb.pic
A	gfx/pokemon/back/sandslashb.2bpp
A	gfx/pokemon/back/sandslashb.pic
A	gfx/pokemon/back/scytherb.2bpp
A	gfx/pokemon/back/scytherb.pic
A	gfx/pokemon/back/seadrab.2bpp
A	gfx/pokemon/back/seadrab.pic
A	gfx/pokemon/back/seakingb.2bpp
A	gfx/pokemon/back/seakingb.pic
A	gfx/pokemon/back/seelb.2bpp
A	gfx/pokemon/back/seelb.pic
A	gfx/pokemon/back/shellderb.2bpp
A	gfx/pokemon/back/shellderb.pic
A	gfx/pokemon/back/slowbrob.2bpp
A	gfx/pokemon/back/slowbrob.pic
A	gfx/pokemon/back/slowpokeb.2bpp
A	gfx/pokemon/back/slowpokeb.pic
A	gfx/pokemon/back/snorlaxb.2bpp
A	gfx/pokemon/back/snorlaxb.pic
A	gfx/pokemon/back/spearowb.2bpp
A	gfx/pokemon/back/spearowb.pic
A	gfx/pokemon/back/squirtleb.2bpp
A	gfx/pokemon/back/squirtleb.pic
A	gfx/pokemon/back/starmieb.2bpp
A	gfx/pokemon/back/starmieb.pic
A	gfx/pokemon/back/staryub.2bpp
A	gfx/pokemon/back/staryub.pic
A	gfx/pokemon/back/tangelab.2bpp
A	gfx/pokemon/back/tangelab.pic
A	gfx/pokemon/back/taurosb.2bpp
A	gfx/pokemon/back/taurosb.pic
A	gfx/pokemon/back/tentacoolb.2bpp
A	gfx/pokemon/back/tentacoolb.pic
A	gfx/pokemon/back/tentacruelb.2bpp
A	gfx/pokemon/back/tentacruelb.pic
A	gfx/pokemon/back/tsubomittob.2bpp
A	gfx/pokemon/back/tsubomittob.pic
A	gfx/pokemon/back/tsubomittob.png
A	gfx/pokemon/back/turbanb.2bpp
A	gfx/pokemon/back/turbanb.pic
A	gfx/pokemon/back/turbanb.png
A	gfx/pokemon/back/twinzb.2bpp
A	gfx/pokemon/back/twinzb.pic
A	gfx/pokemon/back/twinzb.png
A	gfx/pokemon/back/vaporeonb.2bpp
A	gfx/pokemon/back/vaporeonb.pic
A	gfx/pokemon/back/venomothb.2bpp
A	gfx/pokemon/back/venomothb.pic
A	gfx/pokemon/back/venonatb.2bpp
A	gfx/pokemon/back/venonatb.pic
A	gfx/pokemon/back/venusaurb.2bpp
A	gfx/pokemon/back/venusaurb.pic
A	gfx/pokemon/back/victreebelb.2bpp
A	gfx/pokemon/back/victreebelb.pic
A	gfx/pokemon/back/vileplumeb.2bpp
A	gfx/pokemon/back/vileplumeb.pic
A	gfx/pokemon/back/volbearb.2bpp
A	gfx/pokemon/back/volbearb.pic
A	gfx/pokemon/back/volbearb.png
A	gfx/pokemon/back/voltorbb.2bpp
A	gfx/pokemon/back/voltorbb.pic
A	gfx/pokemon/back/vulpixb.2bpp
A	gfx/pokemon/back/vulpixb.pic
A	gfx/pokemon/back/wartortleb.2bpp
A	gfx/pokemon/back/wartortleb.pic
A	gfx/pokemon/back/warwolfb.2bpp
A	gfx/pokemon/back/warwolfb.pic
A	gfx/pokemon/back/warwolfb.png
A	gfx/pokemon/back/weedleb.2bpp
A	gfx/pokemon/back/weedleb.pic
A	gfx/pokemon/back/weepinbellb.2bpp
A	gfx/pokemon/back/weepinbellb.pic
A	gfx/pokemon/back/weezingb.2bpp
A	gfx/pokemon/back/weezingb.pic
A	gfx/pokemon/back/wigglytuffb.2bpp
A	gfx/pokemon/back/wigglytuffb.pic
A	gfx/pokemon/back/wolfmanb.2bpp
A	gfx/pokemon/back/wolfmanb.pic
A	gfx/pokemon/back/wolfmanb.png
A	gfx/pokemon/back/zapdosb.2bpp
A	gfx/pokemon/back/zapdosb.pic
A	gfx/pokemon/back/zubatb.2bpp
A	gfx/pokemon/back/zubatb.pic
A	gfx/pokemon/front/Champeon.png
A	gfx/pokemon/front/abra.2bpp
A	gfx/pokemon/front/abra.pic
M	gfx/pokemon/front/abra.png
A	gfx/pokemon/front/aerodactyl.2bpp
A	gfx/pokemon/front/aerodactyl.pic
M	gfx/pokemon/front/aerodactyl.png
A	gfx/pokemon/front/alakazam.2bpp
A	gfx/pokemon/front/alakazam.pic
M	gfx/pokemon/front/alakazam.png
A	gfx/pokemon/front/animon.2bpp
A	gfx/pokemon/front/animon.pic
A	gfx/pokemon/front/animon.png
A	gfx/pokemon/front/aqua.2bpp
A	gfx/pokemon/front/aqua.pic
A	gfx/pokemon/front/aqua.png
A	gfx/pokemon/front/aquaria.2bpp
A	gfx/pokemon/front/aquaria.pic
A	gfx/pokemon/front/aquaria.png
A	gfx/pokemon/front/arbok.2bpp
A	gfx/pokemon/front/arbok.pic
M	gfx/pokemon/front/arbok.png
A	gfx/pokemon/front/arcanine.2bpp
A	gfx/pokemon/front/arcanine.pic
M	gfx/pokemon/front/arcanine.png
A	gfx/pokemon/front/articuno.2bpp
A	gfx/pokemon/front/articuno.pic
M	gfx/pokemon/front/articuno.png
A	gfx/pokemon/front/beedrill.2bpp
A	gfx/pokemon/front/beedrill.pic
M	gfx/pokemon/front/beedrill.png
A	gfx/pokemon/front/bellsprout.2bpp
A	gfx/pokemon/front/bellsprout.pic
M	gfx/pokemon/front/bellsprout.png
A	gfx/pokemon/front/blastoise.2bpp
A	gfx/pokemon/front/blastoise.pic
M	gfx/pokemon/front/blastoise.png
A	gfx/pokemon/front/bombseeker.2bpp
A	gfx/pokemon/front/bombseeker.pic
A	gfx/pokemon/front/bombseeker.png
A	gfx/pokemon/front/bulbasaur.2bpp
A	gfx/pokemon/front/bulbasaur.pic
M	gfx/pokemon/front/bulbasaur.png
A	gfx/pokemon/front/butterfree.2bpp
A	gfx/pokemon/front/butterfree.pic
M	gfx/pokemon/front/butterfree.png
A	gfx/pokemon/front/caterpie.2bpp
A	gfx/pokemon/front/caterpie.pic
M	gfx/pokemon/front/caterpie.png
A	gfx/pokemon/front/champeon.2bpp
A	gfx/pokemon/front/champeon.pic
A	gfx/pokemon/front/champeon.png
A	gfx/pokemon/front/chansey.2bpp
A	gfx/pokemon/front/chansey.pic
M	gfx/pokemon/front/chansey.png
A	gfx/pokemon/front/charizard.2bpp
A	gfx/pokemon/front/charizard.pic
M	gfx/pokemon/front/charizard.png
A	gfx/pokemon/front/charmander.2bpp
A	gfx/pokemon/front/charmander.pic
M	gfx/pokemon/front/charmander.png
A	gfx/pokemon/front/charmeleon.2bpp
A	gfx/pokemon/front/charmeleon.pic
M	gfx/pokemon/front/charmeleon.png
A	gfx/pokemon/front/clefable.2bpp
A	gfx/pokemon/front/clefable.pic
M	gfx/pokemon/front/clefable.png
A	gfx/pokemon/front/clefairy.2bpp
A	gfx/pokemon/front/clefairy.pic
M	gfx/pokemon/front/clefairy.png
A	gfx/pokemon/front/cloyster.2bpp
A	gfx/pokemon/front/cloyster.pic
M	gfx/pokemon/front/cloyster.png
A	gfx/pokemon/front/cruise.2bpp
A	gfx/pokemon/front/cruise.pic
A	gfx/pokemon/front/cruise.png
A	gfx/pokemon/front/cubone.2bpp
A	gfx/pokemon/front/cubone.pic
M	gfx/pokemon/front/cubone.png
A	gfx/pokemon/front/dewgong.2bpp
A	gfx/pokemon/front/dewgong.pic
M	gfx/pokemon/front/dewgong.png
A	gfx/pokemon/front/diglett.2bpp
A	gfx/pokemon/front/diglett.pic
M	gfx/pokemon/front/diglett.png
A	gfx/pokemon/front/ditto.2bpp
A	gfx/pokemon/front/ditto.pic
M	gfx/pokemon/front/ditto.png
A	gfx/pokemon/front/dodrio.2bpp
A	gfx/pokemon/front/dodrio.pic
M	gfx/pokemon/front/dodrio.png
A	gfx/pokemon/front/doduo.2bpp
A	gfx/pokemon/front/doduo.pic
M	gfx/pokemon/front/doduo.png
A	gfx/pokemon/front/dragonair.2bpp
A	gfx/pokemon/front/dragonair.pic
M	gfx/pokemon/front/dragonair.png
A	gfx/pokemon/front/dragonite.2bpp
A	gfx/pokemon/front/dragonite.pic
M	gfx/pokemon/front/dragonite.png
A	gfx/pokemon/front/dratini.2bpp
A	gfx/pokemon/front/dratini.pic
M	gfx/pokemon/front/dratini.png
A	gfx/pokemon/front/drowzee.2bpp
A	gfx/pokemon/front/drowzee.pic
M	gfx/pokemon/front/drowzee.png
A	gfx/pokemon/front/dugtrio.2bpp
A	gfx/pokemon/front/dugtrio.pic
M	gfx/pokemon/front/dugtrio.png
A	gfx/pokemon/front/dynabear.2bpp
A	gfx/pokemon/front/dynabear.pic
A	gfx/pokemon/front/dynabear.png
A	gfx/pokemon/front/eevee.2bpp
A	gfx/pokemon/front/eevee.pic
M	gfx/pokemon/front/eevee.png
A	gfx/pokemon/front/ekans.2bpp
A	gfx/pokemon/front/ekans.pic
M	gfx/pokemon/front/ekans.png
A	gfx/pokemon/front/electabuzz.2bpp
A	gfx/pokemon/front/electabuzz.pic
M	gfx/pokemon/front/electabuzz.png
A	gfx/pokemon/front/electrode.2bpp
A	gfx/pokemon/front/electrode.pic
M	gfx/pokemon/front/electrode.png
A	gfx/pokemon/front/exeggcute.2bpp
A	gfx/pokemon/front/exeggcute.pic
M	gfx/pokemon/front/exeggcute.png
A	gfx/pokemon/front/exeggutor.2bpp
A	gfx/pokemon/front/exeggutor.pic
M	gfx/pokemon/front/exeggutor.png
A	gfx/pokemon/front/farfetchd.2bpp
A	gfx/pokemon/front/farfetchd.pic
M	gfx/pokemon/front/farfetchd.png
A	gfx/pokemon/front/fearow.2bpp
A	gfx/pokemon/front/fearow.pic
M	gfx/pokemon/front/fearow.png
A	gfx/pokemon/front/flareon.2bpp
A	gfx/pokemon/front/flareon.pic
M	gfx/pokemon/front/flareon.png
A	gfx/pokemon/front/fossilaerodactyl.2bpp
A	gfx/pokemon/front/fossilaerodactyl.pic
A	gfx/pokemon/front/fossilkabutops.2bpp
A	gfx/pokemon/front/fossilkabutops.pic
A	gfx/pokemon/front/gastly.2bpp
A	gfx/pokemon/front/gastly.pic
M	gfx/pokemon/front/gastly.png
A	gfx/pokemon/front/gengar.2bpp
A	gfx/pokemon/front/gengar.pic
M	gfx/pokemon/front/gengar.png
A	gfx/pokemon/front/geodude.2bpp
A	gfx/pokemon/front/geodude.pic
M	gfx/pokemon/front/geodude.png
A	gfx/pokemon/front/gloom.2bpp
A	gfx/pokemon/front/gloom.pic
M	gfx/pokemon/front/gloom.png
A	gfx/pokemon/front/golbat.2bpp
A	gfx/pokemon/front/golbat.pic
M	gfx/pokemon/front/golbat.png
A	gfx/pokemon/front/goldeen.2bpp
A	gfx/pokemon/front/goldeen.pic
M	gfx/pokemon/front/goldeen.png
A	gfx/pokemon/front/golduck.2bpp
A	gfx/pokemon/front/golduck.pic
M	gfx/pokemon/front/golduck.png
A	gfx/pokemon/front/golem.2bpp
A	gfx/pokemon/front/golem.pic
M	gfx/pokemon/front/golem.png
A	gfx/pokemon/front/graveler.2bpp
A	gfx/pokemon/front/graveler.pic
M	gfx/pokemon/front/graveler.png
A	gfx/pokemon/front/grimer.2bpp
A	gfx/pokemon/front/grimer.pic
M	gfx/pokemon/front/grimer.png
A	gfx/pokemon/front/grotesque.2bpp
A	gfx/pokemon/front/grotesque.pic
A	gfx/pokemon/front/grotesque.png
A	gfx/pokemon/front/growlithe.2bpp
A	gfx/pokemon/front/growlithe.pic
M	gfx/pokemon/front/growlithe.png
A	gfx/pokemon/front/gyarados.2bpp
A	gfx/pokemon/front/gyarados.pic
M	gfx/pokemon/front/gyarados.png
A	gfx/pokemon/front/haunter.2bpp
A	gfx/pokemon/front/haunter.pic
M	gfx/pokemon/front/haunter.png
A	gfx/pokemon/front/hitmonchan.2bpp
A	gfx/pokemon/front/hitmonchan.pic
M	gfx/pokemon/front/hitmonchan.png
A	gfx/pokemon/front/hitmonlee.2bpp
A	gfx/pokemon/front/hitmonlee.pic
M	gfx/pokemon/front/hitmonlee.png
A	gfx/pokemon/front/honoguma.2bpp
A	gfx/pokemon/front/honoguma.pic
A	gfx/pokemon/front/honoguma.png
A	gfx/pokemon/front/horsea.2bpp
A	gfx/pokemon/front/horsea.pic
M	gfx/pokemon/front/horsea.png
A	gfx/pokemon/front/hypno.2bpp
A	gfx/pokemon/front/hypno.pic
M	gfx/pokemon/front/hypno.png
A	gfx/pokemon/front/ikari.2bpp
A	gfx/pokemon/front/ikari.pic
A	gfx/pokemon/front/ikari.png
A	gfx/pokemon/front/ivysaur.2bpp
A	gfx/pokemon/front/ivysaur.pic
M	gfx/pokemon/front/ivysaur.png
A	gfx/pokemon/front/jigglypuff.2bpp
A	gfx/pokemon/front/jigglypuff.pic
M	gfx/pokemon/front/jigglypuff.png
A	gfx/pokemon/front/jolteon.2bpp
A	gfx/pokemon/front/jolteon.pic
M	gfx/pokemon/front/jolteon.png
A	gfx/pokemon/front/jynx.2bpp
A	gfx/pokemon/front/jynx.pic
M	gfx/pokemon/front/jynx.png
A	gfx/pokemon/front/kabuto.2bpp
A	gfx/pokemon/front/kabuto.pic
M	gfx/pokemon/front/kabuto.png
A	gfx/pokemon/front/kabutops.2bpp
A	gfx/pokemon/front/kabutops.pic
M	gfx/pokemon/front/kabutops.png
A	gfx/pokemon/front/kadabra.2bpp
A	gfx/pokemon/front/kadabra.pic
M	gfx/pokemon/front/kadabra.png
A	gfx/pokemon/front/kakuna.2bpp
A	gfx/pokemon/front/kakuna.pic
M	gfx/pokemon/front/kakuna.png
A	gfx/pokemon/front/kangaskhan.2bpp
A	gfx/pokemon/front/kangaskhan.pic
M	gfx/pokemon/front/kangaskhan.png
A	gfx/pokemon/front/kingler.2bpp
A	gfx/pokemon/front/kingler.pic
M	gfx/pokemon/front/kingler.png
A	gfx/pokemon/front/koffing.2bpp
A	gfx/pokemon/front/koffing.pic
M	gfx/pokemon/front/koffing.png
A	gfx/pokemon/front/kotora.2bpp
A	gfx/pokemon/front/kotora.pic
A	gfx/pokemon/front/kotora.png
A	gfx/pokemon/front/krabby.2bpp
A	gfx/pokemon/front/krabby.pic
M	gfx/pokemon/front/krabby.png
A	gfx/pokemon/front/kyonpan.2bpp
A	gfx/pokemon/front/kyonpan.pic
A	gfx/pokemon/front/kyonpan.png
A	gfx/pokemon/front/lapras.2bpp
A	gfx/pokemon/front/lapras.pic
M	gfx/pokemon/front/lapras.png
A	gfx/pokemon/front/lickitung.2bpp
A	gfx/pokemon/front/lickitung.pic
M	gfx/pokemon/front/lickitung.png
A	gfx/pokemon/front/machamp.2bpp
A	gfx/pokemon/front/machamp.pic
M	gfx/pokemon/front/machamp.png
A	gfx/pokemon/front/machoke.2bpp
A	gfx/pokemon/front/machoke.pic
M	gfx/pokemon/front/machoke.png
A	gfx/pokemon/front/machop.2bpp
A	gfx/pokemon/front/machop.pic
M	gfx/pokemon/front/machop.png
A	gfx/pokemon/front/madame.2bpp
A	gfx/pokemon/front/madame.pic
A	gfx/pokemon/front/madame.png
A	gfx/pokemon/front/magikarp.2bpp
A	gfx/pokemon/front/magikarp.pic
M	gfx/pokemon/front/magikarp.png
A	gfx/pokemon/front/magmar.2bpp
A	gfx/pokemon/front/magmar.pic
M	gfx/pokemon/front/magmar.png
A	gfx/pokemon/front/magnemite.2bpp
A	gfx/pokemon/front/magnemite.pic
M	gfx/pokemon/front/magnemite.png
A	gfx/pokemon/front/magneton.2bpp
A	gfx/pokemon/front/magneton.pic
M	gfx/pokemon/front/magneton.png
A	gfx/pokemon/front/mankey.2bpp
A	gfx/pokemon/front/mankey.pic
M	gfx/pokemon/front/mankey.png
A	gfx/pokemon/front/marowak.2bpp
A	gfx/pokemon/front/marowak.pic
M	gfx/pokemon/front/marowak.png
A	gfx/pokemon/front/meowth.2bpp
A	gfx/pokemon/front/meowth.pic
M	gfx/pokemon/front/meowth.png
A	gfx/pokemon/front/metapod.2bpp
A	gfx/pokemon/front/metapod.pic
M	gfx/pokemon/front/metapod.png
A	gfx/pokemon/front/mew.2bpp
A	gfx/pokemon/front/mew.pic
M	gfx/pokemon/front/mew.png
A	gfx/pokemon/front/mewtwo.2bpp
A	gfx/pokemon/front/mewtwo.pic
M	gfx/pokemon/front/mewtwo.png
A	gfx/pokemon/front/moltres.2bpp
A	gfx/pokemon/front/moltres.pic
M	gfx/pokemon/front/moltres.png
A	gfx/pokemon/front/mr.mime.2bpp
A	gfx/pokemon/front/mr.mime.pic
M	gfx/pokemon/front/mr.mime.png
A	gfx/pokemon/front/muk.2bpp
A	gfx/pokemon/front/muk.pic
M	gfx/pokemon/front/muk.png
A	gfx/pokemon/front/nidoking.2bpp
A	gfx/pokemon/front/nidoking.pic
M	gfx/pokemon/front/nidoking.png
A	gfx/pokemon/front/nidoqueen.2bpp
A	gfx/pokemon/front/nidoqueen.pic
M	gfx/pokemon/front/nidoqueen.png
A	gfx/pokemon/front/nidoranf.2bpp
A	gfx/pokemon/front/nidoranf.pic
M	gfx/pokemon/front/nidoranf.png
A	gfx/pokemon/front/nidoranm.2bpp
A	gfx/pokemon/front/nidoranm.pic
M	gfx/pokemon/front/nidoranm.png
A	gfx/pokemon/front/nidorina.2bpp
A	gfx/pokemon/front/nidorina.pic
M	gfx/pokemon/front/nidorina.png
A	gfx/pokemon/front/nidorino.2bpp
A	gfx/pokemon/front/nidorino.pic
M	gfx/pokemon/front/nidorino.png
A	gfx/pokemon/front/ninetales.2bpp
A	gfx/pokemon/front/ninetales.pic
M	gfx/pokemon/front/ninetales.png
A	gfx/pokemon/front/norowara.2bpp
A	gfx/pokemon/front/norowara.pic
A	gfx/pokemon/front/norowara.png
A	gfx/pokemon/front/oddish.2bpp
A	gfx/pokemon/front/oddish.pic
M	gfx/pokemon/front/oddish.png
A	gfx/pokemon/front/omanyte.2bpp
A	gfx/pokemon/front/omanyte.pic
M	gfx/pokemon/front/omanyte.png
A	gfx/pokemon/front/omastar.2bpp
A	gfx/pokemon/front/omastar.pic
M	gfx/pokemon/front/omastar.png
A	gfx/pokemon/front/onix.2bpp
A	gfx/pokemon/front/onix.pic
M	gfx/pokemon/front/onix.png
A	gfx/pokemon/front/paras.2bpp
A	gfx/pokemon/front/paras.pic
M	gfx/pokemon/front/paras.png
A	gfx/pokemon/front/parasect.2bpp
A	gfx/pokemon/front/parasect.pic
M	gfx/pokemon/front/parasect.png
A	gfx/pokemon/front/persian.2bpp
A	gfx/pokemon/front/persian.pic
M	gfx/pokemon/front/persian.png
A	gfx/pokemon/front/pidgeot.2bpp
A	gfx/pokemon/front/pidgeot.pic
M	gfx/pokemon/front/pidgeot.png
A	gfx/pokemon/front/pidgeotto.2bpp
A	gfx/pokemon/front/pidgeotto.pic
M	gfx/pokemon/front/pidgeotto.png
A	gfx/pokemon/front/pidgey.2bpp
A	gfx/pokemon/front/pidgey.pic
M	gfx/pokemon/front/pidgey.png
A	gfx/pokemon/front/pikachu.2bpp
A	gfx/pokemon/front/pikachu.pic
M	gfx/pokemon/front/pikachu.png
A	gfx/pokemon/front/pinsir.2bpp
A	gfx/pokemon/front/pinsir.pic
M	gfx/pokemon/front/pinsir.png
A	gfx/pokemon/front/plucks.2bpp
A	gfx/pokemon/front/plucks.pic
A	gfx/pokemon/front/plucks.png
A	gfx/pokemon/front/poliwag.2bpp
A	gfx/pokemon/front/poliwag.pic
M	gfx/pokemon/front/poliwag.png
A	gfx/pokemon/front/poliwhirl.2bpp
A	gfx/pokemon/front/poliwhirl.pic
M	gfx/pokemon/front/poliwhirl.png
A	gfx/pokemon/front/poliwrath.2bpp
A	gfx/pokemon/front/poliwrath.pic
M	gfx/pokemon/front/poliwrath.png
A	gfx/pokemon/front/ponyta.2bpp
A	gfx/pokemon/front/ponyta.pic
M	gfx/pokemon/front/ponyta.png
A	gfx/pokemon/front/porygon.2bpp
A	gfx/pokemon/front/porygon.pic
M	gfx/pokemon/front/porygon.png
A	gfx/pokemon/front/primeape.2bpp
A	gfx/pokemon/front/primeape.pic
M	gfx/pokemon/front/primeape.png
A	gfx/pokemon/front/psyduck.2bpp
A	gfx/pokemon/front/psyduck.pic
M	gfx/pokemon/front/psyduck.png
A	gfx/pokemon/front/raichu.2bpp
A	gfx/pokemon/front/raichu.pic
M	gfx/pokemon/front/raichu.png
A	gfx/pokemon/front/raitora.2bpp
A	gfx/pokemon/front/raitora.pic
A	gfx/pokemon/front/raitora.png
A	gfx/pokemon/front/rapidash.2bpp
A	gfx/pokemon/front/rapidash.pic
M	gfx/pokemon/front/rapidash.png
A	gfx/pokemon/front/raticate.2bpp
A	gfx/pokemon/front/raticate.pic
M	gfx/pokemon/front/raticate.png
A	gfx/pokemon/front/rattata.2bpp
A	gfx/pokemon/front/rattata.pic
M	gfx/pokemon/front/rattata.png
A	gfx/pokemon/front/rhydon.2bpp
A	gfx/pokemon/front/rhydon.pic
M	gfx/pokemon/front/rhydon.png
A	gfx/pokemon/front/rhyhorn.2bpp
A	gfx/pokemon/front/rhyhorn.pic
M	gfx/pokemon/front/rhyhorn.png
A	gfx/pokemon/front/sandshrew.2bpp
A	gfx/pokemon/front/sandshrew.pic
M	gfx/pokemon/front/sandshrew.png
A	gfx/pokemon/front/sandslash.2bpp
A	gfx/pokemon/front/sandslash.pic
M	gfx/pokemon/front/sandslash.png
A	gfx/pokemon/front/scyther.2bpp
A	gfx/pokemon/front/scyther.pic
M	gfx/pokemon/front/scyther.png
A	gfx/pokemon/front/seadra.2bpp
A	gfx/pokemon/front/seadra.pic
M	gfx/pokemon/front/seadra.png
A	gfx/pokemon/front/seaking.2bpp
A	gfx/pokemon/front/seaking.pic
M	gfx/pokemon/front/seaking.png
A	gfx/pokemon/front/seel.2bpp
A	gfx/pokemon/front/seel.pic
M	gfx/pokemon/front/seel.png
A	gfx/pokemon/front/shellder.2bpp
A	gfx/pokemon/front/shellder.pic
M	gfx/pokemon/front/shellder.png
A	gfx/pokemon/front/slowbro.2bpp
A	gfx/pokemon/front/slowbro.pic
M	gfx/pokemon/front/slowbro.png
A	gfx/pokemon/front/slowpoke.2bpp
A	gfx/pokemon/front/slowpoke.pic
M	gfx/pokemon/front/slowpoke.png
A	gfx/pokemon/front/snorlax.2bpp
A	gfx/pokemon/front/snorlax.pic
M	gfx/pokemon/front/snorlax.png
A	gfx/pokemon/front/spearow.2bpp
A	gfx/pokemon/front/spearow.pic
M	gfx/pokemon/front/spearow.png
A	gfx/pokemon/front/squirtle.2bpp
A	gfx/pokemon/front/squirtle.pic
M	gfx/pokemon/front/squirtle.png
A	gfx/pokemon/front/starmie.2bpp
A	gfx/pokemon/front/starmie.pic
M	gfx/pokemon/front/starmie.png
A	gfx/pokemon/front/staryu.2bpp
A	gfx/pokemon/front/staryu.pic
M	gfx/pokemon/front/staryu.png
A	gfx/pokemon/front/tangela.2bpp
A	gfx/pokemon/front/tangela.pic
M	gfx/pokemon/front/tangela.png
A	gfx/pokemon/front/tauros.2bpp
A	gfx/pokemon/front/tauros.pic
M	gfx/pokemon/front/tauros.png
A	gfx/pokemon/front/tentacool.2bpp
A	gfx/pokemon/front/tentacool.pic
M	gfx/pokemon/front/tentacool.png
A	gfx/pokemon/front/tentacruel.2bpp
A	gfx/pokemon/front/tentacruel.pic
M	gfx/pokemon/front/tentacruel.png
A	gfx/pokemon/front/tsubomitto.2bpp
A	gfx/pokemon/front/tsubomitto.pic
A	gfx/pokemon/front/tsubomitto.png
A	gfx/pokemon/front/turban.2bpp
A	gfx/pokemon/front/turban.pic
A	gfx/pokemon/front/turban.png
A	gfx/pokemon/front/twinz.2bpp
A	gfx/pokemon/front/twinz.pic
A	gfx/pokemon/front/twinz.png
A	gfx/pokemon/front/vaporeon.2bpp
A	gfx/pokemon/front/vaporeon.pic
M	gfx/pokemon/front/vaporeon.png
A	gfx/pokemon/front/venomoth.2bpp
A	gfx/pokemon/front/venomoth.pic
M	gfx/pokemon/front/venomoth.png
A	gfx/pokemon/front/venonat.2bpp
A	gfx/pokemon/front/venonat.pic
M	gfx/pokemon/front/venonat.png
A	gfx/pokemon/front/venusaur.2bpp
A	gfx/pokemon/front/venusaur.pic
M	gfx/pokemon/front/venusaur.png
A	gfx/pokemon/front/victreebel.2bpp
A	gfx/pokemon/front/victreebel.pic
M	gfx/pokemon/front/victreebel.png
A	gfx/pokemon/front/vileplume.2bpp
A	gfx/pokemon/front/vileplume.pic
M	gfx/pokemon/front/vileplume.png
A	gfx/pokemon/front/volbear.2bpp
A	gfx/pokemon/front/volbear.pic
A	gfx/pokemon/front/volbear.png
A	gfx/pokemon/front/voltorb.2bpp
A	gfx/pokemon/front/voltorb.pic
M	gfx/pokemon/front/voltorb.png
A	gfx/pokemon/front/vulpix.2bpp
A	gfx/pokemon/front/vulpix.pic
M	gfx/pokemon/front/vulpix.png
A	gfx/pokemon/front/wartortle.2bpp
A	gfx/pokemon/front/wartortle.pic
M	gfx/pokemon/front/wartortle.png
A	gfx/pokemon/front/warwolf.2bpp
A	gfx/pokemon/front/warwolf.pic
A	gfx/pokemon/front/warwolf.png
A	gfx/pokemon/front/weedle.2bpp
A	gfx/pokemon/front/weedle.pic
M	gfx/pokemon/front/weedle.png
A	gfx/pokemon/front/weepinbell.2bpp
A	gfx/pokemon/front/weepinbell.pic
M	gfx/pokemon/front/weepinbell.png
A	gfx/pokemon/front/weezing.2bpp
A	gfx/pokemon/front/weezing.pic
M	gfx/pokemon/front/weezing.png
A	gfx/pokemon/front/wigglytuff.2bpp
A	gfx/pokemon/front/wigglytuff.pic
M	gfx/pokemon/front/wigglytuff.png
A	gfx/pokemon/front/wolfman.2bpp
A	gfx/pokemon/front/wolfman.pic
A	gfx/pokemon/front/wolfman.png
A	gfx/pokemon/front/zapdos.2bpp
A	gfx/pokemon/front/zapdos.pic
M	gfx/pokemon/front/zapdos.png
A	gfx/pokemon/front/zubat.2bpp
A	gfx/pokemon/front/zubat.pic
M	gfx/pokemon/front/zubat.png
D	gfx/pokemon/front_rg/abra.png
D	gfx/pokemon/front_rg/aerodactyl.png
D	gfx/pokemon/front_rg/alakazam.png
D	gfx/pokemon/front_rg/arbok.png
D	gfx/pokemon/front_rg/arcanine.png
D	gfx/pokemon/front_rg/articuno.png
D	gfx/pokemon/front_rg/beedrill.png
D	gfx/pokemon/front_rg/bellsprout.png
D	gfx/pokemon/front_rg/blastoise.png
D	gfx/pokemon/front_rg/bulbasaur.png
D	gfx/pokemon/front_rg/butterfree.png
D	gfx/pokemon/front_rg/caterpie.png
D	gfx/pokemon/front_rg/chansey.png
D	gfx/pokemon/front_rg/charizard.png
D	gfx/pokemon/front_rg/charmander.png
D	gfx/pokemon/front_rg/charmeleon.png
D	gfx/pokemon/front_rg/clefable.png
D	gfx/pokemon/front_rg/clefairy.png
D	gfx/pokemon/front_rg/cloyster.png
D	gfx/pokemon/front_rg/cubone.png
D	gfx/pokemon/front_rg/dewgong.png
D	gfx/pokemon/front_rg/diglett.png
D	gfx/pokemon/front_rg/ditto.png
D	gfx/pokemon/front_rg/dodrio.png
D	gfx/pokemon/front_rg/doduo.png
D	gfx/pokemon/front_rg/dragonair.png
D	gfx/pokemon/front_rg/dragonite.png
D	gfx/pokemon/front_rg/dratini.png
D	gfx/pokemon/front_rg/drowzee.png
D	gfx/pokemon/front_rg/dugtrio.png
D	gfx/pokemon/front_rg/eevee.png
D	gfx/pokemon/front_rg/ekans.png
D	gfx/pokemon/front_rg/electabuzz.png
D	gfx/pokemon/front_rg/electrode.png
D	gfx/pokemon/front_rg/exeggcute.png
D	gfx/pokemon/front_rg/exeggutor.png
D	gfx/pokemon/front_rg/farfetchd.png
D	gfx/pokemon/front_rg/fearow.png
D	gfx/pokemon/front_rg/flareon.png
D	gfx/pokemon/front_rg/fossilaerodactyl.png
D	gfx/pokemon/front_rg/fossilkabutops.png
D	gfx/pokemon/front_rg/gastly.png
D	gfx/pokemon/front_rg/gengar.png
D	gfx/pokemon/front_rg/geodude.png
D	gfx/pokemon/front_rg/gloom.png
D	gfx/pokemon/front_rg/golbat.png
D	gfx/pokemon/front_rg/goldeen.png
D	gfx/pokemon/front_rg/golduck.png
D	gfx/pokemon/front_rg/golem.png
D	gfx/pokemon/front_rg/graveler.png
D	gfx/pokemon/front_rg/grimer.png
D	gfx/pokemon/front_rg/growlithe.png
D	gfx/pokemon/front_rg/gyarados.png
D	gfx/pokemon/front_rg/haunter.png
D	gfx/pokemon/front_rg/hitmonchan.png
D	gfx/pokemon/front_rg/hitmonlee.png
D	gfx/pokemon/front_rg/horsea.png
D	gfx/pokemon/front_rg/hypno.png
D	gfx/pokemon/front_rg/ivysaur.png
D	gfx/pokemon/front_rg/jigglypuff.png
D	gfx/pokemon/front_rg/jolteon.png
D	gfx/pokemon/front_rg/jynx.png
D	gfx/pokemon/front_rg/kabuto.png
D	gfx/pokemon/front_rg/kabutops.png
D	gfx/pokemon/front_rg/kadabra.png
D	gfx/pokemon/front_rg/kakuna.png
D	gfx/pokemon/front_rg/kangaskhan.png
D	gfx/pokemon/front_rg/kingler.png
D	gfx/pokemon/front_rg/koffing.png
D	gfx/pokemon/front_rg/krabby.png
D	gfx/pokemon/front_rg/lapras.png
D	gfx/pokemon/front_rg/lickitung.png
D	gfx/pokemon/front_rg/machamp.png
D	gfx/pokemon/front_rg/machoke.png
D	gfx/pokemon/front_rg/machop.png
D	gfx/pokemon/front_rg/magikarp.png
D	gfx/pokemon/front_rg/magmar.png
D	gfx/pokemon/front_rg/magnemite.png
D	gfx/pokemon/front_rg/magneton.png
D	gfx/pokemon/front_rg/mankey.png
D	gfx/pokemon/front_rg/marowak.png
D	gfx/pokemon/front_rg/meowth.png
D	gfx/pokemon/front_rg/metapod.png
D	gfx/pokemon/front_rg/mew.png
D	gfx/pokemon/front_rg/mewtwo.png
D	gfx/pokemon/front_rg/moltres.png
D	gfx/pokemon/front_rg/mr.mime.png
D	gfx/pokemon/front_rg/muk.png
D	gfx/pokemon/front_rg/nidoking.png
D	gfx/pokemon/front_rg/nidoqueen.png
D	gfx/pokemon/front_rg/nidoranf.png
D	gfx/pokemon/front_rg/nidoranm.png
D	gfx/pokemon/front_rg/nidorina.png
D	gfx/pokemon/front_rg/nidorino.png
D	gfx/pokemon/front_rg/ninetales.png
D	gfx/pokemon/front_rg/oddish.png
D	gfx/pokemon/front_rg/omanyte.png
D	gfx/pokemon/front_rg/omastar.png
D	gfx/pokemon/front_rg/onix.png
D	gfx/pokemon/front_rg/paras.png
D	gfx/pokemon/front_rg/parasect.png
D	gfx/pokemon/front_rg/persian.png
D	gfx/pokemon/front_rg/pidgeot.png
D	gfx/pokemon/front_rg/pidgeotto.png
D	gfx/pokemon/front_rg/pidgey.png
D	gfx/pokemon/front_rg/pikachu.png
D	gfx/pokemon/front_rg/pinsir.png
D	gfx/pokemon/front_rg/poliwag.png
D	gfx/pokemon/front_rg/poliwhirl.png
D	gfx/pokemon/front_rg/poliwrath.png
D	gfx/pokemon/front_rg/ponyta.png
D	gfx/pokemon/front_rg/porygon.png
D	gfx/pokemon/front_rg/primeape.png
D	gfx/pokemon/front_rg/psyduck.png
D	gfx/pokemon/front_rg/raichu.png
D	gfx/pokemon/front_rg/rapidash.png
D	gfx/pokemon/front_rg/raticate.png
D	gfx/pokemon/front_rg/rattata.png
D	gfx/pokemon/front_rg/rhydon.png
D	gfx/pokemon/front_rg/rhyhorn.png
D	gfx/pokemon/front_rg/sandshrew.png
D	gfx/pokemon/front_rg/sandslash.png
D	gfx/pokemon/front_rg/scyther.png
D	gfx/pokemon/front_rg/seadra.png
D	gfx/pokemon/front_rg/seaking.png
D	gfx/pokemon/front_rg/seel.png
D	gfx/pokemon/front_rg/shellder.png
D	gfx/pokemon/front_rg/slowbro.png
D	gfx/pokemon/front_rg/slowpoke.png
D	gfx/pokemon/front_rg/snorlax.png
D	gfx/pokemon/front_rg/spearow.png
D	gfx/pokemon/front_rg/squirtle.png
D	gfx/pokemon/front_rg/starmie.png
D	gfx/pokemon/front_rg/staryu.png
D	gfx/pokemon/front_rg/tangela.png
D	gfx/pokemon/front_rg/tauros.png
D	gfx/pokemon/front_rg/tentacool.png
D	gfx/pokemon/front_rg/tentacruel.png
D	gfx/pokemon/front_rg/vaporeon.png
D	gfx/pokemon/front_rg/venomoth.png
D	gfx/pokemon/front_rg/venonat.png
D	gfx/pokemon/front_rg/venusaur.png
D	gfx/pokemon/front_rg/victreebel.png
D	gfx/pokemon/front_rg/vileplume.png
D	gfx/pokemon/front_rg/voltorb.png
D	gfx/pokemon/front_rg/vulpix.png
D	gfx/pokemon/front_rg/wartortle.png
D	gfx/pokemon/front_rg/weedle.png
D	gfx/pokemon/front_rg/weepinbell.png
D	gfx/pokemon/front_rg/weezing.png
D	gfx/pokemon/front_rg/wigglytuff.png
D	gfx/pokemon/front_rg/zapdos.png
D	gfx/pokemon/front_rg/zubat.png
A	gfx/printer/01.2bpp
A	gfx/printer/01.png
A	gfx/printer/hp.1bpp
A	gfx/printer/hp.png
A	gfx/printer/lv.1bpp
A	gfx/printer/lv.png
D	gfx/sgb/blue_border.png
D	gfx/sgb/blue_border.tilemap
A	gfx/sgb/border.2bpp
A	gfx/sgb/border.png
A	gfx/sgb/border.tilemap
D	gfx/sgb/green_border.png
D	gfx/sgb/green_border.tilemap
D	gfx/sgb/red_border.png
D	gfx/sgb/red_border.tilemap
D	gfx/slots/blue_slots_1.png
D	gfx/slots/blue_slots_2.png
D	gfx/slots/green_slots_1.png
D	gfx/slots/green_slots_2.png
D	gfx/slots/red_slots_1.png
D	gfx/slots/red_slots_2.png
A	gfx/slots/slots_1.2bpp
A	gfx/slots/slots_1.png
A	gfx/slots/slots_2.2bpp
A	gfx/slots/slots_2.png
A	gfx/splash/copyright.2bpp
M	gfx/splash/copyright.png
A	gfx/splash/falling_star.2bpp
A	gfx/splash/gamefreak_logo.2bpp
A	gfx/splash/gamefreak_presents.2bpp
M	gfx/sprites.asm
A	gfx/sprites/agatha.2bpp
A	gfx/sprites/arena_r.2bpp
A	gfx/sprites/arena_r.png
A	gfx/sprites/arena_tl.2bpp
A	gfx/sprites/arena_tl.png
A	gfx/sprites/arena_top.2bpp
A	gfx/sprites/arena_top.png
A	gfx/sprites/arena_tr.2bpp
A	gfx/sprites/arena_tr.png
A	gfx/sprites/balding_guy.2bpp
A	gfx/sprites/beauty.2bpp
A	gfx/sprites/bike_shop_clerk.2bpp
M	gfx/sprites/bike_shop_clerk.png
A	gfx/sprites/biker.2bpp
A	gfx/sprites/bird.2bpp
A	gfx/sprites/blue.2bpp
A	gfx/sprites/boulder.2bpp
A	gfx/sprites/brunette_girl.2bpp
A	gfx/sprites/bruno.2bpp
A	gfx/sprites/bulbasaur.2bpp
A	gfx/sprites/bulbasaur.png
A	gfx/sprites/cable_wall_sign.2bpp
A	gfx/sprites/cable_wall_sign.png
A	gfx/sprites/captain.2bpp
A	gfx/sprites/channeler.2bpp
A	gfx/sprites/chansey.2bpp
A	gfx/sprites/chansey.png
A	gfx/sprites/clefairy.png
A	gfx/sprites/clerk.2bpp
A	gfx/sprites/clipboard.2bpp
A	gfx/sprites/club_stool.2bpp
A	gfx/sprites/club_stool.png
A	gfx/sprites/cook.2bpp
A	gfx/sprites/cooltrainer_f.2bpp
A	gfx/sprites/cooltrainer_m.2bpp
A	gfx/sprites/daisy.2bpp
M	gfx/sprites/daisy.png
A	gfx/sprites/fairy.2bpp
A	gfx/sprites/fisher.2bpp
A	gfx/sprites/fishing_guru.2bpp
A	gfx/sprites/fossil.2bpp
A	gfx/sprites/gambler.2bpp
A	gfx/sprites/gambler_asleep.2bpp
A	gfx/sprites/gameboy_kid.2bpp
A	gfx/sprites/gentleman.2bpp
A	gfx/sprites/giovanni.2bpp
A	gfx/sprites/girl.2bpp
A	gfx/sprites/gramps.2bpp
A	gfx/sprites/granny.2bpp
A	gfx/sprites/guard.2bpp
A	gfx/sprites/gym_guide.2bpp
A	gfx/sprites/hiker.2bpp
A	gfx/sprites/james.2bpp
A	gfx/sprites/james.png
A	gfx/sprites/jessie.2bpp
A	gfx/sprites/jessie.png
A	gfx/sprites/jigglypuff.2bpp
A	gfx/sprites/jigglypuff.png
A	gfx/sprites/koga.2bpp
A	gfx/sprites/lance.2bpp
A	gfx/sprites/link_console_l.2bpp
A	gfx/sprites/link_console_l.png
A	gfx/sprites/link_console_r.2bpp
A	gfx/sprites/link_console_r.png
A	gfx/sprites/link_receptionist.2bpp
A	gfx/sprites/little_boy.2bpp
A	gfx/sprites/little_girl.2bpp
A	gfx/sprites/lorelei.2bpp
A	gfx/sprites/magenta.2bpp
A	gfx/sprites/magenta.png
A	gfx/sprites/magenta_bike.2bpp
A	gfx/sprites/magenta_bike.png
A	gfx/sprites/middle_aged_man.2bpp
A	gfx/sprites/middle_aged_woman.2bpp
M	gfx/sprites/middle_aged_woman.png
A	gfx/sprites/mom.2bpp
A	gfx/sprites/monster.2bpp
A	gfx/sprites/mr_fuji.2bpp
A	gfx/sprites/nurse.2bpp
M	gfx/sprites/nurse.png
A	gfx/sprites/oak.2bpp
A	gfx/sprites/oddish.2bpp
A	gfx/sprites/oddish.png
A	gfx/sprites/officer_jenny.2bpp
A	gfx/sprites/officer_jenny.png
A	gfx/sprites/old_amber.2bpp
A	gfx/sprites/paper.2bpp
A	gfx/sprites/pikachu.2bpp
A	gfx/sprites/pikachu.png
A	gfx/sprites/poke_ball.2bpp
A	gfx/sprites/pokedex.2bpp
A	gfx/sprites/question_mark.2bpp
A	gfx/sprites/question_mark.png
A	gfx/sprites/red.2bpp
A	gfx/sprites/red_bike.2bpp
A	gfx/sprites/rocker.2bpp
A	gfx/sprites/rocket.2bpp
A	gfx/sprites/safari_zone_worker.2bpp
A	gfx/sprites/sailor.2bpp
A	gfx/sprites/sandshrew.2bpp
A	gfx/sprites/sandshrew.png
A	gfx/sprites/scientist.2bpp
A	gfx/sprites/seel.2bpp
A	gfx/sprites/silph_president.2bpp
A	gfx/sprites/silph_worker_f.2bpp
A	gfx/sprites/silph_worker_m.2bpp
A	gfx/sprites/snorlax.2bpp
A	gfx/sprites/super_nerd.2bpp
A	gfx/sprites/surfing_pikachu.2bpp
A	gfx/sprites/surfing_pikachu.png
A	gfx/sprites/swimmer.2bpp
A	gfx/sprites/waiter.2bpp
A	gfx/sprites/warden.2bpp
A	gfx/sprites/youngster.2bpp
A	gfx/surfing_pikachu.asm
A	gfx/surfing_pikachu/beach_intro.tilemap
A	gfx/surfing_pikachu/beach_outro.tilemap
A	gfx/surfing_pikachu/high_score_1.tilemap
A	gfx/surfing_pikachu/high_score_2.tilemap
A	gfx/surfing_pikachu/surfing_pikachu_1a.2bpp
A	gfx/surfing_pikachu/surfing_pikachu_1a.png
A	gfx/surfing_pikachu/surfing_pikachu_1b.2bpp
A	gfx/surfing_pikachu/surfing_pikachu_1b.png
A	gfx/surfing_pikachu/surfing_pikachu_1c.2bpp
A	gfx/surfing_pikachu/surfing_pikachu_1c.png
A	gfx/surfing_pikachu/surfing_pikachu_2.2bpp
A	gfx/surfing_pikachu/surfing_pikachu_2.png
A	gfx/surfing_pikachu/title.tilemap
A	gfx/surfing_pikachu/to_surf_rad.tilemap
A	gfx/surfing_pikachu/use_control_pad.tilemap
M	gfx/tilesets.asm
A	gfx/tilesets/beach_house.2bpp
A	gfx/tilesets/beach_house.png
A	gfx/tilesets/cavern.2bpp
A	gfx/tilesets/cemetery.2bpp
A	gfx/tilesets/club.2bpp
A	gfx/tilesets/facility.2bpp
A	gfx/tilesets/flower/flower1.2bpp
A	gfx/tilesets/flower/flower2.2bpp
A	gfx/tilesets/flower/flower3.2bpp
A	gfx/tilesets/forest.2bpp
A	gfx/tilesets/gate.2bpp
A	gfx/tilesets/gym.2bpp
A	gfx/tilesets/house.2bpp
A	gfx/tilesets/interior.2bpp
A	gfx/tilesets/lab.2bpp
A	gfx/tilesets/lobby.2bpp
A	gfx/tilesets/mansion.2bpp
A	gfx/tilesets/overworld.2bpp
M	gfx/tilesets/overworld.png
A	gfx/tilesets/plateau.2bpp
A	gfx/tilesets/pokecenter.2bpp
A	gfx/tilesets/pokecenter_netcafe.2bpp
A	gfx/tilesets/pokecenter_netcafe.png
A	gfx/tilesets/reds_house.2bpp
A	gfx/tilesets/ship.2bpp
A	gfx/tilesets/ship_port.2bpp
D	gfx/tilesets/tilesets_rg/flower.png
D	gfx/tilesets/tilesets_rg/forest.png
D	gfx/tilesets/tilesets_rg/overworld.png
A	gfx/tilesets/underground.2bpp
A	gfx/title/blue_version.1bpp
M	gfx/title/blue_version.png
A	gfx/title/gamefreak_inc.2bpp
A	gfx/title/magenta_placeholder.2bpp
A	gfx/title/magenta_placeholder.png
A	gfx/title/nine.2bpp
A	gfx/title/nine.png
A	gfx/title/pika_bubble.tilemap
A	gfx/title/pikachu.tilemap
A	gfx/title/pikachu_bg.2bpp
A	gfx/title/pikachu_bg.png
A	gfx/title/pikachu_ob.2bpp
A	gfx/title/pikachu_ob.png
A	gfx/title/player.2bpp
M	gfx/title/player.png
A	gfx/title/pokemon_logo.2bpp
M	gfx/title/pokemon_logo.png
A	gfx/title/pokemon_logo.tilemap
A	gfx/title/pokemon_logo_corner.2bpp
A	gfx/title/pokemon_logo_corner.png
A	gfx/title/pokemon_logo_japan.2bpp
A	gfx/title/pokemon_logo_japan.png
D	gfx/title/red_version.png
A	gfx/town_map/mon_nest_icon.1bpp
A	gfx/town_map/town_map.2bpp
A	gfx/town_map/town_map_cursor.1bpp
A	gfx/town_map/up_arrow.1bpp
A	gfx/trade/bubble.2bpp
A	gfx/trade/cable_ball.2bpp
A	gfx/trade/game_boy.2bpp
A	gfx/trade/link_cable.2bpp
M	gfx/trainer_card.asm
A	gfx/trainer_card/badge_numbers.2bpp
A	gfx/trainer_card/badges.2bpp
M	gfx/trainer_card/badges.png
D	gfx/trainer_card/blank_leader_names.png
A	gfx/trainer_card/circle_tile.2bpp
A	gfx/trainer_card/trainer_info.2bpp
A	gfx/trainers/agatha.2bpp
A	gfx/trainers/agatha.pic
A	gfx/trainers/beauty.2bpp
A	gfx/trainers/beauty.pic
A	gfx/trainers/biker.2bpp
A	gfx/trainers/biker.pic
A	gfx/trainers/birdkeeper.2bpp
A	gfx/trainers/birdkeeper.pic
A	gfx/trainers/blackbelt.2bpp
A	gfx/trainers/blackbelt.pic
A	gfx/trainers/blaine.2bpp
A	gfx/trainers/blaine.pic
A	gfx/trainers/blue.2bpp
A	gfx/trainers/blue.pic
A	gfx/trainers/blue.png
A	gfx/trainers/brock.2bpp
A	gfx/trainers/brock.pic
M	gfx/trainers/brock.png
A	gfx/trainers/bruno.2bpp
A	gfx/trainers/bruno.pic
A	gfx/trainers/bugcatcher.2bpp
A	gfx/trainers/bugcatcher.pic
A	gfx/trainers/burglar.2bpp
A	gfx/trainers/burglar.pic
A	gfx/trainers/channeler.2bpp
A	gfx/trainers/channeler.pic
A	gfx/trainers/cooltrainerf.2bpp
A	gfx/trainers/cooltrainerf.pic
A	gfx/trainers/cooltrainerm.2bpp
A	gfx/trainers/cooltrainerm.pic
A	gfx/trainers/cueball.2bpp
A	gfx/trainers/cueball.pic
A	gfx/trainers/engineer.2bpp
A	gfx/trainers/engineer.pic
A	gfx/trainers/erika.2bpp
A	gfx/trainers/erika.pic
M	gfx/trainers/erika.png
A	gfx/trainers/fisher.2bpp
A	gfx/trainers/fisher.pic
A	gfx/trainers/gambler.2bpp
A	gfx/trainers/gambler.pic
A	gfx/trainers/gentleman.2bpp
A	gfx/trainers/gentleman.pic
A	gfx/trainers/giovanni.2bpp
A	gfx/trainers/giovanni.pic
A	gfx/trainers/green.2bpp
A	gfx/trainers/green.pic
A	gfx/trainers/green.png
A	gfx/trainers/hiker.2bpp
A	gfx/trainers/hiker.pic
A	gfx/trainers/jessiejames.2bpp
A	gfx/trainers/jessiejames.pic
A	gfx/trainers/jessiejames.png
A	gfx/trainers/jr.trainerf.2bpp
A	gfx/trainers/jr.trainerf.pic
A	gfx/trainers/jr.trainerm.2bpp
A	gfx/trainers/jr.trainerm.pic
A	gfx/trainers/juggler.2bpp
A	gfx/trainers/juggler.pic
A	gfx/trainers/koga.2bpp
A	gfx/trainers/koga.pic
A	gfx/trainers/lance.2bpp
A	gfx/trainers/lance.pic
A	gfx/trainers/lass.2bpp
A	gfx/trainers/lass.pic
A	gfx/trainers/lorelei.2bpp
A	gfx/trainers/lorelei.pic
A	gfx/trainers/lt.surge.2bpp
A	gfx/trainers/lt.surge.pic
A	gfx/trainers/misty.2bpp
A	gfx/trainers/misty.pic
M	gfx/trainers/misty.png
A	gfx/trainers/officer_jenny.2bpp
A	gfx/trainers/officer_jenny.pic
A	gfx/trainers/officer_jenny.png
A	gfx/trainers/pokemaniac.2bpp
A	gfx/trainers/pokemaniac.pic
A	gfx/trainers/prof.oak.2bpp
A	gfx/trainers/prof.oak.pic
A	gfx/trainers/psychic.2bpp
A	gfx/trainers/psychic.pic
A	gfx/trainers/red.2bpp
A	gfx/trainers/red.pic
A	gfx/trainers/red.png
A	gfx/trainers/rival1.2bpp
A	gfx/trainers/rival1.pic
M	gfx/trainers/rival1.png
A	gfx/trainers/rival2.2bpp
A	gfx/trainers/rival2.pic
M	gfx/trainers/rival2.png
A	gfx/trainers/rival3.2bpp
A	gfx/trainers/rival3.pic
M	gfx/trainers/rival3.png
A	gfx/trainers/rocker.2bpp
A	gfx/trainers/rocker.pic
A	gfx/trainers/rocket.2bpp
A	gfx/trainers/rocket.pic
A	gfx/trainers/sabrina.2bpp
A	gfx/trainers/sabrina.pic
A	gfx/trainers/sailor.2bpp
A	gfx/trainers/sailor.pic
A	gfx/trainers/scientist.2bpp
A	gfx/trainers/scientist.pic
A	gfx/trainers/supernerd.2bpp
A	gfx/trainers/supernerd.pic
A	gfx/trainers/swimmer.2bpp
A	gfx/trainers/swimmer.pic
A	gfx/trainers/tamer.2bpp
A	gfx/trainers/tamer.pic
A	gfx/trainers/youngster.2bpp
A	gfx/trainers/youngster.pic
M	gfx/version.asm
A	gfx/yellow_intro.asm
M	home.asm
A	home/.pikachu.asm.kate-swp
A	home/.pokemon.asm.kate-swp
A	home/.text_script.asm.kate-swp
M	home/audio.asm
M	home/bankswitch.asm
A	home/bankswitch2.asm
A	home/cgb_palettes.asm
M	home/copy.asm
M	home/copy2.asm
M	home/delay.asm
M	home/fade.asm
M	home/fade_audio.asm
M	home/header.asm
M	home/hidden_events.asm
M	home/init.asm
M	home/item_price.asm
M	home/joypad.asm
M	home/joypad2.asm
A	home/lcdc.asm
M	home/list_menu.asm
M	home/load_font.asm
M	home/map_objects.asm
M	home/names2.asm
M	home/npc_movement.asm
M	home/overworld.asm
M	home/overworld_text.asm
M	home/palettes.asm
M	home/pics.asm
A	home/pikachu.asm
A	home/pikachu_cries.asm
R083	engine/play_time.asm	home/play_time.asm
M	home/pokemon.asm
M	home/predef.asm
M	home/print_num.asm
A	home/printer.asm
M	home/reload_sprites.asm
M	home/reload_tiles.asm
M	home/reset_player_sprite.asm
M	home/serial.asm
M	home/start.asm
M	home/start_menu.asm
M	home/text.asm
M	home/text_script.asm
M	home/tilemap.asm
M	home/trainers.asm
M	home/trainers2.asm
M	home/uncompress.asm
M	home/update_sprites.asm
M	home/vblank.asm
M	home/vcopy.asm
M	home/window.asm
M	includes.asm
A	install.sh
M	layout.link
A	macros/.farcall.asm.kate-swp
A	macros/.pikachu.asm.kate-swp
M	macros/code.asm
M	macros/data.asm
M	macros/farcall.asm
M	macros/gfx.asm
A	macros/pikachu.asm
M	macros/ram.asm
M	macros/scripts/events.asm
A	macros/scripts/gfx_anims.asm
M	macros/scripts/text.asm
M	macros/vc.asm
M	main.asm
M	maps.asm
M	maps/BillsHouse.blk
A	maps/BondBridge.blk
A	maps/CapeBrink.blk
M	maps/CeladonGym.blk
M	maps/CeladonHotel.blk
M	maps/CeladonPokecenter.blk
M	maps/CeruleanCave1F.blk
M	maps/CeruleanCave2F.blk
M	maps/CeruleanCaveB1F.blk
M	maps/CeruleanMart.blk
R100	maps/CeruleanTradeHouse.blk	maps/CeruleanMelaniesHouse.blk
M	maps/CeruleanPokecenter.blk
M	maps/CinnabarMart.blk
M	maps/CinnabarPokecenter.blk
M	maps/Colosseum.blk
A	maps/DottedHole.blk
A	maps/FarawayIslandExterior.blk
A	maps/FarawayIslandInterior.blk
A	maps/FiveIsland.blk
A	maps/FiveIsleMeadow.blk
A	maps/FourIsland.blk
A	maps/FourIslandHouse.blk
M	maps/FuchsiaMart.blk
M	maps/FuchsiaPokecenter.blk
M	maps/GameCorner.blk
A	maps/IcefallCave.blk
M	maps/IndigoPlateauLobby.blk
A	maps/KindleRoad.blk
M	maps/LavenderMart.blk
M	maps/LavenderPokecenter.blk
A	maps/LostCave.blk
R100	maps/LoreleisRoom.blk	maps/MistysRoom.blk
A	maps/MtEmberExterior.blk
A	maps/MtEmberInterior.blk
M	maps/MtMoonPokecenter.blk
A	maps/OneIsland.blk
A	maps/OneIslandPC.blk
M	maps/PewterMart.blk
M	maps/PewterPokecenter.blk
M	maps/RockTunnelPokecenter.blk
A	maps/RocketWarehouse.blk
M	maps/Route19.blk
M	maps/Route4.blk
M	maps/SaffronMart.blk
M	maps/SaffronPokecenter.blk
A	maps/SevaultCanyon.blk
A	maps/SevenIsland.blk
A	maps/SeviiMart.blk
A	maps/SeviiPokecenter.blk
A	maps/SixIsland.blk
A	maps/SummerBeachHouse.blk
A	maps/TanobyRuins.blk
A	maps/ThreeIsland.blk
A	maps/TwoIsland.blk
A	maps/TwoIslandHouse.blk
M	maps/UnusedPokecenterCopy.blk
M	maps/VermilionMart.blk
M	maps/VermilionPokecenter.blk
M	maps/ViridianMart.blk
M	maps/ViridianPokecenter.blk
A	maps/WaterPath.blk
D	maps/green/CeruleanCave1F.blk
D	maps/green/CeruleanCave2F.blk
D	maps/green/CeruleanCaveB1F.blk
A	part2a_blk.py
M	ram/hram.asm
M	ram/sram.asm
M	ram/wram.asm
M	rgbdscheck.asm
M	roms.sha1
A	scripts/.CeladonMansion1F.asm.kate-swp
A	scripts/.CeladonMansion1F_2.asm.kate-swp
A	scripts/.CeruleanMelaniesHouse.asm.kate-swp
A	scripts/.CinnabarGym.asm.kate-swp
A	scripts/.Daycare.asm.kate-swp
A	scripts/.GameCorner.asm.kate-swp
A	scripts/.GameCorner_2.asm.kate-swp
A	scripts/.MtMoonB2F_2.asm.kate-swp
A	scripts/.Museum2F.asm.kate-swp
A	scripts/.OaksLab.asm.kate-swp
A	scripts/.PewterGym.asm.kate-swp
A	scripts/.PewterPokecenter_2.asm.kate-swp
A	scripts/.PokemonTower2F_2.asm.kate-swp
A	scripts/.ViridianCity_2.asm.kate-swp
M	scripts/BikeShop.asm
M	scripts/BillsHouse.asm
A	scripts/BillsHouse_2.asm
M	scripts/BluesHouse.asm
A	scripts/BondBridge.asm
A	scripts/CapeBrink.asm
M	scripts/CeladonCity.asm
A	scripts/CeladonCity_2.asm
M	scripts/CeladonDiner.asm
A	scripts/CeladonDiner_2.asm
M	scripts/CeladonMansion1F.asm
A	scripts/CeladonMansion1F_2.asm
M	scripts/CeladonMansion3F.asm
A	scripts/CeladonMansion3F_2.asm
M	scripts/CeladonMansionRoof.asm
M	scripts/CeladonMansionRoofHouse.asm
M	scripts/CeladonMart1F.asm
M	scripts/CeladonMart3F.asm
A	scripts/CeladonMart3F_2.asm
M	scripts/CeladonMart5F.asm
M	scripts/CeladonMartRoof.asm
M	scripts/CeladonPokecenter.asm
M	scripts/CeruleanBadgeHouse.asm
M	scripts/CeruleanCave1F.asm
M	scripts/CeruleanCave2F.asm
M	scripts/CeruleanCaveB1F.asm
M	scripts/CeruleanCity.asm
M	scripts/CeruleanGym.asm
A	scripts/CeruleanMelaniesHouse.asm
M	scripts/CeruleanPokecenter.asm
D	scripts/CeruleanTradeHouse.asm
M	scripts/ChampionsRoom.asm
M	scripts/CinnabarGym.asm
A	scripts/CinnabarGym_2.asm
A	scripts/CinnabarGym_3.asm
M	scripts/CinnabarLabFossilRoom.asm
M	scripts/CinnabarLabTradeRoom.asm
M	scripts/CinnabarPokecenter.asm
M	scripts/Colosseum.asm
M	scripts/Daycare.asm
A	scripts/DottedHole.asm
A	scripts/FarawayIslandExterior.asm
A	scripts/FarawayIslandInterior.asm
A	scripts/FiveIsland.asm
A	scripts/FiveIsleMeadow.asm
A	scripts/FourIsland.asm
A	scripts/FourIslandHouse.asm
M	scripts/FuchsiaGym.asm
M	scripts/FuchsiaMart.asm
M	scripts/FuchsiaPokecenter.asm
M	scripts/GameCorner.asm
A	scripts/GameCorner_2.asm
M	scripts/HallOfFame.asm
A	scripts/IcefallCave.asm
M	scripts/IndigoPlateauLobby.asm
A	scripts/KindleRoad.asm
M	scripts/LancesRoom.asm
M	scripts/LavenderPokecenter.asm
D	scripts/LoreleisRoom.asm
A	scripts/LostCave.asm
A	scripts/MistysRoom.asm
A	scripts/MtEmberExterior.asm
A	scripts/MtEmberInterior.asm
M	scripts/MtMoon1F.asm
M	scripts/MtMoonB2F.asm
A	scripts/MtMoonB2F_2.asm
M	scripts/MtMoonPokecenter.asm
A	scripts/MtMoonPokecenter_2.asm
M	scripts/Museum1F.asm
A	scripts/Museum1F_2.asm
M	scripts/Museum2F.asm
M	scripts/OaksLab.asm
A	scripts/OaksLab_2.asm
A	scripts/OneIsland.asm
A	scripts/OneIslandPC.asm
M	scripts/PalletTown.asm
M	scripts/PewterCity.asm
M	scripts/PewterGym.asm
M	scripts/PewterNidoranHouse.asm
M	scripts/PewterPokecenter.asm
A	scripts/PewterPokecenter_2.asm
M	scripts/PokemonFanClub.asm
M	scripts/PokemonTower1F.asm
M	scripts/PokemonTower2F.asm
A	scripts/PokemonTower2F_2.asm
M	scripts/PokemonTower7F.asm
M	scripts/PowerPlant.asm
M	scripts/RedsHouse1F.asm
A	scripts/RedsHouse1F_2.asm
M	scripts/RedsHouse2F.asm
M	scripts/RockTunnelPokecenter.asm
M	scripts/RocketHideoutB4F.asm
A	scripts/RocketWarehouse.asm
M	scripts/Route1.asm
M	scripts/Route11Gate2F.asm
M	scripts/Route18Gate2F.asm
M	scripts/Route19.asm
A	scripts/Route1_2.asm
M	scripts/Route22.asm
M	scripts/Route22Gate.asm
A	scripts/Route22_2.asm
M	scripts/Route23.asm
M	scripts/Route24.asm
M	scripts/Route25.asm
M	scripts/Route2TradeHouse.asm
M	scripts/Route5Gate.asm
M	scripts/Route6.asm
M	scripts/Route7.asm
M	scripts/Route8Gate.asm
M	scripts/Route9.asm
M	scripts/SSAnne2F.asm
M	scripts/SSAnne2FRooms.asm
A	scripts/SSAnne2FRooms_2.asm
M	scripts/SSAnneCaptainsRoom.asm
M	scripts/SafariZoneGate.asm
A	scripts/SafariZoneGate_2.asm
M	scripts/SaffronGym.asm
M	scripts/SaffronPokecenter.asm
M	scripts/SeafoamIslandsB4F.asm
A	scripts/SevaultCanyon.asm
A	scripts/SevenIsland.asm
A	scripts/SeviiMart.asm
A	scripts/SeviiPokecenter.asm
M	scripts/SilphCo11F.asm
A	scripts/SilphCo11F_2.asm
M	scripts/SilphCo7F.asm
A	scripts/SixIsland.asm
A	scripts/SummerBeachHouse.asm
A	scripts/SummerBeachHouse_2.asm
A	scripts/TanobyRuins.asm
A	scripts/ThreeIsland.asm
M	scripts/TradeCenter.asm
A	scripts/TwoIsland.asm
A	scripts/TwoIslandHouse.asm
M	scripts/UndergroundPathRoute5.asm
M	scripts/VermilionCity.asm
A	scripts/VermilionCity_2.asm
M	scripts/VermilionDock.asm
M	scripts/VermilionPokecenter.asm
M	scripts/VermilionTradeHouse.asm
M	scripts/VictoryRoad1F.asm
M	scripts/VictoryRoad2F.asm
M	scripts/VictoryRoad3F.asm
M	scripts/ViridianCity.asm
A	scripts/ViridianCity_2.asm
M	scripts/ViridianForest.asm
M	scripts/ViridianForestSouthGate.asm
A	scripts/ViridianForest_2.asm
M	scripts/ViridianMart.asm
M	scripts/ViridianPokecenter.asm
M	scripts/ViridianSchoolHouse.asm
A	scripts/ViridianSchoolHouse_2.asm
A	scripts/WaterPath.asm
M	text.asm
M	text/AgathasRoom.asm
M	text/BikeShop.asm
M	text/BillsHouse.asm
M	text/BluesHouse.asm
A	text/BondBridge.asm
A	text/CapeBrink.asm
M	text/CeladonCity.asm
M	text/CeladonMansion1F.asm
M	text/CeladonMansion3F.asm
M	text/CeladonMart3F.asm
M	text/CeladonMart4F.asm
M	text/CeladonMartRoof.asm
M	text/CeruleanBadgeHouse.asm
A	text/CeruleanBadgeHouse_2.asm
M	text/CeruleanCity.asm
M	text/CeruleanGym.asm
A	text/CeruleanMelaniesHouse.asm
D	text/CeruleanTradeHouse.asm
M	text/ChampionsRoom.asm
M	text/CinnabarGym.asm
M	text/CinnabarIsland.asm
M	text/CinnabarPokecenter.asm
M	text/CopycatsHouse1F.asm
M	text/Daycare.asm
D	text/Daycare_2.asm
A	text/DottedHole.asm
A	text/FarawayIslandExterior.asm
A	text/FarawayIslandInterior.asm
M	text/FightingDojo.asm
A	text/FiveIsland.asm
A	text/FiveIsleMeadow.asm
A	text/FourIsland.asm
A	text/FourIslandHouse.asm
M	text/FuchsiaCity.asm
M	text/FuchsiaGym.asm
D	text/FuchsiaGym_2.asm
M	text/GameCorner.asm
A	text/GameCorner_2.asm
M	text/HallOfFame.asm
A	text/IcefallCave.asm
A	text/KindleRoad.asm
M	text/LancesRoom.asm
D	text/LoreleisRoom.asm
A	text/LostCave.asm
A	text/MistysRoom.asm
A	text/MtEmberExterior.asm
A	text/MtEmberInterior.asm
M	text/MtMoon1F.asm
M	text/MtMoonB2F.asm
M	text/MtMoonPokecenter.asm
M	text/Museum1F.asm
M	text/Museum2F.asm
M	text/NameRatersHouse.asm
M	text/OaksLab.asm
A	text/OneIsland.asm
A	text/OneIslandPC.asm
M	text/PalletTown.asm
M	text/PewterGym.asm
D	text/PewterGym_2.asm
M	text/PewterMart.asm
M	text/PewterPokecenter.asm
M	text/PokemonFanClub.asm
M	text/PokemonMansion2F.asm
M	text/PokemonTower2F.asm
M	text/PokemonTower7F.asm
M	text/RedsHouse1F.asm
M	text/RockTunnelB1F.asm
D	text/RockTunnelB1F_2.asm
M	text/RocketHideoutB4F.asm
A	text/RocketWarehouse.asm
M	text/Route10.asm
M	text/Route11.asm
D	text/Route11_2.asm
M	text/Route12.asm
M	text/Route12Gate2F.asm
M	text/Route14.asm
M	text/Route16.asm
M	text/Route17.asm
M	text/Route22.asm
M	text/Route24.asm
D	text/Route24_2.asm
M	text/Route25.asm
M	text/Route3.asm
M	text/Route6.asm
M	text/Route8.asm
M	text/Route9.asm
A	text/Route9_2.asm
M	text/SSAnne2F.asm
M	text/SSAnne2FRooms.asm
M	text/SSAnneCaptainsRoom.asm
M	text/SSAnneKitchen.asm
M	text/SafariZoneGate.asm
M	text/SaffronGates.asm
M	text/SaffronGym.asm
A	text/SevaultCanyon.asm
A	text/SevenIsland.asm
A	text/SeviiMart.asm
A	text/SeviiPokecenter.asm
M	text/SilphCo10F.asm
M	text/SilphCo11F.asm
M	text/SilphCo2F.asm
M	text/SilphCo5F.asm
D	text/SilphCo5F_2.asm
M	text/SilphCo6F.asm
M	text/SilphCo7F.asm
A	text/SixIsland.asm
A	text/SummerBeachHouse.asm
A	text/TanobyRuins.asm
A	text/ThreeIsland.asm
A	text/TwoIsland.asm
A	text/TwoIslandHouse.asm
M	text/VermilionCity.asm
M	text/VermilionGym.asm
D	text/VermilionGym_2.asm
M	text/ViridianCity.asm
M	text/ViridianForest.asm
M	text/ViridianForestSouthGate.asm
M	text/ViridianGym.asm
M	text/ViridianMart.asm
M	text/ViridianPokecenter.asm
M	text/ViridianSchoolHouse.asm
A	text/WaterPath.asm
M	text/pokedex_ratings.asm
M	tools/.gitignore
M	tools/Makefile
A	tools/pcm.c
M	tools/pkmncompress.c
D	vc/pokeblue.patch.template
D	vc/pokered.constants.asm
D	vc/pokered.patch.template
R076	vc/pokeblue.constants.asm	vc/pokeyellow.constants.asm
A	vc/pokeyellow.patch.template
```

## 4. Sevii Structural Audit Snapshot

```text
=== 1. NEW/CUSTOM MAPS (constants/map_constants.asm) ===
+++ b/constants/map_constants.asm
+		map_const ONE_ISLAND, 15, 16
+		map_const ONE_ISLAND_PC, 7, 4
+		map_const KINDLE_ROAD, 10, 27
+		map_const MT_EMBER_EXTERIOR, 16, 18
+		map_const MT_EMBER_INTERIOR, 10, 10
+		map_const TWO_ISLAND, 15, 14
+		map_const CAPE_BRINK, 10, 14
+		map_const TWO_ISLAND_HOUSE, 7, 4
+		map_const THREE_ISLAND, 18, 16
+	map_const FARAWAY_ISLAND_INTERIOR,       7,  7 ; $73
+		map_const BOND_BRIDGE, 20, 16
+		map_const FOUR_ISLAND, 15, 16
+	map_const INDIGO_PLATEAU_LOBBY,           5,  5 ; $AE
+	map_const FARAWAY_ISLAND_EXTERIOR,       15, 15 ; $CC
+		map_const ICEFALL_CAVE, 12, 12
+		map_const FOUR_ISLAND_HOUSE, 7, 4
+		map_const FIVE_ISLAND, 15, 16
+		map_const FIVE_ISLE_MEADOW, 18, 18
+		map_const LOST_CAVE, 10, 10
+	map_const COLOSSEUM,                     10,  4 ; $F0
+		map_const ROCKET_WAREHOUSE, 10, 10
+		map_const SIX_ISLAND, 15, 16
+		map_const WATER_PATH, 14, 22
+		map_const DOTTED_HOLE, 10, 10
+	map_const MISTYS_ROOM,                  5,  6 ; $F5
+	map_const SEVEN_ISLAND, 15, 16
+	map_const SEVAULT_CANYON, 14, 24
+	map_const TANOBY_RUINS, 10, 10
+	map_const SEVII_POKECENTER, 7, 4
+	map_const SEVII_MART, 4, 4

=== 2. TILESETS (constants/tileset_constants.asm & gfx/tilesets) ===
+++ b/constants/tileset_constants.asm
+	const POKECENTER_NETCAFE ; 25
M	data/tilesets/bookshelf_tile_ids.asm
M	data/tilesets/collision_tile_ids.asm
M	data/tilesets/tileset_headers.asm
M	data/tilesets/warp_tile_ids.asm
A	gfx/tilesets/beach_house.2bpp
A	gfx/tilesets/cavern.2bpp
A	gfx/tilesets/cemetery.2bpp
A	gfx/tilesets/club.2bpp
A	gfx/tilesets/facility.2bpp
A	gfx/tilesets/flower/flower1.2bpp
A	gfx/tilesets/flower/flower2.2bpp
A	gfx/tilesets/flower/flower3.2bpp
A	gfx/tilesets/forest.2bpp
A	gfx/tilesets/gate.2bpp
A	gfx/tilesets/gym.2bpp
A	gfx/tilesets/house.2bpp
A	gfx/tilesets/interior.2bpp
A	gfx/tilesets/lab.2bpp
A	gfx/tilesets/lobby.2bpp
A	gfx/tilesets/mansion.2bpp
A	gfx/tilesets/overworld.2bpp
A	gfx/tilesets/plateau.2bpp
A	gfx/tilesets/pokecenter.2bpp
A	gfx/tilesets/pokecenter_netcafe.2bpp
A	gfx/tilesets/pokecenter_netcafe.png
A	gfx/tilesets/reds_house.2bpp
A	gfx/tilesets/ship.2bpp
A	gfx/tilesets/ship_port.2bpp
A	gfx/tilesets/underground.2bpp

=== 3. LOCATIONS / TOWN MAP (data/maps/town_map*) ===

=== 4. EVENTS & FLAGS (constants/event_constants.asm) ===
+++ b/constants/event_constants.asm
+	const EVENT_BEAT_LORELEI
+	const EVENT_CLEFAIRY_FAN_BOAST
+	const_skip 39
+	const EVENT_GOT_TM28
+	const EVENT_PASSED_ICEFALLBADGE_CHECK
+	const EVENT_PASSED_VENOMBADGE_CHECK
+	const EVENT_PASSED_MYSTICBADGE_CHECK
+	const EVENT_BEAT_MISTYS_ROOM_TRAINER_0
+	const EVENT_AUTOWALKED_INTO_MISTYS_ROOM
+	const EVENT_SEVII_MET_CELIO
+	const EVENT_SEVII_GAVE_METEORITE
+	const EVENT_SEVII_RESCUED_LOSTELLE
+	const EVENT_SEVII_FOUND_RUBY
+	const EVENT_SEVII_GAVE_RUBY
+	const EVENT_SEVII_BEAT_MOLTRES
+	const EVENT_SEVII_CLEARED_ICEFALL
+	const EVENT_SEVII_RESCUED_SELPHY
+	const EVENT_SEVII_GIDEON_STOLE_SAPPHIRE
+	const EVENT_SEVII_BEAT_ROCKET_WAREHOUSE
+	const EVENT_SEVII_GAVE_SAPPHIRE
+	const EVENT_SEVII_SOLVED_TANOBY
+	const EVENT_GOT_OLD_SEA_MAP
+	const EVENT_CAUGHT_FARAWAY_MEW

=== 5. AUDIO / MUSIC (constants/music_constants.asm & audio/) ===
+++ b/constants/music_constants.asm
+	music_const MUSIC_SURFING_PIKACHU,     Music_SurfingClefairy
+	music_const MUSIC_UNUSED_SONG,         Music_UnusedSong
+; Clefairy PCM cries (see audio/pikachu_cries_pointers.asm)
M	audio/headers/musicheaders4.asm
M	audio/music/surfingpikachu.asm
M	audio/music/unusedsong.asm
M	audio/pikachu_cries.asm
A	audio/pikachu_cries/pikachu_cry_1.pcm
M	audio/pikachu_cries/pikachu_cry_1.wav
A	audio/pikachu_cries/pikachu_cry_10.pcm
M	audio/pikachu_cries/pikachu_cry_10.wav
A	audio/pikachu_cries/pikachu_cry_11.pcm
M	audio/pikachu_cries/pikachu_cry_11.wav
A	audio/pikachu_cries/pikachu_cry_12.pcm
M	audio/pikachu_cries/pikachu_cry_12.wav
A	audio/pikachu_cries/pikachu_cry_13.pcm
M	audio/pikachu_cries/pikachu_cry_13.wav
A	audio/pikachu_cries/pikachu_cry_14.pcm
M	audio/pikachu_cries/pikachu_cry_14.wav
A	audio/pikachu_cries/pikachu_cry_15.pcm
M	audio/pikachu_cries/pikachu_cry_15.wav
A	audio/pikachu_cries/pikachu_cry_16.pcm
M	audio/pikachu_cries/pikachu_cry_16.wav
A	audio/pikachu_cries/pikachu_cry_17.pcm
M	audio/pikachu_cries/pikachu_cry_17.wav
A	audio/pikachu_cries/pikachu_cry_18.pcm
M	audio/pikachu_cries/pikachu_cry_18.wav
A	audio/pikachu_cries/pikachu_cry_19.pcm
M	audio/pikachu_cries/pikachu_cry_19.wav
A	audio/pikachu_cries/pikachu_cry_2.pcm
M	audio/pikachu_cries/pikachu_cry_2.wav
A	audio/pikachu_cries/pikachu_cry_20.pcm
M	audio/pikachu_cries/pikachu_cry_20.wav
A	audio/pikachu_cries/pikachu_cry_21.pcm
M	audio/pikachu_cries/pikachu_cry_21.wav
A	audio/pikachu_cries/pikachu_cry_22.pcm
M	audio/pikachu_cries/pikachu_cry_22.wav
A	audio/pikachu_cries/pikachu_cry_23.pcm
M	audio/pikachu_cries/pikachu_cry_23.wav
A	audio/pikachu_cries/pikachu_cry_24.pcm
M	audio/pikachu_cries/pikachu_cry_24.wav
A	audio/pikachu_cries/pikachu_cry_25.pcm
M	audio/pikachu_cries/pikachu_cry_25.wav
A	audio/pikachu_cries/pikachu_cry_26.pcm
M	audio/pikachu_cries/pikachu_cry_26.wav
A	audio/pikachu_cries/pikachu_cry_27.pcm
M	audio/pikachu_cries/pikachu_cry_27.wav
A	audio/pikachu_cries/pikachu_cry_28.pcm
M	audio/pikachu_cries/pikachu_cry_28.wav
A	audio/pikachu_cries/pikachu_cry_29.pcm
M	audio/pikachu_cries/pikachu_cry_29.wav
A	audio/pikachu_cries/pikachu_cry_3.pcm
M	audio/pikachu_cries/pikachu_cry_3.wav
A	audio/pikachu_cries/pikachu_cry_30.pcm
M	audio/pikachu_cries/pikachu_cry_30.wav
A	audio/pikachu_cries/pikachu_cry_31.pcm
M	audio/pikachu_cries/pikachu_cry_31.wav
A	audio/pikachu_cries/pikachu_cry_32.pcm
M	audio/pikachu_cries/pikachu_cry_32.wav
A	audio/pikachu_cries/pikachu_cry_33.pcm
M	audio/pikachu_cries/pikachu_cry_33.wav
A	audio/pikachu_cries/pikachu_cry_34.pcm
M	audio/pikachu_cries/pikachu_cry_34.wav
A	audio/pikachu_cries/pikachu_cry_35.pcm
M	audio/pikachu_cries/pikachu_cry_35.wav
A	audio/pikachu_cries/pikachu_cry_36.pcm
M	audio/pikachu_cries/pikachu_cry_36.wav
A	audio/pikachu_cries/pikachu_cry_37.pcm
M	audio/pikachu_cries/pikachu_cry_37.wav
A	audio/pikachu_cries/pikachu_cry_38.pcm
M	audio/pikachu_cries/pikachu_cry_38.wav
A	audio/pikachu_cries/pikachu_cry_39.pcm
M	audio/pikachu_cries/pikachu_cry_39.wav
A	audio/pikachu_cries/pikachu_cry_4.pcm
M	audio/pikachu_cries/pikachu_cry_4.wav
A	audio/pikachu_cries/pikachu_cry_40.pcm
M	audio/pikachu_cries/pikachu_cry_40.wav
A	audio/pikachu_cries/pikachu_cry_41.pcm
M	audio/pikachu_cries/pikachu_cry_41.wav
A	audio/pikachu_cries/pikachu_cry_42.pcm
M	audio/pikachu_cries/pikachu_cry_42.wav
A	audio/pikachu_cries/pikachu_cry_5.pcm
M	audio/pikachu_cries/pikachu_cry_5.wav
A	audio/pikachu_cries/pikachu_cry_6.pcm
M	audio/pikachu_cries/pikachu_cry_6.wav
A	audio/pikachu_cries/pikachu_cry_7.pcm
M	audio/pikachu_cries/pikachu_cry_7.wav
A	audio/pikachu_cries/pikachu_cry_8.pcm
M	audio/pikachu_cries/pikachu_cry_8.wav
A	audio/pikachu_cries/pikachu_cry_9.pcm
M	audio/pikachu_cries/pikachu_cry_9.wav
M	audio/pikachu_cries_pointers.asm
M	audio/pikachu_pcm.asm
M	audio/play_battle_music.asm

=== 6. TRAINERS (constants/trainer_constants.asm & data/trainers/) ===
+++ b/constants/trainer_constants.asm
+	trainer_const OFFICER		 ; $0D
+	trainer_const BLUE           ; $30
+	trainer_const GREEN          ; $31
+	trainer_const RED            ; $32
+	trainer_const CISSY          ; $33
+	trainer_const DANNY          ; $34
+	trainer_const RUDY           ; $35
+	trainer_const LUANA          ; $36
+	trainer_const DRAKE          ; $37
M	data/trainers/ai_pointers.asm
M	data/trainers/encounter_types.asm
M	data/trainers/move_choices.asm
M	data/trainers/name_pointers.asm
M	data/trainers/names.asm
M	data/trainers/parties.asm
M	data/trainers/pic_pointers_money.asm
M	data/trainers/special_moves.asm
```
