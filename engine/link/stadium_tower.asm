SECTION "Stadium Tower Engine", ROMX

StadiumCupRoundCounts::
	db 0  ; unused
	db 8  ; 1: Cleffa Cup
	db 8  ; 2: Petit Cup
	db 8  ; 3: Poke Cup
	db 13 ; 4: Gym Leader Castle
	db 8  ; 5: Prime Cup

StadiumCupBPRewards::
	db 0  ; unused
	db 10 ; 1: Cleffa Cup
	db 15 ; 2: Petit Cup
	db 25 ; 3: Poke Cup
	db 40 ; 4: Gym Leader Castle
	db 30 ; 5: Prime Cup

StadiumCupTrophyBits::
	db 0
	db %00000001 ; Cleffa Cup
	db %00000010 ; Petit Cup
	db %00000100 ; Poke Cup
	db %00001000 ; Gym Leader Castle
	db %00010000 ; Prime Cup

PrepareStadiumBattle::
	call GetStadiumEntryPtr
	ld a, [hli]
	ld b, a
	ld de, wTrainerName
.copyName
	ld a, [hli]
	ld [de], a
	inc de
	cp '@'
	jr nz, .copyName
	ld de, wOverworldMap
.copyParty
	ld a, [hli]
	ld [de], a
	inc de
	and a
	jr nz, .copyParty
	ld a, b
	ret

GetStadiumEntryPtr:
	ld a, [wChosenColosseum2Cup]
	cp 5
	jr nz, .notPrimeBoss
	ld a, [wStadiumRound]
	cp 7
	jp nz, .standardLookup
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .primeRed
	cp PLAYER_YELLOW
	jr z, .primeCyan
	cp PLAYER_CYAN
	jr z, .primeYellow
	ld hl, PrimeBossGreen
	ret
.primeRed
	ld hl, PrimeBossRed
	ret
.primeCyan
	ld hl, PrimeBossCyan
	ret
.primeYellow
	ld hl, PrimeBossYellow
	ret
.notPrimeBoss
	cp 4
	jr z, .standardLookup
	ld a, [wStadiumRound]
	cp 7
	jp nz, .standardLookup
	; Cups 1..3 Round 7 Boss: Magenta -> Cyan -> Blue, with active rival in highest slot (Cup 3)
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .greenRivalLadder
	cp PLAYER_YELLOW
	jr z, .cyanRivalLadder
	cp PLAYER_CYAN
	jr z, .yellowRivalLadder
	; Red -> Rival is Blue: Cup 1 Magenta, Cup 2 Cyan, Cup 3 Blue
	ld a, [wChosenColosseum2Cup]
	cp 1
	jr z, .bossMagenta18
	cp 2
	jr z, .bossCyan28
	ld hl, PokeBossBlue
	ret
.greenRivalLadder
	; Green -> Rival is Magenta (Daisy): Cup 1 Cyan, Cup 2 Blue, Cup 3 Magenta
	ld a, [wChosenColosseum2Cup]
	cp 1
	jr z, .bossCyan18
	cp 2
	jr z, .bossBlue28
	ld hl, PokeBossMagenta
	ret
.cyanRivalLadder
	; Yellow -> Rival is Cyan (Trace): Cup 1 Magenta, Cup 2 Blue, Cup 3 Cyan
	ld a, [wChosenColosseum2Cup]
	cp 1
	jr z, .bossMagenta18
	cp 2
	jr z, .bossBlue28
	ld hl, PokeBossCyan
	ret
.yellowRivalLadder
	; Cyan -> Rival is Yellow (Trace): Cup 1 Magenta, Cup 2 Blue, Cup 3 Yellow
	ld a, [wChosenColosseum2Cup]
	cp 1
	jr z, .bossMagenta18
	cp 2
	jr z, .bossBlue28
	ld hl, PokeBossYellow
	ret
.bossMagenta18
	ld hl, CleffaBossMagenta
	ret
.bossCyan18
	ld hl, CleffaBossCyan
	ret
.bossCyan28
	ld hl, PetitBossCyan
	ret
.bossBlue28
	ld hl, PetitBossBlue
	ret
.standardLookup
	ld a, [wChosenColosseum2Cup]
	dec a
	add a
	ld c, a
	ld b, 0
	ld hl, StadiumCupPointerTable
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wStadiumRound]
	add a
	ld c, a
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

SetGymLeaderCastleLevel::
	ld hl, wPartyMon1Level
	ld bc, PARTYMON_STRUCT_LENGTH
	ld a, [wPartyCount]
	ld d, a
	ld e, 50
.loop
	ld a, [hl]
	cp e
	jr c, .next
	ld e, a
.next
	add hl, bc
	dec d
	jr nz, .loop
	ld a, e
	ld [wCurEnemyLevel], a
	ret

AwardStadiumCupVictory::
	ld a, [wChosenColosseum2Cup]
	ld c, a
	ld b, 0
	ld hl, StadiumCupBPRewards
	add hl, bc
	ld e, [hl]
	ld d, 0
	ld hl, wBattlePoints
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, de
	ld de, 9999
	ld a, h
	cp HIGH(9999)
	jr c, .storeBP
	jr nz, .capBP
	ld a, l
	cp LOW(9999)
	jr c, .storeBP
.capBP
	ld hl, 9999
.storeBP
	ld a, l
	ld [wBattlePoints], a
	ld a, h
	ld [wBattlePoints + 1], a

	ld a, [wChosenColosseum2Cup]
	ld c, a
	ld b, 0
	ld hl, StadiumCupTrophyBits
	add hl, bc
	ld a, [wStadiumCupsWon]
	or [hl]
	ld [wStadiumCupsWon], a
	cp %00011111
	jr nz, .notAllCups
	ld b, CHAMPION_CUP
	call IsItemInBag
	jr nz, .notAllCups
	lb bc, CHAMPION_CUP, 1
	call GiveItem
	scf
	ret
.notAllCups
	and a
	ret

StadiumCupPointerTable:
	dw CleffaCupTrainers
	dw PetitCupTrainers
	dw PokeCupTrainers
	dw GymLeaderCastleTrainers
	dw PrimeCupTrainers

PokeCupTrainers:
	dw PokeT1, PokeT2, PokeT3, PokeT4, PokeT5, PokeT6, PokeT7, PokeBossGreen
PokeT1:
	db BUG_CATCHER, "BUG CATCHER@"
	db $FF, 51, BUTTERFREE, 51, BEEDRILL, 51, SCYTHER, 0
PokeT2:
	db SAILOR, "SAILOR@"
	db $FF, 51, POLIWRATH, 51, TENTACRUEL, 51, MACHAMP, 0
PokeT3:
	db ROCKER, "ROCKER@"
	db $FF, 51, ELECTRODE, 52, ELECTABUZZ, 51, MAGNETON, 0
PokeT4:
	db BEAUTY, "BEAUTY@"
	db $FF, 52, WIGGLYTUFF, 51, PERSIAN, 51, VILEPLUME, 0
PokeT5:
	db PSYCHIC_TR, "PSYCHIC@"
	db $FF, 52, HYPNO, 51, MR_MIME, 51, SLOWBRO, 0
PokeT6:
	db TAMER, "TAMER@"
	db $FF, 52, TAUROS, 51, KANGASKHAN, 51, NIDOKING, 0
PokeT7:
	db COOLTRAINER_M, "ACE TRAINER@"
	db $FF, 52, STARMIE, 52, JOLTEON, 51, ARCANINE, 0
PokeBossGreen:
	db GREEN, "GREEN@"
	db $FF, 53, BLASTOISE, 51, CLEFABLE, 51, JOLTEON, 0
PokeBossBlue:
	db BLUE, "BLUE@"
	db $FF, 53, PIDGEOT, 52, ALAKAZAM, 53, JOLTEON, 0
PokeBossCyan:
	db RIVAL2, "CYAN@"
	db $FF, 53, CLEFABLE, 52, VILEPLUME, 53, VAPOREON, 0
PokeBossMagenta:
	db MAGENTA, "MAGENTA@"
	db $FF, 53, RAICHU, 52, MAROWAK, 53, FLAREON, 0
PokeBossYellow:
	db RIVAL2, "YELLOW@"
	db $FF, 53, CLEFABLE, 52, VILEPLUME, 53, VAPOREON, 0
CleffaBossMagenta:
	db MAGENTA, "MAGENTA@"
	db $FF, 18, PIKACHU, 16, CUBONE, 16, ODDISH, 0
PetitBossCyan:
	db RIVAL2, "CYAN@"
	db $FF, 28, CLEFAIRY, 27, GLOOM, 27, EEVEE, 0
PrimeBossGreen:
	db GREEN, "GREEN@"
	db $FF, 100, BLASTOISE, 100, CLEFABLE, 100, MEWTWO, 0
PrimeBossYellow:
	db GREEN, "YELLOW@"
	db $FF, 100, BUTTERFREE, 100, CLEFABLE, 100, ZAPDOS, 0
PrimeBossCyan:
	db ORANGE, "CYAN@"
	db $FF, 100, RAICHU, 100, VAPOREON, 100, ARTICUNO, 0

CleffaCupTrainers:
	dw CleffaT1, CleffaT2, CleffaT3, CleffaT4, CleffaT5, CleffaT6, CleffaT7, CleffaBossCyan
CleffaT1:
	db YOUNGSTER, "YOUNGSTER@"
	db $FF, 16, RATTATA, 16, SPEAROW, 16, SANDSHREW, 0
CleffaT2:
	db LASS, "LASS@"
	db $FF, 16, PIDGEY, 16, NIDORAN_F, 16, ODDISH, 0
CleffaT3:
	db FISHER, "FISHERMAN@"
	db $FF, 16, GOLDEEN, 16, POLIWAG, 16, HORSEA, 0
CleffaT4:
	db SUPER_NERD, "SUPER NERD@"
	db $FF, 16, VOLTORB, 16, KOFFING, 16, GRIMER, 0
CleffaT5:
	db HIKER, "HIKER@"
	db $FF, 17, GEODUDE, 16, MACHOP, 16, ONIX, 0
CleffaT6:
	db JR_TRAINER_F, "PICNICKER@"
	db $FF, 17, JIGGLYPUFF, 16, VULPIX, 16, BELLSPROUT, 0
CleffaT7:
	db JR_TRAINER_M, "CAMPER@"
	db $FF, 17, CHARMANDER, 16, BULBASAUR, 16, SQUIRTLE, 0
CleffaBossCyan:
	db RIVAL2, "CYAN@"
	db $FF, 18, CLEFAIRY, 16, PIKACHU, 16, EEVEE, 0

PetitCupTrainers:
	dw PetitT1, PetitT2, PetitT3, PetitT4, PetitT5, PetitT6, PetitT7, PetitBossBlue
PetitT1:
	db BUG_CATCHER, "BUG CATCHER@"
	db $FF, 26, CATERPIE, 26, WEEDLE, 27, PARAS, 0
PetitT2:
	db LASS, "LASS@"
	db $FF, 26, MEOWTH, 26, PSYDUCK, 27, CLEFAIRY, 0
PetitT3:
	db BLACKBELT, "KARATE KING@"
	db $FF, 27, MANKEY, 26, MACHOP, 26, CUBONE, 0
PetitT4:
	db CHANNELER, "CHANNELER@"
	db $FF, 27, GASTLY, 26, DROWZEE, 26, ABRA, 0
PetitT5:
	db BURGLAR, "BURGLAR@"
	db $FF, 27, GROWLITHE, 26, VULPIX, 26, PONYTA, 0
PetitT6:
	db ENGINEER, "ENGINEER@"
	db $FF, 27, MAGNEMITE, 26, PIKACHU, 26, VOLTORB, 0
PetitT7:
	db COOLTRAINER_F, "COOLTRAINER@"
	db $FF, 27, DRATINI, 26, EEVEE, 26, OMANYTE, 0
PetitBossBlue:
	db BLUE, "BLUE@"
	db $FF, 28, BULBASAUR, 26, CHARMANDER, 26, SQUIRTLE, 0

PrimeCupTrainers:
	dw PrimeT1, PrimeT2, PrimeT3, PrimeT4, PrimeT5, PrimeT6, PrimeT7, PrimeBossRed
PrimeT1:
	db GENTLEMAN, "GENTLEMAN@"
	db $FF, 70, PERSIAN, 70, ARCANINE, 70, NINETALES, 0
PrimeT2:
	db SCIENTIST, "SCIENTIST@"
	db $FF, 75, PORYGON, 75, ELECTRODE, 75, MUK, 0
PrimeT3:
	db JUGGLER, "JUGGLER@"
	db $FF, 78, ALAKAZAM, 78, MR_MIME, 78, HYPNO, 0
PrimeT4:
	db BIRD_KEEPER, "BIRD KEEPER@"
	db $FF, 80, ARTICUNO, 80, ZAPDOS, 80, MOLTRES, 0
PrimeT5:
	db AGATHA, "AGATHA@"
	db $FF, 85, GENGAR, 85, MAROWAK, 85, VILEPLUME, 0
PrimeT6:
	db LANCE, "LANCE@"
	db $FF, 90, DRAGONITE, 90, GYARADOS, 90, AERODACTYL, 0
PrimeT7:
	db OFFICER, "OFFICER@"
	db $FF, 95, ARCANINE, 95, BLASTOISE, 95, VENUSAUR, 0
PrimeBossRed:
	db RED, "RED@"
	db $FF, 100, CHARIZARD, 100, PIKACHU, 100, MEWTWO, 0

GymLeaderCastleTrainers:
	dw CastleBrock, CastleLorelei, CastleSurge, CastleErika
	dw CastleKoga, CastleSabrina, CastleBlaine, CastleGiovanni
	dw CastleMisty, CastleBruno, CastleAgatha, CastleLance, CastleProfOak

CastleBrock:
	db BROCK, "BROCK@"
	db $FF, 50, GOLEM, 50, ONIX, 50, KABUTOPS, 50, OMASTAR, 50, STARMIE, 0
CastleLorelei:
	db LORELEI, "LORELEI@"
	db $FF, 50, DEWGONG, 50, CLEFABLE, 50, SLOWBRO, 50, LAPRAS, 50, ARTICUNO, 0
CastleSurge:
	db LT_SURGE, "LT.SURGE@"
	db $FF, 50, RAICHU, 50, ELECTABUZZ, 50, MAGNETON, 50, ZAPDOS, 50, ARBOK, 0
CastleErika:
	db ERIKA, "ERIKA@"
	db $FF, 50, VENUSAUR, 50, VICTREEBEL, 50, TANGELA, 50, EXEGGUTOR, 50, GLOOM, 0
CastleKoga:
	db KOGA, "KOGA@"
	db $FF, 50, LICKITUNG, 50, VENOMOTH, 50, GOLBAT, 50, MUK, 50, TENTACRUEL, 0
CastleSabrina:
	db SABRINA, "SABRINA@"
	db $FF, 50, ALAKAZAM, 50, MR_MIME, 50, HYPNO, 50, KADABRA, 50, BUTTERFREE, 0
CastleBlaine:
	db BLAINE, "BLAINE@"
	db $FF, 50, ARCANINE, 50, MAGMAR, 50, NINETALES, 50, ELECTRODE, 50, RAPIDASH, 0
CastleGiovanni:
	db GIOVANNI, "GIOVANNI@"
	db $FF, 50, PERSIAN, 50, DUGTRIO, 50, NIDOQUEEN, 50, NIDOKING, 50, RHYDON, 0
CastleMisty:
	db MISTY, "MISTY@"
	db $FF, 50, SEADRA, 50, GOLDUCK, 50, BLASTOISE, 50, VAPOREON, 50, POLIWRATH, 0
CastleBruno:
	db BRUNO, "BRUNO@"
	db $FF, 50, SANDSLASH, 50, HITMONCHAN, 50, HITMONLEE, 50, MACHAMP, 50, KANGASKHAN, 0
CastleAgatha:
	db AGATHA, "AGATHA@"
	db $FF, 50, PARASECT, 50, VILEPLUME, 50, WEEZING, 50, MAROWAK, 50, GENGAR, 0
CastleLance:
	db LANCE, "LANCE@"
	db $FF, 50, AERODACTYL, 50, GYARADOS, 50, CHARIZARD, 50, PORYGON, 50, DRAGONITE, 0
CastleProfOak:
	db PROF_OAK, "PROF.OAK@"
	db $FF, 50, TAUROS, 50, EXEGGUTOR, 50, ARCANINE, 50, BLASTOISE, 50, VENUSAUR, 50, CHARIZARD, 0

CheckDigitalLeaguePostBattle::
	ld a, [wIsInBattle]
	and a
	ret z
	call EnableAutoTextBoxDrawing
	ld a, [wIsInBattle]
	cp $ff
	jr z, .lostStadiumMatch
	cp TRAINER_BATTLE
	ret nz
	xor a
	ld [wIsInBattle], a
	predef HealParty
	ld a, [wStadiumRound]
	inc a
	ld [wStadiumRound], a
	ld b, a
	ld a, [wChosenColosseum2Cup]
	ld c, a
	ld a, b
	ld b, 0
	ld hl, StadiumCupRoundCounts
	add hl, bc
	cp [hl]
	jr z, .wonEntireCup
	ld hl, StadiumAdvanceRoundText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jp z, RunColosseumOpponent
	ld hl, StadiumQuitCupText
	call PrintText
	jp ExitStadiumArena

.wonEntireCup
	call AwardStadiumCupVictory
	jr c, .gotChampionsCup
	ld hl, StadiumCupVictoryText
	call PrintText
	jp ExitStadiumArena

.gotChampionsCup
	ld hl, StadiumGrandChampionText
	call PrintText
	jp ExitStadiumArena

.lostStadiumMatch
	xor a
	ld [wIsInBattle], a
	predef HealParty
	ld hl, StadiumEliminatedText
	call PrintText
	jp ExitStadiumArena

RunColosseumScript::
	ret

RunColosseumOpponent::
	call EnableAutoTextBoxDrawing
	ld a, [wChosenColosseum2Cup]
	and a
	jr nz, .startMatch
	ld hl, DigitalLeagueBootText
	call PrintText
	callfar Colosseum2Menu
	jr nc, .cupSelected
	xor a
	ld [wChosenColosseum2Cup], a
	ld hl, DigitalLeagueShutdownText
	call PrintText
	ret
.cupSelected
	xor a
	ld [wStadiumRound], a
	ld a, [wColosseumRentalActive]
	and a
	jr z, .usePlayerParty
	call SetupColosseumRentalParty
	ld hl, RentalTeamAssignedText
	call PrintText
.usePlayerParty
	predef HealParty
.startMatch
	ld hl, StadiumChallengeStartText
	call PrintText
	call PrepareStadiumBattle
	add OPP_ID_OFFSET
	ld [wCurOpponent], a
	ld a, 1
	ld [wTrainerNo], a
	ld hl, wStatusFlags3
	set BIT_TALKED_TO_TRAINER, [hl]
	set BIT_PRINT_END_BATTLE_TEXT, [hl]
	ld hl, StadiumRoundWinText
	ld de, StadiumRoundLossText
	jp SaveEndBattleTextPointers

ExitStadiumArena::
	ld a, [wColosseumRentalActive]
	and a
	jr z, .noRentalRestore
	call RestorePlayerPartyFromSRAM
	xor a
	ld [wColosseumRentalActive], a
.noRentalRestore
	xor a
	ld [wChosenColosseum2Cup], a
	ld [wStadiumRound], a
	ret

DigitalLeagueBootText:
	text "Accessed LINK PC."
	para "Accessed Digital"
	line "Colosseum System."
	prompt

DigitalLeagueShutdownText:
	text "Logged off the"
	line "DIGITAL LEAGUE."
	done

RunTradeCenterScript::
	call EnableAutoTextBoxDrawing
	ld hl, wStatusFlags3
	bit BIT_INIT_TRADE_CENTER_FACING, [hl]
	set BIT_INIT_TRADE_CENTER_FACING, [hl]
	ret nz
	ld hl, wSprite01StateData2MapY
	ld a, 8
	ld [hli], a
	ld a, 10
	ld [hl], a
	ld a, SPRITE_FACING_LEFT
	ld [wSprite01StateData1FacingDirection], a
	ret

RunPrizeExchangeMenu::
	ld hl, PrizeExchangeIntroText
	call PrintText
	xor a
	ld [wMenuWatchMovingOutOfBounds], a ; reuse as current prize page (0 or 1)
.menuLoop
	call BuildUnlockedPrizeList
	hlcoord 0, 0
	lb bc, 14, 18
	call TextBoxBorder
	call DrawCurrentPrizePage
	call UpdateSprites
	ld hl, wTopMenuItemY
	ld a, 1
	ld [hli], a ; wTopMenuItemY
	ld a, 1
	ld [hli], a ; wTopMenuItemX
	xor a
	ld [hli], a ; wCurrentMenuItem
	inc hl
	ld a, [wOverworldMap + 99] ; temp count of items on current page (excl. EXIT)
	ld [hli], a ; wMaxMenuItem
	ld a, PAD_A | PAD_B
	ld [hli], a ; wMenuWatchedKeys
	xor a
	ld [hl], a ; wLastMenuItem
	call HandleMenuInput
	bit B_PAD_B, a
	jp nz, .exitRoom
	ld a, [wOverworldMap + 99]
	ld b, a
	ld a, [wCurrentMenuItem]
	cp b
	jp z, .exitRoom
	; Check if user selected NEXT PAGE when total unlocked > 6
	ld c, a
	ld a, [wMenuWatchMovingOutOfBounds]
	and a
	jr nz, .page1Pick
	ld a, [wOverworldMap + 98] ; total unlocked count
	cp 7
	jr c, .resolveEntry
	ld a, c
	cp 5
	jr nz, .resolveEntry
	ld a, 1
	ld [wMenuWatchMovingOutOfBounds], a
	jp .menuLoop
.page1Pick
	; On page 1, slot 5 is PREV PAGE if reached
	ld a, [wOverworldMap + 98]
	sub 5
	cp c
	jr nz, .page1Offset
	xor a
	ld [wMenuWatchMovingOutOfBounds], a
	jp .menuLoop
.page1Offset
	ld a, c
	add 5
	ld c, a
.resolveEntry
	; Look up c-th unlocked prize entry ID in wOverworldMap + 100
	ld b, 0
	ld hl, wOverworldMap + 100
	add hl, bc
	ld a, [hl] ; master prize ID
	ld c, a
	ld b, 0
	ld hl, MasterPrizeTable
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld d, a ; item ID (or $FF for PORYGON)
	ld e, [hl] ; cost in LT
	push de
	ld hl, wBattlePoints
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, h
	and a
	jr nz, .canAfford
	ld a, l
	cp e
	jr nc, .canAfford
	pop de
	ld hl, NotEnoughBPText
	call PrintText
	jp .menuLoop

.canAfford
	pop de
	push de
	ld a, d
	cp $ff
	jr z, .givePorygon
	ld b, d
	ld c, 1
	call GiveItem
	jr nc, .bagFull
	jr .deductTokens

.givePorygon
	ld b, PORYGON
	ld c, 26
	call GivePokemon
	jr nc, .boxFull

.deductTokens
	pop de
	ld d, 0
	ld hl, wBattlePoints
	ld a, [hl]
	sub e
	ld [hli], a
	ld a, [hl]
	sbc d
	ld [hl], a
	ld a, SFX_GET_ITEM_1
	call PlaySoundWaitForCurrent
	ld hl, RedeemedPrizeText
	call PrintText
	jp .menuLoop

.bagFull
	pop de
	ld hl, PrizeBagFullText
	call PrintText
	jp .menuLoop

.boxFull
	pop de
	ld hl, PrizeBoxFullText
	call PrintText
	jp .menuLoop

.exitRoom
	xor a
	ld [wMenuWatchMovingOutOfBounds], a
	ret

; Builds unlocked master prize IDs into wOverworldMap + 100, count in wOverworldMap + 98 (temp scratch only; wait - DO NOT touch wOverworldMap + 98!)
BuildUnlockedPrizeList:
	ld hl, wOverworldMap + 100
	xor a
	ld b, a ; count
	; Tier 0 (0+ badges): LINK CABLE (0), MOON STONE (1), RARE CANDY (2)
	ld [hli], a
	inc b
	ld a, 1
	ld [hli], a
	inc b
	ld a, 2
	ld [hli], a
	inc b
	; Count earned badges in wObtainedBadges
	push hl
	push bc
	ld a, [wObtainedBadges]
	ld c, 0
	ld b, 8
.badgeLoop
	rrca
	jr nc, .noBadge
	inc c
.noBadge
	dec b
	jr nz, .badgeLoop
	ld a, c
	pop bc
	pop hl
	ld d, a ; d = badge count
	; Tier 1 (3+ badges): PP UP (3), MAX ELIXER (4), PORYGON (5)
	cp 3
	jr c, .checkFossils
	ld a, 3
	ld [hli], a
	inc b
	ld a, 4
	ld [hli], a
	inc b
	ld a, 5
	ld [hli], a
	inc b
.checkFossils
	; Fossils unlock ONLY once player obtained their first Mt. Moon fossil (Helix OR Dome)
	push hl
	push bc
	push de
	CheckEvent EVENT_GOT_HELIX_FOSSIL
	jr nz, .hasFirstFossil
	CheckEvent EVENT_GOT_DOME_FOSSIL
	jr z, .noFossilsYet
.hasFirstFossil
	pop de
	pop bc
	pop hl
	ld a, 6 ; HELIX FOSSIL
	ld [hli], a
	inc b
	ld a, 7 ; DOME FOSSIL
	ld [hli], a
	inc b
	jr .checkLateTier
.noFossilsYet
	pop de
	pop bc
	pop hl
.checkLateTier
	; Tier 2 (5+ badges): OLD AMBER (8), EXP.ALL (9)
	ld a, d
	cp 5
	jr c, .doneList
	ld a, 8
	ld [hli], a
	inc b
	ld a, 9
	ld [hli], a
	inc b
.doneList
	ld a, b
	ld [wOverworldMap + 98], a
	ret

DrawCurrentPrizePage:
	hlcoord 2, 1
	ld [wBuffer], a ; save
	ld a, l
	ld [wBuffer + 1], a
	ld a, h
	ld [wBuffer + 2], a
	ld a, [wMenuWatchMovingOutOfBounds]
	and a
	jr nz, .drawPage1
	; Page 0: up to 6 items if total <= 6, or 5 items + NEXT PAGE if total >= 7
	ld a, [wOverworldMap + 98]
	cp 7
	jr c, .allOnPage0
	ld b, 5
	ld c, 0
	call .drawSlice
	ld de, NextPagePrizeText
	call .printRow
	ld de, ExitPrizeText
	call .printRow
	ld a, 6
	ld [wOverworldMap + 99], a
	ret
.allOnPage0
	ld b, a
	ld c, 0
	call .drawSlice
	ld de, ExitPrizeText
	call .printRow
	ld a, [wOverworldMap + 98]
	ld [wOverworldMap + 99], a
	ret
.drawPage1
	ld a, [wOverworldMap + 98]
	sub 5
	ld b, a
	ld c, 5
	call .drawSlice
	ld de, PrevPagePrizeText
	call .printRow
	ld de, ExitPrizeText
	call .printRow
	ld a, [wOverworldMap + 98]
	sub 4
	ld [wOverworldMap + 99], a
	ret

.drawSlice
	push bc
	ld b, 0
	ld hl, wOverworldMap + 100
	add hl, bc
	pop bc
.sliceLoop
	ld a, [hli]
	push hl
	push bc
	ld c, a
	ld b, 0
	ld hl, MasterPrizeLabelPointers
	add hl, bc
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	call .printRow
	pop bc
	pop hl
	dec b
	jr nz, .sliceLoop
	ret

.printRow
	ld a, [wBuffer + 1]
	ld l, a
	ld a, [wBuffer + 2]
	ld h, a
	push hl
	call PlaceString
	pop hl
	ld bc, SCREEN_WIDTH * 2
	add hl, bc
	ld a, l
	ld [wBuffer + 1], a
	ld a, h
	ld [wBuffer + 2], a
	ret

StadiumChallengeStartText:
	text "Linking..."
	line "Link Established"
	cont "with Opponent!"
	done

StadiumRoundWinText:
	text "What an exciting"
	line "Stadium match!"
	prompt

StadiumRoundLossText:
	text "Your opponent"
	line "takes the match!"
	prompt

StadiumAdvanceRoundText:
	text "Victory! Your team"
	line "was healed."
	para "Continue to the"
	line "next battle?"
	done

StadiumQuitCupText:
	text "Exited the DIGITAL"
	line "COLOSSEUM cup."
	done

StadiumCupVictoryText:
	text "Congratulations!"
	line "You are the new"
	cont "Cup Champion!"
	para "You earned Link"
	line "Tokens (LT)!"
	done

StadiumGrandChampionText:
	text "Incredible! You"
	line "conquered every"
	cont "Stadium League!"
	para "<PLAYER> received"
	line "the CHAMPION CUP!"
	done

StadiumEliminatedText:
	text "You were defeated"
	line "in the Stadium!"
	cont "Try again soon!"
	done

MasterPrizeTable:
	db LINK_CABLE,    5
	db MOON_STONE,    8
	db RARE_CANDY,   10
	db PP_UP,        12
	db MAX_ELIXER,   15
	db $ff,          25 ; PORYGON
	db HELIX_FOSSIL, 15
	db DOME_FOSSIL,  15
	db OLD_AMBER,    18
	db EXP_ALL,      30

MasterPrizeLabelPointers:
	dw PrizeLabel0
	dw PrizeLabel1
	dw PrizeLabel2
	dw PrizeLabel3
	dw PrizeLabel4
	dw PrizeLabel5
	dw PrizeLabel6
	dw PrizeLabel7
	dw PrizeLabel8
	dw PrizeLabel9

PrizeLabel0: db "LINK CABLE   5LT@"
PrizeLabel1: db "MOON STONE   8LT@"
PrizeLabel2: db "RARE CANDY  10LT@"
PrizeLabel3: db "PP UP       12LT@"
PrizeLabel4: db "MAX ELIXER  15LT@"
PrizeLabel5: db "PORYGON     25LT@"
PrizeLabel6: db "HELIXFOSSIL 15LT@"
PrizeLabel7: db "DOME FOSSIL 15LT@"
PrizeLabel8: db "OLD AMBER   18LT@"
PrizeLabel9: db "EXP.ALL     30LT@"
NextPagePrizeText: db "NEXT PAGE@"
PrevPagePrizeText: db "PREV PAGE@"
ExitPrizeText:     db "EXIT@"

PrizeExchangeIntroText:
	text "Welcome to the"
	line "TOKEN EXCHANGE!"
	para "You have @"
	text_decimal wBattlePoints, 2, 4
	text " LT."
	line "Pick a prize!"
	prompt

NotEnoughBPText:
	text "You don't have"
	line "enough LT!"
	prompt

RedeemedPrizeText:
	text "Exchanged LT for"
	line "your prize!"
	prompt

PrizeBagFullText:
	text "Your bag is full!"
	prompt

PrizeBoxFullText:
	text "Party and #MON"
	line "BOX are full!"
	prompt

PrizeExitText:
	text "Returning to the"
	line "lobby!"
	done

BackupPlayerPartyToSRAM:
	call OpenSRAM
	ld hl, wPartyDataStart
	ld de, sColosseumPartyBackup
	ld bc, wPartyDataEnd - wPartyDataStart
	call CopyData
	jp CloseSRAM

RestorePlayerPartyFromSRAM:
	call OpenSRAM
	ld hl, sColosseumPartyBackup
	ld de, wPartyDataStart
	ld bc, wPartyDataEnd - wPartyDataStart
	call CopyData
	jp CloseSRAM

SetupColosseumRentalParty:
	call BackupPlayerPartyToSRAM
	xor a
	ld [wPartyCount], a
	dec a
	ld [wPartySpecies], a
	ld a, $10
	ld [wMonDataLocation], a
	ld a, [wChosenColosseum2Cup]
	dec a
	add a
	ld c, a
	ld b, 0
	ld hl, RentalCupPoolTable
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call Random
	and %00000011
	add a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [hli]
	ld [wCurEnemyLevel], a
	ld d, 3
	ld bc, wPartyMon1Moves
.addLoop
	push de
	push bc
	ld a, [hli]
	ld [wCurPartySpecies], a
	push hl
	call AddPartyMon
	pop hl
	pop bc
	ld e, 4
.moveLoop
	ld a, [hli]
	ld [bc], a
	inc bc
	dec e
	jr nz, .moveLoop
	push hl
	ld hl, PARTYMON_STRUCT_LENGTH - 4
	add hl, bc
	ld b, h
	ld c, l
	pop hl
	pop de
	dec d
	jr nz, .addLoop
	xor a
	ld [wMonDataLocation], a
	ret

RentalTeamAssignedText:
	text "A RENTAL TEAM was"
	line "assigned for the"
	cont "tournament!"
	prompt

RentalCupPoolTable:
	dw CleffaCupRentals
	dw PetitCupRentals
	dw PokeCupRentals
	dw CastleRentals
	dw PrimeCupRentals

; Each team: db level, followed by 3x (db species, move1, move2, move3, move4)
PokeCupRentals:
	dw PokeRental1, PokeRental2, PokeRental3, PokeRental4
PokeRental1:
	db 50
	db CHARIZARD, FLAMETHROWER, HYPER_BEAM, EARTHQUAKE, FLY
	db LAPRAS, SURF, ICE_BEAM, THUNDERBOLT, BODY_SLAM
	db JOLTEON, THUNDERBOLT, PIN_MISSILE, DOUBLE_KICK, THUNDER_WAVE
PokeRental2:
	db 50
	db VENUSAUR, RAZOR_LEAF, THUNDERBOLT, SLEEP_POWDER, LEECH_SEED
	db STARMIE, ROCK_SLIDE, SURF, PSYCHIC_M, RECOVER
	db ARCANINE, FLAMETHROWER, PSYCHIC_M, BODY_SLAM, DIG
PokeRental3:
	db 50
	db BLASTOISE, SURF, ROCK_SLIDE, ICE_BEAM, EARTHQUAKE
	db EXEGGUTOR, PSYCHIC_M, MEGA_DRAIN, SLEEP_POWDER, EXPLOSION
	db ELECTABUZZ, THUNDERBOLT, PIN_MISSILE, ICE_PUNCH, PSYCHIC_M
PokeRental4:
	db 50
	db GENGAR, NIGHT_SHADE, PSYCHIC_M, THUNDERBOLT, HYPNOSIS
	db SNORLAX, BODY_SLAM, EARTHQUAKE, SURF, REST
	db AERODACTYL, ROCK_SLIDE, HYPER_BEAM, FLY, SUPERSONIC

CleffaCupRentals:
	dw CleffaRental1, CleffaRental2, CleffaRental3, CleffaRental4
CleffaRental1:
	db 15
	db CLEFAIRY, AURORA_BEAM, POUND, SING, METRONOME
	db PIKACHU, THUNDERSHOCK, QUICK_ATTACK, THUNDER_WAVE, GROWL
	db BULBASAUR, VINE_WHIP, THUNDERSHOCK, LEECH_SEED, SLEEP_POWDER
CleffaRental2:
	db 15
	db CHARMANDER, EMBER, SCRATCH, LEER, RAGE
	db POLIWAG, BUBBLE, HYPNOSIS, WATER_GUN, DOUBLESLAP
	db ODDISH, ABSORB, POISONPOWDER, STUN_SPORE, ACID
CleffaRental3:
	db 15
	db SQUIRTLE, BUBBLE, WATER_GUN, BITE, WITHDRAW
	db GROWLITHE, EMBER, BITE, ROAR, LEER
	db BELLSPROUT, VINE_WHIP, WRAP, SLEEP_POWDER, ACID
CleffaRental4:
	db 15
	db EEVEE, TACKLE, SAND_ATTACK, QUICK_ATTACK, TAIL_WHIP
	db GEODUDE, ROCK_THROW, TACKLE, DEFENSE_CURL, MEGA_PUNCH
	db PIDGEY, GUST, QUICK_ATTACK, SAND_ATTACK, WING_ATTACK

PetitCupRentals:
	dw PetitRental1, PetitRental2, PetitRental3, PetitRental4
PetitRental1:
	db 25
	db GASTLY, NIGHT_SHADE, HYPNOSIS, CONFUSE_RAY, THUNDERBOLT
	db CUBONE, BONEMERANG, HEADBUTT, LEER, BONE_CLUB
	db CLEFAIRY, ICE_PUNCH, BODY_SLAM, SING, METRONOME
