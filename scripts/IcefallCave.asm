IcefallCave_Script:
	jp EnableAutoTextBoxDrawing

IcefallCave_TextPointers:
	def_text_pointers
	dw_const IcefallCaveDannyText, TEXT_ICEFALL_CAVE_DANNY
	dw_const SeviiIcefallCaveTrainer1Text, TEXT_ICEFALL_CAVE_OBJ_2
	dw_const IcefallCaveSnowboardText, TEXT_ICEFALL_CAVE_SNOWBOARD

IcefallCaveTrainerHeaders:
	def_trainers 7
DannyTrainerHeader:
	trainer EVENT_BEAT_ORANGE_DANNY, 0, IcefallCaveDannyBattleText, IcefallCaveDannyEndBattleText, IcefallCaveDannyAfterBattleText
SeviiIcefallCaveTrainer1Header:
	trainer EVENT_BEAT_SEVII_ICEFALL_CAVE, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

IcefallCaveDannyText:
	text_asm
	CheckEvent EVENT_ORANGE_MINIGAME_DANNY
	jr z, .snowboardFirst
	ld hl, DannyTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd
.snowboardFirst
	ld hl, .DannySnowboardFirstText
	call PrintText
	jp TextScriptEnd

.DannySnowboardFirstText:
	text_far _IcefallCaveDannySnowboardFirstText
	text_end

IcefallCaveDannyBattleText:
	text_far _IcefallCaveDannyBattleText
	text_end

IcefallCaveDannyEndBattleText:
	text_far _IcefallCaveDannyEndBattleText
	text_end

IcefallCaveDannyAfterBattleText:
	text_far _IcefallCaveDannyAfterBattleText
	text_end

IcefallCaveT2:
	text_far _IcefallCaveText2
	text_end

IcefallCaveSnowboardText:
	text_asm
	ld hl, .SnowboardSlopeText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .done
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	farcall OrangeCrewMinigame_Danny
.done
	jp TextScriptEnd

.SnowboardSlopeText:
	text_far _IcefallCaveSnowboardSlopeText
	text_end

SeviiIcefallCaveTrainer1Text:
	text_asm
	ld hl, SeviiIcefallCaveTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd
