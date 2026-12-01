# PokeMagenta Balance & Content Changes

## 1. Pokémon Type, Stat & Level-1 Move Changes

| Status | Pokémon | Vanilla Type(s) & Stats | PokeMagenta Type(s) & Stats | Lv. 1 Moves |
| :--- | :--- | :--- | :--- | :--- |
| Modified | **AERODACTYL** | `db ROCK, FLYING ; type` (db  80, 105,  65, 130,  60) | `db ROCK, DRAGON ; type` (db  80, 105,  65, 130,  60) | `INCBIN "gfx/pokemon/front/aerodactyl.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/aerodactyl.pic", 0, 1 ; sprite dimensions` |
| Modified | **ARBOK** | `db POISON, POISON ; type` (db  60,  85,  69,  80,  65) | `db ELECTRIC, GROUND ; type` (db  60,  85,  69,  80,  65) | `INCBIN "gfx/pokemon/front/arbok.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/arbok.pic", 0, 1 ; sprite dimensions` |
| Modified | **ARCANINE** | `db FIRE, FIRE ; type` (db  90, 110,  80,  95,  80) | `db FIRE, PSYCHIC_TYPE ; type` (db  90, 110,  80,  95,  80) | `INCBIN "gfx/pokemon/front/arcanine.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/arcanine.pic", 0, 1 ; sprite dimensions` |
| Modified | **BEEDRILL** | `db BUG, POISON ; type` (db  65,  80,  40,  75,  45) | `db BUG, NORMAL ; type` (db  65,  80,  40,  75,  45) | `INCBIN "gfx/pokemon/front/beedrill.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/beedrill.pic", 0, 1 ; sprite dimensions` |
| Modified | **BLASTOISE** | `db WATER, WATER ; type` (db  79,  83, 100,  78,  85) | `db WATER, ROCK ; type` (db  79,  83, 100,  78,  85) | `INCBIN "gfx/pokemon/front/blastoise.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/blastoise.pic", 0, 1 ; sprite dimensions` |
| Modified | **BULBASAUR** | `db GRASS, POISON ; type` (db  45,  49,  49,  45,  65) | `db GRASS, ELECTRIC ; type` (db  45,  49,  49,  45,  65) | `INCBIN "gfx/pokemon/front/bulbasaur.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/bulbasaur.pic", 0, 1 ; sprite dimensions` |
| Modified | **BUTTERFREE** | `db BUG, FLYING ; type` (db  60,  45,  50,  70,  80) | `db BUG, PSYCHIC_TYPE ; type` (db  60,  45,  50,  70,  80) | `INCBIN "gfx/pokemon/front/butterfree.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/butterfree.pic", 0, 1 ; sprite dimensions` |
| **NEW** | **CHAMPEON** | — | `db FIGHTING, FIGHTING ; type` (db  130,  110,  60, 60, 65) | `INCBIN "gfx/pokemon/front/champeon.pic", 0, 1 ; sprite dimensions` |
| Modified | **CHARIZARD** | `db FIRE, FLYING ; type` (db  78,  84,  78, 100,  85) | `db FIRE, DRAGON ; type` (db  78,  84,  78, 100,  85) | `INCBIN "gfx/pokemon/front/charizard.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/charizard.pic", 0, 1 ; sprite dimensions` |
| Modified | **CLEFABLE** | `db NORMAL, NORMAL ; type` (db  95,  70,  73,  60,  85) | `db ICE, ICE ; type` (db  100,  75,  75,  60,  85) | `INCBIN "gfx/pokemon/front/clefable.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/clefable.pic", 0, 1 ; sprite dimensions` |
| Modified | **CLEFAIRY** | `db NORMAL, NORMAL ; type` (db  70,  45,  48,  35,  60) | `db ICE, ICE ; type` (db  70,  45,  50,  35,  60) | `INCBIN "gfx/pokemon/front/clefairy.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/clefairy.pic", 0, 1 ; sprite dimensions` |
| Modified | **CLOYSTER** | `db WATER, ICE ; type` (db  50,  95, 180,  70,  85) | `db ROCK, GHOST ; type` (db  50,  95, 180,  70,  85) | `INCBIN "gfx/pokemon/front/cloyster.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/cloyster.pic", 0, 1 ; sprite dimensions` |
| Modified | **DEWGONG** | `db WATER, ICE ; type` (db  90,  70,  80,  70,  95) | `db ICE, NORMAL ; type` (db  90,  70,  80,  70,  95) | `INCBIN "gfx/pokemon/front/dewgong.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/dewgong.pic", 0, 1 ; sprite dimensions` |
| Modified | **DODRIO** | `db NORMAL, FLYING ; type` (db  60, 110,  70, 100,  60) | `db FIGHTING, FLYING ; type` (db  60, 110,  70, 100,  60) | `INCBIN "gfx/pokemon/front/dodrio.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/dodrio.pic", 0, 1 ; sprite dimensions` |
| Modified | **DRAGONITE** | `db DRAGON, FLYING ; type` (db  91, 134,  95,  80, 100) | `db DRAGON, ICE ; type` (db  91, 134,  95,  80, 100) | `INCBIN "gfx/pokemon/front/dragonite.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/dragonite.pic", 0, 1 ; sprite dimensions` |
| Modified | **EKANS** | `db POISON, POISON ; type` (db  35,  60,  44,  55,  40) | `db ELECTRIC, GROUND ; type` (db  35,  60,  44,  55,  40) | `INCBIN "gfx/pokemon/front/ekans.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/ekans.pic", 0, 1 ; sprite dimensions` |
| Modified | **ELECTABUZZ** | `db ELECTRIC, ELECTRIC ; type` (db  65,  83,  57, 105,  85) | `db ELECTRIC, BUG ; type` (db  65,  83,  57, 105,  85) | `INCBIN "gfx/pokemon/front/electabuzz.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/electabuzz.pic", 0, 1 ; sprite dimensions` |
| Modified | **ELECTRODE** | `db ELECTRIC, ELECTRIC ; type` (db  60,  50,  70, 140,  80) | `db ELECTRIC, FIRE ; type` (db  60,  50,  70, 140,  80) | `INCBIN "gfx/pokemon/front/electrode.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/electrode.pic", 0, 1 ; sprite dimensions` |
| Modified | **FARFETCHD** | `db NORMAL, FLYING ; type` (db  52,  65,  55,  60,  58) | `db GROUND, FLYING ; type` (db  52,  65,  55,  60,  58) | `INCBIN "gfx/pokemon/front/farfetchd.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/farfetchd.pic", 0, 1 ; sprite dimensions` |
| Modified | **FEAROW** | `db NORMAL, FLYING ; type` (db  65,  90,  65, 100,  61) | `db FLYING, FLYING ; type` (db  65,  90,  65, 100,  61) | `INCBIN "gfx/pokemon/front/fearow.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/fearow.pic", 0, 1 ; sprite dimensions` |
| Modified | **GASTLY** | `db GHOST, POISON ; type` (db  30,  35,  30,  80, 100) | `db GHOST, GHOST ; type` (db  30,  35,  30,  80, 100) | `INCBIN "gfx/pokemon/front/gastly.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/gastly.pic", 0, 1 ; sprite dimensions` |
| Modified | **GENGAR** | `db GHOST, POISON ; type` (db  60,  65,  60, 110, 130) | `db GHOST, GHOST ; type` (db  60,  65,  60, 110, 130) | `INCBIN "gfx/pokemon/front/gengar.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/gengar.pic", 0, 1 ; sprite dimensions` |
| Modified | **GEODUDE** | `db ROCK, GROUND ; type` (db  40,  80, 100,  20,  30) | `db ROCK, ROCK ; type` (db  40,  80, 100,  20,  30) | `INCBIN "gfx/pokemon/front/geodude.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/geodude.pic", 0, 1 ; sprite dimensions` |
| Modified | **GLOOM** | `db GRASS, POISON ; type` (db  60,  65,  70,  40,  85) | `db GRASS, GHOST ; type` (db  60,  65,  70,  40,  85) | `INCBIN "gfx/pokemon/front/gloom.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/gloom.pic", 0, 1 ; sprite dimensions` |
| Modified | **GOLDUCK** | `db WATER, WATER ; type` (db  80,  82,  78,  85,  80) | `db WATER, GHOST ; type` (db  80,  82,  78,  85,  80) | `INCBIN "gfx/pokemon/front/golduck.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/golduck.pic", 0, 1 ; sprite dimensions` |
| Modified | **GOLEM** | `db ROCK, GROUND ; type` (db  80, 110, 130,  45,  55) | `db ROCK, FIGHTING ; type` (db  80, 110, 130,  45,  55) | `INCBIN "gfx/pokemon/front/golem.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/golem.pic", 0, 1 ; sprite dimensions` |
| Modified | **GRAVELER** | `db ROCK, GROUND ; type` (db  55,  95, 115,  35,  45) | `db ROCK, ROCK ; type` (db  55,  95, 115,  35,  45) | `INCBIN "gfx/pokemon/front/graveler.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/graveler.pic", 0, 1 ; sprite dimensions` |
| Modified | **GYARADOS** | `db WATER, FLYING ; type` (db  95, 125,  79,  81, 100) | `db ELECTRIC, DRAGON ; type` (db  95, 125,  79,  81, 100) | `INCBIN "gfx/pokemon/front/gyarados.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/gyarados.pic", 0, 1 ; sprite dimensions` |
| Modified | **HAUNTER** | `db GHOST, POISON ; type` (db  45,  50,  45,  95, 115) | `db GHOST, GHOST ; type` (db  45,  50,  45,  95, 115) | `INCBIN "gfx/pokemon/front/haunter.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/haunter.pic", 0, 1 ; sprite dimensions` |
| Modified | **HORSEA** | `db WATER, WATER ; type` (db  30,  40,  70,  60,  70) | `db WATER, DRAGON ; type` (db  30,  40,  70,  60,  70) | `INCBIN "gfx/pokemon/front/horsea.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/horsea.pic", 0, 1 ; sprite dimensions` |
| Modified | **HYPNO** | `db PSYCHIC_TYPE, PSYCHIC_TYPE ; type` (db  85,  73,  70,  67, 115) | `db PSYCHIC_TYPE, GHOST ; type` (db  85,  73,  70,  67, 115) | `INCBIN "gfx/pokemon/front/hypno.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/hypno.pic", 0, 1 ; sprite dimensions` |
| Modified | **IVYSAUR** | `db GRASS, POISON ; type` (db  60,  62,  63,  60,  80) | `db GRASS, ELECTRIC ; type` (db  60,  62,  63,  60,  80) | `INCBIN "gfx/pokemon/front/ivysaur.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/ivysaur.pic", 0, 1 ; sprite dimensions` |
| Modified | **JYNX** | `db ICE, PSYCHIC_TYPE ; type` (db  65,  50,  35,  95,  95) | `db ICE, GHOST ; type` (db  65,  50,  35,  95,  95) | `INCBIN "gfx/pokemon/front/jynx.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/jynx.pic", 0, 1 ; sprite dimensions` |
| Modified | **KABUTO** | `db ROCK, WATER ; type` (db  30,  80,  90,  55,  45) | `db ROCK, BUG ; type` (db  30,  80,  90,  55,  45) | `INCBIN "gfx/pokemon/front/kabuto.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/kabuto.pic", 0, 1 ; sprite dimensions` |
| Modified | **KABUTOPS** | `db ROCK, WATER ; type` (db  60, 115, 105,  80,  70) | `db ROCK, BUG ; type` (db  60, 115, 105,  80,  70) | `INCBIN "gfx/pokemon/front/kabutops.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/kabutops.pic", 0, 1 ; sprite dimensions` |
| Modified | **KAKUNA** | `db BUG, POISON ; type` (db  45,  25,  50,  35,  25) | `db BUG, NORMAL ; type` (db  45,  25,  50,  35,  25) | `INCBIN "gfx/pokemon/front/kakuna.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/kakuna.pic", 0, 1 ; sprite dimensions` |
| Modified | **KANGASKHAN** | `db NORMAL, NORMAL ; type` (db 105,  95,  80,  90,  40) | `db NORMAL, FIGHTING ; type` (db 105,  95,  80,  90,  40) | `INCBIN "gfx/pokemon/front/kangaskhan.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/kangaskhan.pic", 0, 1 ; sprite dimensions` |
| Modified | **KINGLER** | `db WATER, WATER ; type` (db  55, 130, 115,  75,  50) | `db ROCK, ROCK ; type` (db  55, 130, 115,  75,  50) | `INCBIN "gfx/pokemon/front/kingler.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/kingler.pic", 0, 1 ; sprite dimensions` |
| Modified | **KRABBY** | `db WATER, WATER ; type` (db  30, 105,  90,  50,  25) | `db ROCK, ROCK ; type` (db  30, 105,  90,  50,  25) | `INCBIN "gfx/pokemon/front/krabby.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/krabby.pic", 0, 1 ; sprite dimensions` |
| Modified | **LICKITUNG** | `db NORMAL, NORMAL ; type` (db  90,  55,  75,  30,  60) | `db NORMAL, POISON ; type` (db  90,  55,  75,  30,  60) | `INCBIN "gfx/pokemon/front/lickitung.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/lickitung.pic", 0, 1 ; sprite dimensions` |
| Modified | **MAGIKARP** | `db WATER, WATER ; type` (db  20,  10,  55,  80,  20) | `db NORMAL, DRAGON ; type` (db  20,  10,  55,  80,  20) | `INCBIN "gfx/pokemon/front/magikarp.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/magikarp.pic", 0, 1 ; sprite dimensions` |
| Modified | **MAGMAR** | `db FIRE, FIRE ; type` (db  65,  95,  57,  93,  85) | `db FIRE, POISON ; type` (db  65,  95,  57,  93,  85) | `INCBIN "gfx/pokemon/front/magmar.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/magmar.pic", 0, 1 ; sprite dimensions` |
| Modified | **MAGNEMITE** | `db ELECTRIC, ELECTRIC ; type` (db  25,  35,  70,  45,  95) | `db ELECTRIC, FLYING ; type` (db  25,  35,  70,  45,  95) | `INCBIN "gfx/pokemon/front/magnemite.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/magnemite.pic", 0, 1 ; sprite dimensions` |
| Modified | **MAGNETON** | `db ELECTRIC, ELECTRIC ; type` (db  50,  60,  95,  70, 120) | `db ELECTRIC, FLYING ; type` (db  50,  60,  95,  70, 120) | `INCBIN "gfx/pokemon/front/magneton.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/magneton.pic", 0, 1 ; sprite dimensions` |
| Modified | **MAROWAK** | `db GROUND, GROUND ; type` (db  60,  80, 110,  45,  50) | `db GROUND, GHOST ; type` (db  60,  80, 110,  45,  50) | `INCBIN "gfx/pokemon/front/marowak.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/marowak.pic", 0, 1 ; sprite dimensions` |
| Modified | **MEOWTH** | `db NORMAL, NORMAL ; type` (db  40,  45,  35,  90,  40) | `db NORMAL, GROUND ; type` (db  40,  45,  35,  90,  40) | `INCBIN "gfx/pokemon/front/meowth.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/meowth.pic", 0, 1 ; sprite dimensions` |
| Modified | **MRMIME** | `db PSYCHIC_TYPE, PSYCHIC_TYPE ; type` (db  40,  45,  65,  90, 100) | `db PSYCHIC_TYPE, NORMAL ; type` (db  40,  45,  65,  90, 100) | `INCBIN "gfx/pokemon/front/mr.mime.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/mr.mime.pic", 0, 1 ; sprite dimensions` |
| Modified | **NIDORANF** | `db POISON, POISON ; type` (db  55,  47,  52,  41,  40) | `db POISON, GROUND ; type` (db  55,  47,  52,  41,  40) | `INCBIN "gfx/pokemon/front/nidoranf.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/nidoranf.pic", 0, 1 ; sprite dimensions` |
| Modified | **NIDORANM** | `db POISON, POISON ; type` (db  46,  57,  40,  50,  40) | `db POISON, GROUND ; type` (db  46,  57,  40,  50,  40) | `INCBIN "gfx/pokemon/front/nidoranm.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/nidoranm.pic", 0, 1 ; sprite dimensions` |
| Modified | **NIDORINA** | `db POISON, POISON ; type` (db  70,  62,  67,  56,  55) | `db POISON, GROUND ; type` (db  70,  62,  67,  56,  55) | `INCBIN "gfx/pokemon/front/nidorina.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/nidorina.pic", 0, 1 ; sprite dimensions` |
| Modified | **NIDORINO** | `db POISON, POISON ; type` (db  61,  72,  57,  65,  55) | `db POISON, GROUND ; type` (db  61,  72,  57,  65,  55) | `INCBIN "gfx/pokemon/front/nidorino.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/nidorino.pic", 0, 1 ; sprite dimensions` |
| Modified | **NINETALES** | `db FIRE, FIRE ; type` (db  73,  76,  75, 100, 100) | `db FIRE, ICE ; type` (db  73,  76,  75, 100, 100) | `INCBIN "gfx/pokemon/front/ninetales.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/ninetales.pic", 0, 1 ; sprite dimensions` |
| Modified | **ODDISH** | `db GRASS, POISON ; type` (db  45,  50,  55,  30,  75) | `db GRASS, GRASS ; type` (db  45,  50,  55,  30,  75) | `INCBIN "gfx/pokemon/front/oddish.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/oddish.pic", 0, 1 ; sprite dimensions` |
| Modified | **PARASECT** | `db BUG, GRASS ; type` (db  60,  95,  80,  30,  80) | `db BUG, GHOST ; type` (db  60,  95,  80,  30,  80) | `INCBIN "gfx/pokemon/front/parasect.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/parasect.pic", 0, 1 ; sprite dimensions` |
| Modified | **PERSIAN** | `db NORMAL, NORMAL ; type` (db  65,  70,  60, 115,  65) | `db NORMAL, GROUND ; type` (db  65,  70,  60, 115,  65) | `INCBIN "gfx/pokemon/front/persian.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/persian.pic", 0, 1 ; sprite dimensions` |
| Modified | **PINSIR** | `db BUG, BUG ; type` (db  65, 125, 100,  85,  55) | `db BUG, FIGHTING ; type` (db  65, 125, 100,  85,  55) | `INCBIN "gfx/pokemon/front/pinsir.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/pinsir.pic", 0, 1 ; sprite dimensions` |
| Modified | **PORYGON** | `db NORMAL, NORMAL ; type` (db  65,  60,  70,  40,  75) | `db DRAGON, NORMAL ; type` (db  65,  60,  70,  40,  75) | `INCBIN "gfx/pokemon/front/porygon.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/porygon.pic", 0, 1 ; sprite dimensions` |
| Modified | **PRIMEAPE** | `db FIGHTING, FIGHTING ; type` (db  65, 105,  60,  95,  60) | `db FIGHTING, GHOST ; type` (db  65, 105,  60,  95,  60) | `INCBIN "gfx/pokemon/front/primeape.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/primeape.pic", 0, 1 ; sprite dimensions` |
| Modified | **PSYDUCK** | `db WATER, WATER ; type` (db  50,  52,  48,  55,  50) | `db WATER, PSYCHIC_TYPE ; type` (db  50,  52,  48,  55,  50) | `INCBIN "gfx/pokemon/front/psyduck.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/psyduck.pic", 0, 1 ; sprite dimensions` |
| Modified | **RHYDON** | `db GROUND, ROCK ; type` (db 105, 130, 120,  40,  45) | `db GROUND, DRAGON ; type` (db 105, 130, 120,  40,  45) | `INCBIN "gfx/pokemon/front/rhydon.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/rhydon.pic", 0, 1 ; sprite dimensions` |
| Modified | **RHYHORN** | `db GROUND, ROCK ; type` (db  80,  85,  95,  25,  30) | `db GROUND, GROUND ; type` (db  80,  85,  95,  25,  30) | `INCBIN "gfx/pokemon/front/rhyhorn.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/rhyhorn.pic", 0, 1 ; sprite dimensions` |
| Modified | **SANDSLASH** | `db GROUND, GROUND ; type` (db  75, 100, 110,  65,  55) | `db GROUND, FIGHTING ; type` (db  75, 100, 110,  65,  55) | `INCBIN "gfx/pokemon/front/sandslash.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/sandslash.pic", 0, 1 ; sprite dimensions` |
| Modified | **SEADRA** | `db WATER, WATER ; type` (db  55,  65,  95,  85,  95) | `db WATER, DRAGON ; type` (db  55,  65,  95,  85,  95) | `INCBIN "gfx/pokemon/front/seadra.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/seadra.pic", 0, 1 ; sprite dimensions` |
| Modified | **SEAKING** | `db WATER, WATER ; type` (db  80,  92,  65,  68,  80) | `db WATER, FLYING ; type` (db  80,  92,  65,  68,  80) | `INCBIN "gfx/pokemon/front/seaking.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/seaking.pic", 0, 1 ; sprite dimensions` |
| Modified | **SEEL** | `db WATER, WATER ; type` (db  65,  45,  55,  45,  70) | `db ICE, NORMAL ; type` (db  65,  45,  55,  45,  70) | `INCBIN "gfx/pokemon/front/seel.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/seel.pic", 0, 1 ; sprite dimensions` |
| Modified | **SLOWBRO** | `db WATER, PSYCHIC_TYPE ; type` (db  95,  75, 110,  30,  80) | `db ICE, PSYCHIC_TYPE ; type` (db  95,  75, 110,  30,  80) | `INCBIN "gfx/pokemon/front/slowbro.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/slowbro.pic", 0, 1 ; sprite dimensions` |
| Modified | **SLOWPOKE** | `db WATER, PSYCHIC_TYPE ; type` (db  90,  65,  65,  15,  40) | `db ICE, PSYCHIC_TYPE ; type` (db  90,  65,  65,  15,  40) | `INCBIN "gfx/pokemon/front/slowpoke.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/slowpoke.pic", 0, 1 ; sprite dimensions` |
| Modified | **SPEAROW** | `db NORMAL, FLYING ; type` (db  40,  60,  30,  70,  31) | `db FLYING, FLYING ; type` (db  40,  60,  30,  70,  31) | `INCBIN "gfx/pokemon/front/spearow.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/spearow.pic", 0, 1 ; sprite dimensions` |
| Modified | **STARMIE** | `db WATER, PSYCHIC_TYPE ; type` (db  60,  75,  85, 115, 100) | `db ROCK, ROCK ; type` (db  60,  75,  85, 115, 100) | `INCBIN "gfx/pokemon/front/starmie.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/starmie.pic", 0, 1 ; sprite dimensions` |
| Modified | **STARYU** | `db WATER, WATER ; type` (db  30,  45,  55,  85,  70) | `db ROCK, PSYCHIC_TYPE ; type` (db  30,  45,  55,  85,  70) | `INCBIN "gfx/pokemon/front/staryu.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/staryu.pic", 0, 1 ; sprite dimensions` |
| Modified | **TANGELA** | `db GRASS, GRASS ; type` (db  65,  55, 115,  60, 100) | `db GRASS, FIGHTING ; type` (db  65,  55, 115,  60, 100) | `INCBIN "gfx/pokemon/front/tangela.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/tangela.pic", 0, 1 ; sprite dimensions` |
| Modified | **TAUROS** | `db NORMAL, NORMAL ; type` (db  75, 100,  95, 110,  70) | `db FIGHTING, NORMAL ; type` (db  75, 100,  95, 110,  70) | `INCBIN "gfx/pokemon/front/tauros.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/tauros.pic", 0, 1 ; sprite dimensions` |
| Modified | **VENUSAUR** | `db GRASS, POISON ; type` (db  80,  82,  83,  80, 100) | `db GRASS, ELECTRIC ; type` (db  80,  82,  83,  80, 100) | `INCBIN "gfx/pokemon/front/venusaur.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/venusaur.pic", 0, 1 ; sprite dimensions` |
| Modified | **VILEPLUME** | `db GRASS, POISON ; type` (db  75,  80,  85,  50, 100) | `db GRASS, GHOST ; type` (db  75,  80,  85,  50, 100) | `INCBIN "gfx/pokemon/front/vileplume.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/vileplume.pic", 0, 1 ; sprite dimensions` |
| Modified | **VOLTORB** | `db ELECTRIC, ELECTRIC ; type` (db  40,  30,  50, 100,  55) | `db ELECTRIC, FIRE ; type` (db  40,  30,  50, 100,  55) | `INCBIN "gfx/pokemon/front/voltorb.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/voltorb.pic", 0, 1 ; sprite dimensions` |
| Modified | **VULPIX** | `db FIRE, FIRE ; type` (db  38,  41,  40,  65,  65) | `db FIRE, ICE ; type` (db  38,  41,  40,  65,  65) | `INCBIN "gfx/pokemon/front/vulpix.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/vulpix.pic", 0, 1 ; sprite dimensions` |
| Modified | **WARTORTLE** | `db WATER, WATER ; type` (db  59,  63,  80,  58,  65) | `db WATER, ROCK ; type` (db  59,  63,  80,  58,  65) | `INCBIN "gfx/pokemon/front/wartortle.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/wartortle.pic", 0, 1 ; sprite dimensions` |
| Modified | **WEEDLE** | `db BUG, POISON ; type` (db  40,  35,  30,  50,  20) | `db BUG, NORMAL ; type` (db  40,  35,  30,  50,  20) | `INCBIN "gfx/pokemon/front/weedle.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/weedle.pic", 0, 1 ; sprite dimensions` |
| Modified | **WEEZING** | `db POISON, POISON ; type` (db  65,  90, 120,  60,  85) | `db POISON, GHOST ; type` (db  65,  90, 120,  60,  85) | `INCBIN "gfx/pokemon/front/weezing.pic", 0, 1 ; sprite dimensions` -> `INCBIN "gfx/pokemon/front/weezing.pic", 0, 1 ; sprite dimensions` |

## 2. Move Changes

| Move | Vanilla (Effect, Power, Type, Acc, PP) | PokeMagenta (Effect, Power, Type, Acc, PP) |
| :--- | :--- | :--- |
| **KARATE_CHOP** | `NO_ADDITIONAL_EFFECT,        50, NORMAL,       100, 25` | `NO_ADDITIONAL_EFFECT,        50, FIGHTING,      100, 25` |
| **COMET_PUNCH** | `TWO_TO_FIVE_ATTACKS_EFFECT,  18, NORMAL,        85, 15` | `TWO_TO_FIVE_ATTACKS_EFFECT,  18, ICE,           85, 15` |
| **MEGA_PUNCH** | `NO_ADDITIONAL_EFFECT,        80, NORMAL,        85, 20` | `NO_ADDITIONAL_EFFECT,        80, FIGHTING,      85, 20` |
| **PAY_DAY** | `PAY_DAY_EFFECT,              40, NORMAL,       100, 20` | `PAY_DAY_EFFECT,              40, GHOST,       100, 20` |
| **SCRATCH** | `NO_ADDITIONAL_EFFECT,        40, NORMAL,       100, 35` | `NO_ADDITIONAL_EFFECT,        40, GROUND,       100, 35` |
| **VICEGRIP** | `NO_ADDITIONAL_EFFECT,        55, NORMAL,       100, 30` | `NO_ADDITIONAL_EFFECT,        55, BUG,          100, 30` |
| **GUILLOTINE** | `OHKO_EFFECT,                  1, NORMAL,        30,  5` | `OHKO_EFFECT,                  1, BUG,           30,  5` |
| **RAZOR_WIND** | `CHARGE_EFFECT,               80, NORMAL,        75, 10` | `CHARGE_EFFECT,               80, FLYING,        75, 10` |
| **SWORDS_DANCE** | `ATTACK_UP2_EFFECT,            0, NORMAL,       100, 30` | `ATTACK_UP2_EFFECT,            0, FIGHTING,       100, 30` |
| **CUT** | `NO_ADDITIONAL_EFFECT,        50, NORMAL,        95, 30` | `NO_ADDITIONAL_EFFECT,        50, BUG,          95, 30` |
| **GUST** | `NO_ADDITIONAL_EFFECT,        40, NORMAL,       100, 35` | `NO_ADDITIONAL_EFFECT,        40, FLYING,       100, 35` |
| **WHIRLWIND** | `SWITCH_AND_TELEPORT_EFFECT,   0, NORMAL,        85, 20` | `SWITCH_AND_TELEPORT_EFFECT,   0, FLYING,        85, 20` |
| **BIND** | `TRAPPING_EFFECT,             15, NORMAL,        75, 20` | `TRAPPING_EFFECT,             15, ROCK,          75, 20` |
| **MEGA_KICK** | `NO_ADDITIONAL_EFFECT,       120, NORMAL,        75,  5` | `NO_ADDITIONAL_EFFECT,       120, FIGHTING,        75,  5` |
| **SAND_ATTACK** | `ACCURACY_DOWN1_EFFECT,        0, NORMAL,       100, 15` | `ACCURACY_DOWN1_EFFECT,        0, GROUND,       100, 15` |
| **HORN_ATTACK** | `NO_ADDITIONAL_EFFECT,        65, NORMAL,       100, 25` | `NO_ADDITIONAL_EFFECT,        65, POISON,       100, 25` |
| **FURY_ATTACK** | `TWO_TO_FIVE_ATTACKS_EFFECT,  15, NORMAL,        85, 20` | `TWO_TO_FIVE_ATTACKS_EFFECT,  15, DRAGON,        85, 20` |
| **HORN_DRILL** | `OHKO_EFFECT,                  1, NORMAL,        30,  5` | `OHKO_EFFECT,                  1, POISON,        30,  5` |
| **BITE** | `FLINCH_SIDE_EFFECT1,         60, NORMAL,       100, 25` | `FLINCH_SIDE_EFFECT1,         60, BUG,          100, 25` |
| **GROWL** | `ATTACK_DOWN1_EFFECT,          0, NORMAL,       100, 40` | `ATTACK_DOWN1_EFFECT,          0, DRAGON,       100, 40` |
| **ROAR** | `SWITCH_AND_TELEPORT_EFFECT,   0, NORMAL,       100, 20` | `SWITCH_AND_TELEPORT_EFFECT,   0, DRAGON,       100, 20` |
| **SING** | `SLEEP_EFFECT,                 0, NORMAL,        55, 15` | `SLEEP_EFFECT,                 0, PSYCHIC_TYPE, 55, 15` |
| **SUPERSONIC** | `CONFUSION_EFFECT,             0, NORMAL,        55, 20` | `CONFUSION_EFFECT,             0, FLYING,        55, 20` |
| **SONICBOOM** | `SPECIAL_DAMAGE_EFFECT,        1, NORMAL,        90, 20` | `SPECIAL_DAMAGE_EFFECT,        1, FLYING,        90, 20` |
| **DISABLE** | `DISABLE_EFFECT,               0, NORMAL,        55, 20` | `DISABLE_EFFECT,               0, PSYCHIC_TYPE,  55, 20` |
| **HYPER_BEAM** | `HYPER_BEAM_EFFECT,          150, NORMAL,        90,  5` | `HYPER_BEAM_EFFECT,          150, DRAGON,        90,  5` |
| **STRENGTH** | `NO_ADDITIONAL_EFFECT,        80, NORMAL,       100, 15` | `NO_ADDITIONAL_EFFECT,        80, FIGHTING,       100, 15` |
| **GROWTH** | `SPECIAL_UP1_EFFECT,           0, NORMAL,       100, 40` | `SPECIAL_UP1_EFFECT,           0, GRASS,       100, 40` |
| **HYPNOSIS** | `SLEEP_EFFECT,                 0, PSYCHIC_TYPE,  60, 20` | `SLEEP_EFFECT,                 0, GHOST,        60, 20` |
| **RAGE** | `RAGE_EFFECT,                 20, NORMAL,       100, 20` | `RAGE_EFFECT,                 20, DRAGON,       100, 20` |
| **MIMIC** | `MIMIC_EFFECT,                 0, NORMAL,       100, 10` | `MIMIC_EFFECT,                 0, BUG,       100, 10` |
| **HARDEN** | `DEFENSE_UP1_EFFECT,           0, NORMAL,       100, 30` | `DEFENSE_UP1_EFFECT,           0, ROCK,       100, 30` |
| **MINIMIZE** | `EVASION_UP1_EFFECT,           0, NORMAL,       100, 20` | `EVASION_UP1_EFFECT,           0, BUG,       100, 20` |
| **SMOKESCREEN** | `ACCURACY_DOWN1_EFFECT,        0, NORMAL,       100, 20` | `ACCURACY_DOWN1_EFFECT,        0, FIRE,       100, 20` |
| **FOCUS_ENERGY** | `FOCUS_ENERGY_EFFECT,          0, NORMAL,       100, 30` | `FOCUS_ENERGY_EFFECT,          0, FIGHTING,       100, 30` |
| **BIDE** | `BIDE_EFFECT,                  0, NORMAL,       100, 10` | `BIDE_EFFECT,                  0, ROCK,       100, 10` |
| **SELFDESTRUCT** | `EXPLODE_EFFECT,             130, NORMAL,       100,  5` | `EXPLODE_EFFECT,             130, DRAGON,       100,  5` |
| **EGG_BOMB** | `NO_ADDITIONAL_EFFECT,       100, NORMAL,        75, 10` | `NO_ADDITIONAL_EFFECT,       100, DRAGON,      75, 10` |
| **SKULL_BASH** | `CHARGE_EFFECT,              100, NORMAL,       100, 15` | `CHARGE_EFFECT,              100, ROCK,         100, 15` |
| **SPIKE_CANNON** | `TWO_TO_FIVE_ATTACKS_EFFECT,  20, NORMAL,       100, 15` | `TWO_TO_FIVE_ATTACKS_EFFECT,  20, ROCK,         100, 15` |
| **SOFTBOILED** | `HEAL_EFFECT,                  0, NORMAL,       100, 10` | `HEAL_EFFECT,                  0, FIRE,       100, 10` |
| **GLARE** | `PARALYZE_EFFECT,              0, NORMAL,        75, 30` | `PARALYZE_EFFECT,              0, DRAGON,        75, 30` |
| **DREAM_EATER** | `DREAM_EATER_EFFECT,         100, PSYCHIC_TYPE, 100, 15` | `DREAM_EATER_EFFECT,         100, GHOST,         100, 15` |
| **BARRAGE** | `TWO_TO_FIVE_ATTACKS_EFFECT,  15, NORMAL,        85, 20` | `TWO_TO_FIVE_ATTACKS_EFFECT,  15, GRASS,        85, 20` |
| **LEECH_LIFE** | `DRAIN_HP_EFFECT,             20, BUG,          100, 15` | `DRAIN_HP_EFFECT,             20, GHOST,          100, 15` |
| **LOVELY_KISS** | `SLEEP_EFFECT,                 0, NORMAL,        75, 10` | `SLEEP_EFFECT,                 0, GHOST,        75, 10` |
| **DIZZY_PUNCH** | `NO_ADDITIONAL_EFFECT,        70, NORMAL,       100, 10` | `NO_ADDITIONAL_EFFECT,        70, FIGHTING,       100, 10` |
| **FLASH** | `ACCURACY_DOWN1_EFFECT,        0, NORMAL,        70, 20` | `ACCURACY_DOWN1_EFFECT,        0, ELECTRIC,        70, 20` |
| **SPLASH** | `SPLASH_EFFECT,                0, NORMAL,       100, 40` | `SPLASH_EFFECT,                0, DRAGON,       100, 40` |
| **CRABHAMMER** | `NO_ADDITIONAL_EFFECT,        90, WATER,         85, 10` | `NO_ADDITIONAL_EFFECT,        90, BUG,         85, 10` |
| **EXPLOSION** | `EXPLODE_EFFECT,             170, NORMAL,       100,  5` | `EXPLODE_EFFECT,             170, FIRE,       100,  5` |
| **FURY_SWIPES** | `TWO_TO_FIVE_ATTACKS_EFFECT,  18, NORMAL,        80, 15` | `TWO_TO_FIVE_ATTACKS_EFFECT,  18, DRAGON,        80, 15` |
| **SHARPEN** | `ATTACK_UP1_EFFECT,            0, NORMAL,       100, 30` | `ATTACK_UP1_EFFECT,            0, BUG,           100, 30` |
| **TRI_ATTACK** | `NO_ADDITIONAL_EFFECT,        80, NORMAL,       100, 10` | `NO_ADDITIONAL_EFFECT,        80, DRAGON,       100, 10` |
| **SLASH** | `NO_ADDITIONAL_EFFECT,        70, NORMAL,       100, 20` | `NO_ADDITIONAL_EFFECT,        70, GROUND,       100, 20` |