PetitRental2:
	db 25
	db ABRA, PSYCHIC_M, THUNDER_WAVE, SEISMIC_TOSS, RECOVER
	db MANKEY, KARATE_CHOP, LOW_KICK, SEISMIC_TOSS, DIG
	db PSYDUCK, WATER_GUN, CONFUSION, DISABLE, SCRATCH
PetitRental3:
	db 25
	db DRATINI, SLAM, THUNDER_WAVE, DRAGON_RAGE, SURF
	db VOLTORB, THUNDERBOLT, SONICBOOM, SCREECH, SELFDESTRUCT
	db VULPIX, FLAMETHROWER, AURORA_BEAM, CONFUSE_RAY, QUICK_ATTACK
PetitRental4:
	db 25
	db OMANYTE, ROCK_THROW, AURORA_BEAM, BITE, WITHDRAW
	db MEOWTH, SLASH, BITE, PAY_DAY, SCREECH
	db KOFFING, SLUDGE, SMOKESCREEN, TACKLE, SELFDESTRUCT

PrimeCupRentals:
	dw PrimeRental1, PrimeRental2, PrimeRental3, PrimeRental4
PrimeRental1:
	db 100
	db MEWTWO, PSYCHIC_M, ICE_BEAM, THUNDERBOLT, RECOVER
	db DRAGONITE, HYPER_BEAM, BLIZZARD, THUNDER_WAVE, SURF
	db ZAPDOS, THUNDERBOLT, DRILL_PECK, THUNDER_WAVE, AGILITY
PrimeRental2:
	db 100
	db TAUROS, SUBMISSION, BODY_SLAM, EARTHQUAKE, HYPER_BEAM
	db STARMIE, ROCK_SLIDE, SURF, PSYCHIC_M, BLIZZARD
	db ALAKAZAM, PSYCHIC_M, THUNDER_WAVE, SEISMIC_TOSS, RECOVER
PrimeRental3:
	db 100
	db ARTICUNO, BLIZZARD, ICE_BEAM, HYPER_BEAM, AGILITY
	db MOLTRES, FIRE_BLAST, FLAMETHROWER, HYPER_BEAM, AGILITY
	db SNORLAX, BODY_SLAM, EARTHQUAKE, SELFDESTRUCT, REST
PrimeRental4:
	db 100
	db GYARADOS, THUNDERBOLT, HYPER_BEAM, HYDRO_PUMP, BODY_SLAM
	db GENGAR, NIGHT_SHADE, PSYCHIC_M, THUNDERBOLT, HYPNOSIS
	db EXEGGUTOR, PSYCHIC_M, MEGA_DRAIN, SLEEP_POWDER, EXPLOSION

CastleRentals:
	dw CastleRental1, CastleRental2, CastleRental3, CastleRental4
CastleRental1:
	db 50
	db CHARIZARD, FLAMETHROWER, HYPER_BEAM, EARTHQUAKE, FLY
	db LAPRAS, SURF, ICE_BEAM, THUNDERBOLT, BODY_SLAM
	db JOLTEON, THUNDERBOLT, PIN_MISSILE, DOUBLE_KICK, THUNDER_WAVE
	db GENGAR, NIGHT_SHADE, PSYCHIC_M, THUNDERBOLT, HYPNOSIS
	db SNORLAX, BODY_SLAM, EARTHQUAKE, SURF, REST
CastleRental2:
	db 50
	db VENUSAUR, RAZOR_LEAF, THUNDERBOLT, SLEEP_POWDER, LEECH_SEED
	db STARMIE, ROCK_SLIDE, SURF, PSYCHIC_M, RECOVER
	db ARCANINE, FLAMETHROWER, PSYCHIC_M, BODY_SLAM, DIG
	db KANGASKHAN, SUBMISSION, BODY_SLAM, EARTHQUAKE, ROCK_SLIDE
	db CLOYSTER, ROCK_SLIDE, NIGHT_SHADE, ICE_BEAM, SURF
CastleRental3:
	db 50
	db BLASTOISE, SURF, ROCK_SLIDE, ICE_BEAM, EARTHQUAKE
	db EXEGGUTOR, PSYCHIC_M, MEGA_DRAIN, SLEEP_POWDER, EXPLOSION
	db ELECTABUZZ, THUNDERBOLT, PIN_MISSILE, ICE_PUNCH, PSYCHIC_M
	db MAROWAK, EARTHQUAKE, NIGHT_SHADE, ROCK_SLIDE, BODY_SLAM
	db CLEFABLE, ICE_BEAM, BLIZZARD, THUNDERBOLT, SING
CastleRental4:
	db 50
	db AERODACTYL, ROCK_SLIDE, HYPER_BEAM, FLY, SUPERSONIC
	db TAUROS, SUBMISSION, BODY_SLAM, EARTHQUAKE, BLIZZARD
	db ALAKAZAM, PSYCHIC_M, THUNDER_WAVE, SEISMIC_TOSS, RECOVER
	db NINETALES, FLAMETHROWER, ICE_BEAM, CONFUSE_RAY, QUICK_ATTACK
	db GYARADOS, THUNDERBOLT, HYPER_BEAM, HYDRO_PUMP, BODY_SLAM
