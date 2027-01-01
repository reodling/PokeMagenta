KindleRoad_Script:
	jp EnableAutoTextBoxDrawing
KindleRoad_TextPointers:
	def_text_pointers
	dw_const KindleRoadT1, TEXT_KINDLE_ROAD_OBJ_1
	dw_const SeviiKindleRoadTrainer1Text, TEXT_KINDLE_ROAD_OBJ_2
	dw_const SeviiKindleRoadTrainer2Text, TEXT_KINDLE_ROAD_OBJ_3
	dw_const SeviiKindleRoadTrainer3Text, TEXT_KINDLE_ROAD_OBJ_4
	dw_const SeviiKindleRoadTrainer4Text, TEXT_KINDLE_ROAD_OBJ_5
	dw_const SeviiKindleRoadTrainer5Text, TEXT_KINDLE_ROAD_OBJ_6
	dw_const SeviiKindleRoadTrainer6Text, TEXT_KINDLE_ROAD_OBJ_7
	dw_const SeviiKindleRoadTrainer7Text, TEXT_KINDLE_ROAD_OBJ_8
	dw_const SeviiKindleRoadTrainer8Text, TEXT_KINDLE_ROAD_OBJ_9
	dw_const SeviiKindleRoadTrainer9Text, TEXT_KINDLE_ROAD_OBJ_10
	dw_const SeviiKindleRoadTrainer10Text, TEXT_KINDLE_ROAD_SEVII_TRAINER_1
	dw_const SeviiKindleRoadTrainer11Text, TEXT_KINDLE_ROAD_SEVII_TRAINER_2
	dw_const SeviiKindleRoadTrainer12Text, TEXT_KINDLE_ROAD_SEVII_TRAINER_3
KindleRoadT1:
	text_asm
	ld hl, _KindleRoadText1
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
KindleRoadT2:
	text_far _KindleRoadText2
	text_end
KindleRoadT3:
	text_far _KindleRoadText3
	text_end
KindleRoadT4:
	text_far _KindleRoadText4
	text_end
KindleRoadT5:
	text_far _KindleRoadText5
	text_end
KindleRoadT6:
	text_far _KindleRoadText6
	text_end
KindleRoadT7:
	text_far _KindleRoadText7
	text_end
KindleRoadT8:
	text_far _KindleRoadText8
	text_end
KindleRoadT9:
	text_far _KindleRoadText9
	text_end
KindleRoadT10:
	text_far _KindleRoadText10
	text_end

KindleRoadSeviiTrainerHeaders:
	def_trainers 1
SeviiKindleRoadTrainer1Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_0, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiKindleRoadTrainer2Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_1, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiKindleRoadTrainer3Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_2, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiKindleRoadTrainer4Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_3, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiKindleRoadTrainer5Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_4, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiKindleRoadTrainer6Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_5, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiKindleRoadTrainer7Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_6, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiKindleRoadTrainer8Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_7, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiKindleRoadTrainer9Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_8, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiKindleRoadTrainer10Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_9, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiKindleRoadTrainer11Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_10, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiKindleRoadTrainer12Header:
	trainer EVENT_BEAT_SEVII_KINDLE_ROAD_11, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

SeviiKindleRoadTrainer1Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiKindleRoadTrainer2Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer2Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiKindleRoadTrainer3Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer3Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiKindleRoadTrainer4Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer4Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiKindleRoadTrainer5Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer5Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiKindleRoadTrainer6Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer6Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiKindleRoadTrainer7Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer7Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiKindleRoadTrainer8Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer8Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiKindleRoadTrainer9Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer9Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiKindleRoadTrainer10Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer10Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiKindleRoadTrainer11Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer11Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiKindleRoadTrainer12Text:
	text_asm
	ld hl, SeviiKindleRoadTrainer12Header
	call TalkToTrainer
	jp TextScriptEnd