## 3. Evolutions & Level-Up Learnset Changes

| Pokémon / Section | Change | Entry |
| :--- | :--- | :--- |
| `General` | Removed | `;    * db EVOLVE_TRADE, min level (1), species` |
| `General` | Removed | `dw MissingNo1FEvosMoves` |
| `General` | Added | `dw ChampeonEvosMoves` |
| `General` | Removed | `dw PikachuEvosMoves` |
| `General` | Added | `dw ClefairyEvosMoves` |
| `General` | Removed | `ClefairyEvosMoves:` |
| `General` | Added | `PikachuEvosMoves:` |
| `General` | Removed | `db 13, SING` |
| `General` | Removed | `db 18, DOUBLESLAP` |
| `General` | Removed | `db 24, MINIMIZE` |
| `General` | Removed | `db 31, METRONOME` |
| `General` | Removed | `db 39, DEFENSE_CURL` |
| `General` | Removed | `db 48, LIGHT_SCREEN` |
| `General` | Added | `db 6, DEFENSE_CURL; TAIL_WHIP` |
| `General` | Added | `db 8, SING ; THUNDER_WAVE` |
| `General` | Added | `db 11, COMET_PUNCH ; QUICK_ATTACK` |
| `General` | Added | `db 15, MINIMIZE ; DOUBLE_TEAM` |
| `General` | Added | `db 26, ICE_BEAM ;THUNDERBOLT` |
| `General` | Added | `db 33, METRONOME ; AGILITY` |
| `General` | Added | `db 41, BLIZZARD ;THUNDER` |
| `General` | Added | `db 50, REFLECT ;LIGHT_SCREEN` |
| `General` | Added | `` |
| `General` | Removed | `MissingNo1FEvosMoves:` |
| `General` | Added | `ChampeonEvosMoves:` |
| `General` | Added | `db 8, COUNTER` |
| `General` | Added | `db 16, DOUBLE_KICK` |
| `General` | Added | `db 23, ROLLING_KICK` |
| `General` | Added | `db 30, DOUBLE_EDGE` |
| `General` | Added | `db 36, SKULL_BASH` |
| `General` | Added | `db 42, GLARE` |
| `General` | Added | `db 47, HI_JUMP_KICK` |
| `General` | Added | `db 52, JUMP_KICK` |
| `General` | Removed | `db EVOLVE_TRADE, 1, ALAKAZAM` |
| `General` | Added | `db EVOLVE_ITEM, LINK_CABLE,1, ALAKAZAM` |
| `General` | Removed | `db EVOLVE_TRADE, 1, GOLEM` |
| `General` | Added | `db EVOLVE_ITEM, LINK_CABLE,1, GOLEM` |
| `General` | Removed | `db EVOLVE_TRADE, 1, MACHAMP` |
| `General` | Added | `db EVOLVE_ITEM, LINK_CABLE,1, MACHAMP` |
| `General` | Removed | `PikachuEvosMoves:` |
| `General` | Added | `ClefairyEvosMoves:` |
| `General` | Added | `db EVOLVE_ITEM, CHAMPION_CUP, 1, CHAMPEON` |
| `General` | Removed | `db EVOLVE_TRADE, 1, GENGAR` |
| `General` | Added | `db EVOLVE_ITEM, LINK_CABLE,1, GENGAR` |

