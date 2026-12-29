_IsPlayerTalkingToClefairy::
	ld a, [wPlayerIsTalkingToClefairy]
	and a
	ret z
	ldh a, [hSpriteIndex]
	cp CLEFAIRY_SPRITE_INDEX
	ret nz
	call InitializeClefairyTextID
	xor a
	ldh [hSpriteIndex], a
	ld [wPlayerIsTalkingToClefairy], a
	ret

InitializeClefairyTextID::
	ld a, TEXT_CLEFAIRY_ANIM ; display
	ldh [hTextID], a
	xor a
	ld [wPlayerMovingDirection], a
	ld a, $1
	ld [wAutoTextBoxDrawingControl], a
	call DisplayTextID
	xor a
	ld [wAutoTextBoxDrawingControl], a
	ret

DoStarterClefairyEmotions:
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
.loop
	ld a, [de]
	inc de
	cp $ff
	jr z, .done
	ld c, a
	ld b, 0
	ld hl, StarterClefairyEmotionsJumptable
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call JumpToAddress
	jr .loop

.done
	ret

StarterClefairyEmotionsJumptable:
	dw StarterClefairyEmotionCommand_nop ; 0
	dw StarterClefairyEmotionCommand_text ; 1
	dw StarterClefairyEmotionCommand_pcm ; 2
	dw StarterClefairyEmotionCommand_emote ; 3
	dw StarterClefairyEmotionCommand_movement ; 4
	dw StarterClefairyEmotionCommand_pikapic ; 5
	dw StarterClefairyEmotionCommand_subcmd ; 6
	dw StarterClefairyEmotionCommand_delay ; 7
	dw StarterClefairyEmotionCommand_nop2 ; 8
	dw StarterClefairyEmotionCommand_9 ; 9
	dw StarterClefairyEmotionCommand_nop3 ; a

StarterClefairyEmotionCommand_nop:
StarterClefairyEmotionCommand_nop3:
	ret

StarterClefairyEmotionCommand_text:
	ld a, [de]
	ld l, a
	inc de
	ld a, [de]
	ld h, a
	inc de
	push de
	call PrintText
	pop de
	ret

StarterClefairyEmotionCommand_pcm:
	ld a, [de]
	inc de
	push de
	ld e, a
	nop
	call PlayPikachuSoundClip_
	pop de
	ret

PlayPikachuSoundClip_:
	cp $ff
	ret z
	callfar PlayPikachuSoundClip
	ret

StarterClefairyEmotionCommand_emote:
	ld a, [wUpdateSpritesEnabled]
	push af
	ld a, $ff
	ld [wUpdateSpritesEnabled], a
	ld a, [de]
	inc de
	push de
	call ShowClefairyEmoteBubble
	pop de
	pop af
	ld [wUpdateSpritesEnabled], a
	ret

ShowClefairyEmoteBubble:
	ld [wWhichEmotionBubble], a
	ld a, CLEFAIRY_SPRITE_INDEX
	ld [wEmotionBubbleSpriteIndex], a
	predef EmotionBubble
	ret

StarterClefairyEmotionCommand_movement:
	ld a, [de]
	inc de
	ld l, a
	ld a, [de]
	inc de
	ld h, a
	push de
	ld b, BANK(DoStarterClefairyEmotions)
	call ApplyClefairyMovementData_
	pop de
	ret

StarterClefairyEmotionCommand_delay:
	ld a, [de]
	inc de
	push de
	ld c, a
	call DelayFrames
	pop de
	ret

StarterClefairyEmotionCommand_subcmd:
	ld a, [de]
	inc de
	push de
	ld e, a
	ld d, 0
	ld hl, .Subcommands
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call JumpToAddress
	pop de
	ret

.Subcommands:
	dw LoadClefairySpriteIntoVRAM
	dw LoadFontTilePatterns
	dw Clefairy_LoadCurrentMapViewUpdateSpritesAndDelay3
	dw WaitForTextScrollButtonPress
	dw ClefairyPewterPokecenterCheck
	dw ClefairyFanClubCheck
	dw ClefairyBillsHouseCheck

StarterClefairyEmotionCommand_nop2:
IF DEF(_DEBUG)
	push hl
	ld hl, wStatusFlags6
	bit BIT_DEBUG_MODE, [hl]
	pop hl
	ret z
	push de
	ld d, a
	ld a, [wCurMap]
	cp REDS_HOUSE_2F
	ld a, d
	pop de
	ret nz
	push de
	call Clefairy_LoadCurrentMapViewUpdateSpritesAndDelay3
	call LoadFontTilePatterns
	ld hl, ExpressionText
	call PrintText
	call Clefairy_LoadCurrentMapViewUpdateSpritesAndDelay3
	pop de
	ret

ExpressionText:
	text_far _ExpressionText
	text_end
ELSE
	ret
ENDC

StarterClefairyEmotionCommand_9:
	push de
	call StarterClefairyEmotionCommand_turnawayfromplayer
	call UpdateSprites
	pop de
	ret

StarterClefairyEmotionCommand_turnawayfromplayer:
	ld a, [wSpritePlayerStateData1FacingDirection]
	xor $4
	ld [wSpriteClefairyStateData1FacingDirection], a
	ret

DebugCheckClefairyExpression:
REPT 5
	nop
ENDR
IF DEF(_DEBUG)
	push hl
	ld hl, wStatusFlags6
	bit BIT_DEBUG_MODE, [hl]
	pop hl
	ret z
	push de
	ld d, a
	ld a, [wCurMap]
	cp REDS_HOUSE_2F
	ld a, d
	pop de
	ret nz
	ld a, [wExpressionNumber]
	inc a
	cp (ClefairyEmotion33_id - ClefairyEmotionTable) / 2
	jr c, .valid
	ldpikaemotion a, ClefairyEmotionBlink
.valid
	ld [wExpressionNumber], a
	ret

HallOfFamePCForever:
	callfar HallOfFamePC
	call WaitForTextScrollButtonPress
	jr HallOfFamePCForever
ELSE
	ret
ENDC

PlaySpecificClefairyEmotion:
	ld a, e
	jr LoadClefairyExpression

TalkToClefairy::
	call MapSpecificClefairyExpression
	jr c, LoadClefairyExpression
	call GetPikaPicAnimationScriptIndex
	call DebugCheckClefairyExpression
LoadClefairyExpression:
	ld [wExpressionNumber], a
	ld hl, ClefairyEmotionTable
	call DoStarterClefairyEmotions
	ret

MACRO pikaemotion_def
\1_id::
	dw \1
ENDM

ClefairyEmotionTable::
	pikaemotion_def ClefairyEmotion0
	pikaemotion_def ClefairyEmotionBlink
	pikaemotion_def ClefairyEmotionExcited
	pikaemotion_def ClefairyEmotionEarTwitch
	pikaemotion_def ClefairyEmotionHappy
	pikaemotion_def ClefairyEmotionSad
	pikaemotion_def ClefairyEmotionSideBlink
	pikaemotion_def ClefairyEmotionJump
	pikaemotion_def ClefairyEmotionSmile
	pikaemotion_def ClefairyEmotionBackTurn
	pikaemotion_def ClefairyEmotionJoy
	pikaemotion_def ClefairyEmotionSleep
	pikaemotion_def ClefairyEmotionBored
	pikaemotion_def ClefairyEmotionSide
	pikaemotion_def ClefairyEmotionAngryBolt
	pikaemotion_def ClefairyEmotionFistPump
	pikaemotion_def ClefairyEmotionHeart
	pikaemotion_def ClefairyEmotionMad
	pikaemotion_def ClefairyEmotionWink
	pikaemotion_def ClefairyEmotion2Hearts
	pikaemotion_def ClefairyEmotionLove
	pikaemotion_def ClefairyEmotionBucket ; used a fishing rod
	pikaemotion_def ClefairyEmotionScared
	pikaemotion_def ClefairyEmotionConfused
	pikaemotion_def ClefairyEmotionHeadShake
	pikaemotion_def ClefairyEmotionLightning
	pikaemotion_def ClefairyEmotionWakeUp ; wake up pikachu in pewter pokemon center
	pikaemotion_def ClefairyEmotionSurprised
	pikaemotion_def ClefairyEmotionCry
	pikaemotion_def ClefairyEmotionJoy2
	pikaemotion_def ClefairyEmotionLove2
	pikaemotion_def ClefairyEmotionConfused2
	pikaemotion_def ClefairyEmotionConfused3
	pikaemotion_def ClefairyEmotion33 ; used as table pointer

ClefairyEmotion33:
	db $ff

MapSpecificClefairyExpression:
	ld a, [wCurMap]
	cp POKEMON_FAN_CLUB
	jr nz, .notFanClub
	ld hl, wCLEFAIRYMAPScriptFlags
	bit BIT_CLEFAIRY_MAP_SCRIPT_ACTIVE, [hl]
	ldpikaemotion a, ClefairyEmotionJoy2
	jr z, .play_emotion
	call CheckClefairyFollowingPlayer
	ldpikaemotion a, ClefairyEmotionLove2
	jr nz, .play_emotion
	jr .check_pikachu_status

