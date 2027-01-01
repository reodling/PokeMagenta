OutcastIsland_Script:
	jp EnableAutoTextBoxDrawing

OutcastIsland_TextPointers:
	def_text_pointers
	dw_const SeviiOutcastIslandTrainer1Text, TEXT_OUTCAST_ISLAND_OBJ_1
	dw_const SeviiOutcastIslandTrainer2Text, TEXT_OUTCAST_ISLAND_OBJ_2
	dw_const SeviiOutcastIslandTrainer3Text, TEXT_OUTCAST_ISLAND_OBJ_3
	dw_const SeviiOutcastIslandTrainer4Text, TEXT_OUTCAST_ISLAND_OBJ_4
	dw_const OutcastIslandT5, TEXT_OUTCAST_ISLAND_OBJ_5
	dw_const SeviiOutcastIslandTrainer5Text, TEXT_OUTCAST_ISLAND_OBJ_6
OutcastIslandT1:
	text_far _OutcastIslandText1
	text_end
OutcastIslandT2:
	text_far _OutcastIslandText2
	text_end
OutcastIslandT3:
	text_far _OutcastIslandText3
	text_end
OutcastIslandT4:
	text_far _OutcastIslandText4
	text_end
OutcastIslandT5:
	text_far _OutcastIslandText5
	text_end
OutcastIslandT6:
	text_far _OutcastIslandText6
	text_end

OutcastIslandSeviiTrainerHeaders:
	def_trainers 6
SeviiOutcastIslandTrainer1Header:
	trainer EVENT_BEAT_SEVII_OUTCAST_ISLAND_0, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiOutcastIslandTrainer2Header:
	trainer EVENT_BEAT_SEVII_OUTCAST_ISLAND_1, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiOutcastIslandTrainer3Header:
	trainer EVENT_BEAT_SEVII_OUTCAST_ISLAND_2, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiOutcastIslandTrainer4Header:
	trainer EVENT_BEAT_SEVII_OUTCAST_ISLAND_3, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiOutcastIslandTrainer5Header:
	trainer EVENT_BEAT_SEVII_OUTCAST_ISLAND_4, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

SeviiOutcastIslandTrainer1Text:
	text_asm
	ld hl, SeviiOutcastIslandTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiOutcastIslandTrainer2Text:
	text_asm
	ld hl, SeviiOutcastIslandTrainer2Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiOutcastIslandTrainer3Text:
	text_asm
	ld hl, SeviiOutcastIslandTrainer3Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiOutcastIslandTrainer4Text:
	text_asm
	ld hl, SeviiOutcastIslandTrainer4Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiOutcastIslandTrainer5Text:
	text_asm
	ld hl, SeviiOutcastIslandTrainer5Header
	call TalkToTrainer
	jp TextScriptEnd
