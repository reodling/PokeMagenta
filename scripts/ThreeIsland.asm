ThreeIsland_Script:
	jp EnableAutoTextBoxDrawing
ThreeIsland_TextPointers:
	def_text_pointers
	dw_const ThreeIslandT1, TEXT_THREE_ISLAND_OBJ_1
	dw_const ThreeIslandT2, TEXT_THREE_ISLAND_OBJ_2
	dw_const ThreeIslandT3, TEXT_THREE_ISLAND_OBJ_3
	dw_const ThreeIslandT4, TEXT_THREE_ISLAND_OBJ_4
	dw_const ThreeIslandT5, TEXT_THREE_ISLAND_OBJ_5
	dw_const SeviiThreeIslandTrainer1Text, TEXT_THREE_ISLAND_OBJ_6
	dw_const SeviiThreeIslandTrainer2Text, TEXT_THREE_ISLAND_OBJ_7
	dw_const ThreeIslandT8, TEXT_THREE_ISLAND_OBJ_8
	dw_const ThreeIslandT9, TEXT_THREE_ISLAND_OBJ_9
	dw_const SeviiThreeIslandTrainer3Text, TEXT_THREE_ISLAND_SEVII_TRAINER_1
	dw_const SeviiThreeIslandTrainer4Text, TEXT_THREE_ISLAND_SEVII_TRAINER_2
	dw_const SeviiThreeIslandTrainer5Text, TEXT_THREE_ISLAND_SEVII_TRAINER_3
	dw_const SeviiThreeIslandTrainer6Text, TEXT_THREE_ISLAND_SEVII_TRAINER_4
	dw_const SeviiThreeIslandTrainer7Text, TEXT_THREE_ISLAND_SEVII_TRAINER_5
	dw_const SeviiThreeIslandTrainer8Text, TEXT_THREE_ISLAND_SEVII_TRAINER_6
	dw_const SeviiThreeIslandTrainer9Text, TEXT_THREE_ISLAND_SEVII_TRAINER_7
	dw_const SeviiThreeIslandTrainer10Text, TEXT_THREE_ISLAND_SEVII_TRAINER_8
	dw_const ThreeIslandSignText, TEXT_THREE_ISLAND_SIGN
ThreeIslandT1:
	text_asm
	ld hl, _ThreeIslandText1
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
ThreeIslandT2:
	text_far _ThreeIslandText2
	text_end
ThreeIslandT3:
	text_far _ThreeIslandText3
	text_end
ThreeIslandT4:
	text_far _ThreeIslandText4
	text_end
ThreeIslandT5:
	text_far _ThreeIslandText5
	text_end
ThreeIslandT6:
	text_far _ThreeIslandText6
	text_end
ThreeIslandT7:
	text_far _ThreeIslandText7
	text_end

ThreeIslandT8:
	text_far _BondBridgeText1
	text_end

ThreeIslandT9:
	text_far _BondBridgeText2
	text_end

ThreeIslandSignText:
	text_far _BondBridgeSignText
	text_end



ThreeIslandSeviiTrainerHeaders:
	def_trainers 4
SeviiThreeIslandTrainer1Header:
	trainer EVENT_BEAT_SEVII_THREE_ISLAND_0, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiThreeIslandTrainer2Header:
	trainer EVENT_BEAT_SEVII_THREE_ISLAND_1, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiThreeIslandTrainer3Header:
	trainer EVENT_BEAT_SEVII_THREE_ISLAND_2, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiThreeIslandTrainer4Header:
	trainer EVENT_BEAT_SEVII_THREE_ISLAND_3, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiThreeIslandTrainer5Header:
	trainer EVENT_BEAT_SEVII_THREE_ISLAND_4, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiThreeIslandTrainer6Header:
	trainer EVENT_BEAT_SEVII_THREE_ISLAND_5, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiThreeIslandTrainer7Header:
	trainer EVENT_BEAT_SEVII_THREE_ISLAND_6, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiThreeIslandTrainer8Header:
	trainer EVENT_BEAT_SEVII_THREE_ISLAND_7, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiThreeIslandTrainer9Header:
	trainer EVENT_BEAT_SEVII_THREE_ISLAND_8, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiThreeIslandTrainer10Header:
	trainer EVENT_BEAT_SEVII_THREE_ISLAND_9, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

SeviiThreeIslandTrainer1Text:
	text_asm
	ld hl, SeviiThreeIslandTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiThreeIslandTrainer2Text:
	text_asm
	ld hl, SeviiThreeIslandTrainer2Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiThreeIslandTrainer3Text:
	text_asm
	ld hl, SeviiThreeIslandTrainer3Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiThreeIslandTrainer4Text:
	text_asm
	ld hl, SeviiThreeIslandTrainer4Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiThreeIslandTrainer5Text:
	text_asm
	ld hl, SeviiThreeIslandTrainer5Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiThreeIslandTrainer6Text:
	text_asm
	ld hl, SeviiThreeIslandTrainer6Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiThreeIslandTrainer7Text:
	text_asm
	ld hl, SeviiThreeIslandTrainer7Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiThreeIslandTrainer8Text:
	text_asm
	ld hl, SeviiThreeIslandTrainer8Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiThreeIslandTrainer9Text:
	text_asm
	ld hl, SeviiThreeIslandTrainer9Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiThreeIslandTrainer10Text:
	text_asm
	ld hl, SeviiThreeIslandTrainer10Header
	call TalkToTrainer
	jp TextScriptEnd