.notFanClub
	ld a, [wCurMap]
	cp PEWTER_POKECENTER
	jr nz, .notPewterPokecenter
	call CheckClefairyFollowingPlayer
	ldpikaemotion a, ClefairyEmotionWakeUp
	jr nz, .play_emotion
	jr .check_pikachu_status

.notPewterPokecenter
	callfar BillsHouse_CheckClefairyEmotion
	ld a, e
	cp $ff
	jr nz, .play_emotion
	jr .check_pikachu_status ; useless

.check_pikachu_status
	call IsPlayerClefairyAsleepInParty
	ldpikaemotion a, ClefairyEmotionSleep
	jr c, .play_emotion
	callfar CheckClefairyStatusCondition ; same bank
	ldpikaemotion a, ClefairyEmotionCry
	jr c, .play_emotion
	ld a, [wCurMap]
	cp POKEMON_TOWER_1F
	jr c, .notInLavenderTower
	cp POKEMON_TOWER_7F + 1
	ldpikaemotion a, ClefairyEmotionScared
	jr c, .play_emotion
.notInLavenderTower
	ld a, [wClefairyEmotionModifier]
	and a
	jr z, .mood_based_emotion
	dec a
	ld c, a
	ld b, $0
	ld hl, .Emotions
	add hl, bc
	ld a, [hl]
	jr .play_emotion

.mood_based_emotion
	and a
	ret

.play_emotion
	scf
	ret

.Emotions:
	dpikaemotion ClefairyEmotionWink
	dpikaemotion ClefairyEmotionBucket
	dpikaemotion ClefairyEmotionConfused
	dpikaemotion ClefairyEmotionHeadShake
	dpikaemotion ClefairyEmotionLightning

IsPlayerClefairyAsleepInParty:
	xor a
	ld [wWhichPokemon], a
.loop
	ld a, [wWhichPokemon]
	ld c, a
	ld b, 0
	ld hl, wPartySpecies
	add hl, bc
	ld a, [hl]
	cp $ff
	jr z, .done
	ld b, a
	call GetPartnerSpecies
	cp b
	jr nz, .curMonNotStarterClefairy
	callfar IsThisPartyMonStarterClefairy
	jr nc, .curMonNotStarterClefairy
	ld a, [wWhichPokemon]
	ld hl, wPartyMon1Status
	ld bc, wPartyMon2 - wPartyMon1
	call AddNTimes
	ld a, [hl]
	and SLP_MASK
	jr z, .done
	jr .curMonSleepingClefairy

.curMonNotStarterClefairy
	ld a, [wWhichPokemon]
	cp PARTY_LENGTH - 1
	jr z, .done
	inc a
	ld [wWhichPokemon], a
	jr .loop

.curMonSleepingClefairy
	scf
	ret

.done
	and a
	ret

INCLUDE "data/pikachu/pikachu_emotions.asm"

ClefairyWalksToNurseJoy:
	ld a, $40
	ldh [hClefairySpriteVRAMOffset], a
	call LoadClefairySpriteIntoVRAM
	call .GetMovementData
	and a
	jr z, .skip
	call ApplyClefairyMovementData
.skip
	xor a
	ldh [hClefairySpriteVRAMOffset], a
	ret

.GetMovementData:
	ld a, [wSpriteClefairyStateData2MapY]
	ld e, a
	ld a, [wSpriteClefairyStateData2MapX]
	ld d, a
	ld a, [wYCoord]
	add 4
	cp e
	jr z, .pikachu_at_same_y_as_player
	jr nc, .pikachu_above_player
	ld hl, .CLEFMovementData1
	ld a, 1
	ret

.pikachu_above_player
	xor a
	ret

.pikachu_at_same_y_as_player
	ld a, [wXCoord]
	add 4
	cp d
	jr c, .pikachu_to_right_of_player
	ld hl, .CLEFMovementData2
	ld a, 2
	ret

.pikachu_to_right_of_player
	ld hl, .CLEFMovementData3
	ld a, 3
	ret

.CLEFMovementData1:
	db $00 ; init
	db $36 ; look up
	db $2b ; walk up left
	db $34 ; hop up right
	db $3f ; ret

.CLEFMovementData2:
	db $00 ; init
	db $36 ; look up
	db $34 ; hop up right
	db $3f ; ret

.CLEFMovementData3:
	db $00 ; init
	db $36 ; look up
	db $33 ; hop up left
	db $3f ; ret