## 4. Trainer Party Changes

| Trainer Class / Context | Change | Party Data |
| :--- | :--- | :--- |
| `General` | Vanilla | `dw UnusedJugglerData` |
| `General` | PokeMagenta | `dw OfficerData` |
| `General` | PokeMagenta | `dw BlueData` |
| `General` | PokeMagenta | `dw GreenData` |
| `General` | PokeMagenta | `dw RedData` |
| `General` | Vanilla | `db 9, DIGLETT, SANDSHREW, 0` |
| `General` | PokeMagenta | `db 9, KRABBY, STARMIE, 0` |
| `General` | Vanilla | `UnusedJugglerData:` |
| `General` | Vanilla | `; none` |
| `General` | PokeMagenta | `OfficerData:` |
| `General` | PokeMagenta | `;   Cerulean gym` |
| `General` | PokeMagenta | `db 16, HORSEA, SHELLDER, 0` |
| `General` | Vanilla | `; Cerulean Gym` |
| `General` | PokeMagenta | `; Formerly Cerulean Gym, now unused` |
| `General` | Vanilla | `db $FF, 18, SPEAROW, 15, SANDSHREW, 15, RATTATA, 17, EEVEE, 0` |
| `General` | PokeMagenta | `db $FF, 18, SPEAROW, 15, SANDSHREW, 15, PIKACHU, 17, EEVEE, 0` |
| `General` | Vanilla | `db $FF, 66, TAUROS, 67, EXEGGUTOR, 68, ARCANINE, 69, BLASTOISE, 70, GYARADOS, 0` |
| `General` | Vanilla | `db $FF, 66, TAUROS, 67, EXEGGUTOR, 68, ARCANINE, 69, VENUSAUR, 70, GYARADOS, 0` |
| `General` | Vanilla | `db $FF, 66, TAUROS, 67, EXEGGUTOR, 68, ARCANINE, 69, CHARIZARD, 70, GYARADOS, 0` |
| `General` | PokeMagenta | `db $FF, 66, TAUROS, 67, VENUSAUR, 68, GYARADOS, 69, BLASTOISE, 70, CHARIZARD, 0` |
| `General` | PokeMagenta | `db $FF, 66, TAUROS, 67, VENUSAUR, 68, GYARADOS, 69, BLASTOISE, 70, CHARIZARD, 0` |
| `General` | PokeMagenta | `db $FF, 66, TAUROS, 67, VENUSAUR, 68, GYARADOS, 69, BLASTOISE, 70, CHARIZARD, 0` |
| `General` | Vanilla | `db $FF, 53, ONIX, 55, HITMONCHAN, 55, HITMONLEE, 56, ONIX, 58, MACHAMP, 0` |
| `General` | PokeMagenta | `db $FF, 53, SANDSLASH, 55, HITMONCHAN, 55, HITMONLEE, 56, KANGASKHAN, 58, MACHAMP, 0` |
| `General` | Vanilla | `db $FF, 18, STARYU, 21, STARMIE, 0` |
| `General` | PokeMagenta | `db $FF, 54, SEADRA, 53, OMASTAR, 54, POLIWRATH, 56, GOLDUCK, 56, BLASTOISE, 0` |
| `General` | PokeMagenta | `` |
| `General` | Vanilla | `db $FF, 28, RAICHU, 0` |
| `General` | PokeMagenta | `db $FF, 21, VOLTORB, 22, ELECTABUZZ, 24, RAICHU, 0` |
| `General` | Vanilla | `db $FF, 44, VENONAT, 46, VENONAT, 48, VENONAT, 50, VENOMOTH, 0` |
| `General` | PokeMagenta | `db $FF, 44, GOLBAT, 46, LICKITUNG, 48, MAGMAR, 50, VENOMOTH, 0` |
| `General` | Vanilla | `db $FF, 48, NINETALES, 50, RAPIDASH, 54, ARCANINE, 0` |
| `General` | PokeMagenta | `db $FF, 46, ELECTRODE, 48, NINETALES, 50, RAPIDASH, 54, ARCANINE, 0` |
| `General` | Vanilla | `db $FF, 50, ABRA, 50, KADABRA, 50, ALAKAZAM, 0` |
| `General` | PokeMagenta | `db $FF, 48, MR_MIME, 50, STARMIE, 50, HYPNO, 50, ALAKAZAM, 0` |
| `General` | Vanilla | `db $FF, 19, SPEAROW, 16, RATTATA, 18, SANDSHREW, 20, EEVEE, 0` |
| `General` | PokeMagenta | `db $FF, 19, SPEAROW, 16, PIKACHU, 18, SANDSHREW, 20, EEVEE, 0` |
| `General` | Vanilla | `db $FF, 25, FEAROW, 23, SHELLDER, 22, VULPIX, 20, SANDSHREW, 25, EEVEE, 0` |
| `General` | Vanilla | `db $FF, 25, FEAROW, 23, MAGNEMITE, 22, SHELLDER, 20, SANDSHREW, 25, EEVEE, 0` |
| `General` | Vanilla | `db $FF, 25, FEAROW, 23, VULPIX, 22, MAGNEMITE, 20, SANDSHREW, 25, EEVEE, 0` |
| `General` | PokeMagenta | `db $FF, 25, FEAROW, 23, GASTLY, 22, VULPIX, 20, SANDSHREW, 25, EEVEE, 0` |
| `General` | PokeMagenta | `db $FF, 25, FEAROW, 23, GASTLY, 22, VULPIX, 20, SANDSHREW, 25, EEVEE, 0` |
| `General` | PokeMagenta | `db $FF, 25, FEAROW, 23, GASTLY, 22, VULPIX, 20, SANDSHREW, 25, EEVEE, 0` |
| `General` | Vanilla | `db $FF, 38, SANDSLASH, 35, NINETALES, 37, CLOYSTER, 35, KADABRA, 40, JOLTEON, 0` |
| `General` | Vanilla | `db $FF, 38, SANDSLASH, 35, CLOYSTER, 37, MAGNETON, 35, KADABRA, 40, FLAREON, 0` |
| `General` | Vanilla | `db $FF, 38, SANDSLASH, 35, MAGNETON, 37, NINETALES, 35, KADABRA, 40, VAPOREON, 0` |
| `General` | PokeMagenta | `db $FF, 38, SANDSLASH, 35, NINETALES, 37, FEAROW, 35, HAUNTER, 40, CHAMPEON, 0` |
| `General` | PokeMagenta | `db $FF, 38, SANDSLASH, 35, NINETALES, 37, FEAROW, 35, HAUNTER, 40, CHAMPEON, 0` |
| `General` | PokeMagenta | `db $FF, 38, SANDSLASH, 35, NINETALES, 37, FEAROW, 35, HAUNTER, 40, CHAMPEON, 0` |
| `General` | Vanilla | `db $FF, 47, SANDSLASH, 45, EXEGGCUTE, 45, NINETALES, 47, CLOYSTER, 50, KADABRA, 53, JOLTEON, 0` |
| `General` | Vanilla | `db $FF, 47, SANDSLASH, 45, EXEGGCUTE, 45, CLOYSTER, 47, MAGNETON, 50, KADABRA, 53, FLAREON, 0` |
| `General` | Vanilla | `db $FF, 47, SANDSLASH, 45, EXEGGCUTE, 45, MAGNETON, 47, NINETALES, 50, KADABRA, 53, VAPOREON, 0` |
| `General` | PokeMagenta | `db $FF, 47, SANDSLASH, 45, RAICHU, 45, NINETALES, 47, FEAROW, 50, HAUNTER, 53, CHAMPEON, 0` |
| `General` | PokeMagenta | `db $FF, 47, SANDSLASH, 45, RAICHU, 45, NINETALES, 47, FEAROW, 50, HAUNTER, 53, CHAMPEON, 0` |
| `General` | PokeMagenta | `db $FF, 47, SANDSLASH, 45, RAICHU, 45, NINETALES, 47, FEAROW, 50, HAUNTER, 53, CHAMPEON, 0` |
| `General` | Vanilla | `db $FF, 61, SANDSLASH, 59, ALAKAZAM, 61, EXEGGUTOR, 61, CLOYSTER, 63, NINETALES, 65, JOLTEON, 0` |
| `General` | Vanilla | `db $FF, 61, SANDSLASH, 59, ALAKAZAM, 61, EXEGGUTOR, 61, MAGNETON, 63, CLOYSTER, 65, FLAREON, 0` |
| `General` | Vanilla | `db $FF, 61, SANDSLASH, 59, ALAKAZAM, 61, EXEGGUTOR, 61, NINETALES, 63, MAGNETON, 65, VAPOREON, 0` |
| `General` | PokeMagenta | `db $FF, 61, SANDSLASH, 59, GENGAR, 61, RAICHU, 61, FEAROW, 63, NINETALES, 65, CHAMPEON, 0` |
| `General` | PokeMagenta | `db $FF, 61, SANDSLASH, 59, GENGAR, 61, RAICHU, 61, FEAROW, 63, NINETALES, 65, CHAMPEON, 0` |
| `General` | PokeMagenta | `db $FF, 61, SANDSLASH, 59, GENGAR, 61, RAICHU, 61, FEAROW, 63, NINETALES, 65, CHAMPEON, 0` |
| `General` | Vanilla | `db $FF, 54, DEWGONG, 53, CLOYSTER, 54, SLOWBRO, 56, JYNX, 56, LAPRAS, 0` |
| `General` | PokeMagenta | `db $FF, 18, SEEL, 21, LAPRAS, 0` |
| `General` | Vanilla | `db 24, GASTLY, 0` |
| `General` | PokeMagenta | `db 24, PARASECT, 0` |
| `General` | Vanilla | `db 22, GASTLY, 0` |
| `General` | PokeMagenta | `db 22, ODDISH, 0` |
| `General` | Vanilla | `db 24, GASTLY, 0` |
| `General` | Vanilla | `db 23, GASTLY, GASTLY, 0` |
| `General` | PokeMagenta | `db 24, GLOOM, 0` |
| `General` | PokeMagenta | `db 23, PSYDUCK, GOLDUCK, 0` |
| `General` | Vanilla | `db 22, GASTLY, 0` |
| `General` | PokeMagenta | `db 22, KOFFING, 0` |
| `General` | Vanilla | `db 23, HAUNTER, 0` |
| `General` | PokeMagenta | `db 23, WEEZING, 0` |
| `General` | Vanilla | `db 24, GASTLY, 0` |
| `General` | PokeMagenta | `db 24, GLOOM, 0` |
| `General` | Vanilla | `db 22, GASTLY, GASTLY, GASTLY, 0` |
| `General` | Vanilla | `db 24, GASTLY, 0` |
| `General` | Vanilla | `db 24, GASTLY, 0` |
| `General` | PokeMagenta | `db 22, SHELLDER, CLOYSTER, 0` |
| `General` | PokeMagenta | `db 24, HYPNO, 0` |
| `General` | PokeMagenta | `db 24, JYNX, 0` |
| `General` | Vanilla | `db 34, GASTLY, HAUNTER, 0` |
| `General` | Vanilla | `db 38, HAUNTER, 0` |
| `General` | Vanilla | `db 33, GASTLY, GASTLY, HAUNTER, 0` |
| `General` | PokeMagenta | `db 34, DROWZEE, HYPNO, 0` |
| `General` | PokeMagenta | `db 38, HYPNO, 0` |
| `General` | PokeMagenta | `db 33, DROWZEE, KADABRA, HYPNO, 0` |
| `General` | Vanilla | `db $FF, 56, GENGAR, 56, GOLBAT, 55, HAUNTER, 58, ARBOK, 60, GENGAR, 0` |
| `General` | PokeMagenta | `db $FF, 56, PARASECT, 56, VILEPLUME, 55, WEEZING, 58, MAROWAK, 60, GENGAR, 0` |
| `General` | Vanilla | `db $FF, 58, GYARADOS, 56, DRAGONAIR, 56, DRAGONAIR, 60, AERODACTYL, 62, DRAGONITE, 0` |
| `General` | PokeMagenta | `db $FF, 56, RHYDON, 58, GYARADOS, 56, CHARIZARD, 56, PORYGON, 60, AERODACTYL, 62, DRAGONITE, 0` |
| `General` | PokeMagenta | `` |
| `General` | PokeMagenta | `BlueData:` |
| `General` | PokeMagenta | `db 50, PIDGEOT, 0` |
| `General` | PokeMagenta | `GreenData:` |
| `General` | PokeMagenta | `db 50, BLASTOISE, 0` |
| `General` | PokeMagenta | `RedData:` |
| `General` | PokeMagenta | `db 50, CHARIZARD, 0` |