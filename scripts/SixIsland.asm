SixIsland_Script:
	jp EnableAutoTextBoxDrawing
SixIsland_TextPointers:
	def_text_pointers
	dw_const SixIslandT1, TEXT_SIX_ISLAND_OBJ_1
	dw_const SixIslandT2, TEXT_SIX_ISLAND_OBJ_2
	dw_const SixIslandT3, TEXT_SIX_ISLAND_OBJ_3
	dw_const SixIslandT4, TEXT_SIX_ISLAND_OBJ_4
	dw_const SeviiSixIslandTrainer1Text, TEXT_SIX_ISLAND_SEVII_TRAINER_1
	dw_const SixIslandSignText, TEXT_SIX_ISLAND_SIGN
SixIslandT1:
	text_asm
	ld hl, _SixIslandText1
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .st
	ld a, VERMILION_CITY
	ld [wDestinationMap], a
	ld hl, wStatusFlags6
	set BIT_FLY_OR_DUNGEON_WARP, [hl]
	set BIT_NO_MENU_BUTTON_SOUND, [hl]
	ld a, SFX_GO_OUTSIDE
	call PlaySound
	call WaitForSoundToFinish
.st
	jp TextScriptEnd
SixIslandT2:
	text_far _SixIslandText2
	text_end
SixIslandT3:
	text_far _WaterPathText1
	text_end
SixIslandT4:
	text_far _WaterPathText2
	text_end
SixIslandSignText:
	text_far _WaterPathSignText
	text_end

SixIslandSeviiTrainerHeaders:
	def_trainers 6
SeviiSixIslandTrainer1Header:
	trainer EVENT_BEAT_SEVII_SIX_ISLAND, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

SeviiSixIslandTrainer1Text:
	text_asm
	ld hl, SeviiSixIslandTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd
