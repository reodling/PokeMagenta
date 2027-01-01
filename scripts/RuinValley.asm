RuinValley_Script:
	jp EnableAutoTextBoxDrawing

RuinValley_TextPointers:
	def_text_pointers
	dw_const RuinValleyT1, TEXT_RUIN_VALLEY_OBJ_1
	dw_const SeviiRuinValleyTrainer1Text, TEXT_RUIN_VALLEY_OBJ_2
	dw_const SeviiRuinValleyTrainer2Text, TEXT_RUIN_VALLEY_OBJ_3
	dw_const SeviiRuinValleyTrainer3Text, TEXT_RUIN_VALLEY_OBJ_4
	dw_const SeviiRuinValleyTrainer4Text, TEXT_RUIN_VALLEY_OBJ_5
	dw_const SeviiRuinValleyTrainer5Text, TEXT_RUIN_VALLEY_OBJ_6
	dw_const SeviiRuinValleyTrainer6Text, TEXT_RUIN_VALLEY_SEVII_TRAINER_1
	dw_const SeviiRuinValleyTrainer7Text, TEXT_RUIN_VALLEY_SEVII_TRAINER_2
	dw_const SeviiRuinValleyTrainer8Text, TEXT_RUIN_VALLEY_SEVII_TRAINER_3
	dw_const SeviiRuinValleyTrainer9Text, TEXT_RUIN_VALLEY_SEVII_TRAINER_4
	dw_const SeviiRuinValleyTrainer10Text, TEXT_RUIN_VALLEY_SEVII_TRAINER_5
	dw_const SeviiRuinValleyTrainer11Text, TEXT_RUIN_VALLEY_SEVII_TRAINER_6
	dw_const RuinValleyShrineText, TEXT_RUIN_VALLEY_SHRINE
RuinValleyT1:
	text_asm
	ld hl, GideonTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd
RuinValleyT2:
	text_far _RuinValleyText2
	text_end
RuinValleyT3:
	text_far _RuinValleyText3
	text_end
RuinValleyT4:
	text_far _RuinValleyText4
	text_end
RuinValleyT5:
	text_far _RuinValleyText5
	text_end
RuinValleyT6:
	text_far _RuinValleyText6
	text_end

RuinValleyShrineText:
	text_far _RuinValleyShrineText
	text_end

GideonTrainerHeader:
	def_trainers EVENT_BEAT_SEVII_GIDEON % 8
	trainer EVENT_BEAT_SEVII_GIDEON, 0, GideonBattleText, GideonEndBattleText, GideonAfterBattleText
	db -1 ; end

GideonBattleText:
	text_asm
	SetEvent EVENT_SEVII_GIDEON_STOLE_SAPPHIRE
	ld hl, .Text
	call PrintText
	jp TextScriptEnd
.Text:
	text_far _RuinValleyText1
	text_end

GideonEndBattleText:
	text_far _GideonEndBattleText
	text_end

GideonAfterBattleText:
	text_far _GideonAfterBattleText
	text_end

RuinValleySeviiTrainerHeaders:
	def_trainers 0
SeviiRuinValleyTrainer1Header:
	trainer EVENT_BEAT_SEVII_RUIN_VALLEY_0, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRuinValleyTrainer2Header:
	trainer EVENT_BEAT_SEVII_RUIN_VALLEY_1, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRuinValleyTrainer3Header:
	trainer EVENT_BEAT_SEVII_RUIN_VALLEY_2, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRuinValleyTrainer4Header:
	trainer EVENT_BEAT_SEVII_RUIN_VALLEY_3, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRuinValleyTrainer5Header:
	trainer EVENT_BEAT_SEVII_RUIN_VALLEY_4, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRuinValleyTrainer6Header:
	trainer EVENT_BEAT_SEVII_WATER_PATH_0, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRuinValleyTrainer7Header:
	trainer EVENT_BEAT_SEVII_WATER_PATH_1, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRuinValleyTrainer8Header:
	trainer EVENT_BEAT_SEVII_WATER_PATH_2, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRuinValleyTrainer9Header:
	trainer EVENT_BEAT_SEVII_WATER_PATH_3, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRuinValleyTrainer10Header:
	trainer EVENT_BEAT_SEVII_WATER_PATH_4, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRuinValleyTrainer11Header:
	trainer EVENT_BEAT_SEVII_WATER_PATH_5, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

SeviiRuinValleyTrainer1Text:
	text_asm
	ld hl, SeviiRuinValleyTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRuinValleyTrainer2Text:
	text_asm
	ld hl, SeviiRuinValleyTrainer2Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRuinValleyTrainer3Text:
	text_asm
	ld hl, SeviiRuinValleyTrainer3Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRuinValleyTrainer4Text:
	text_asm
	ld hl, SeviiRuinValleyTrainer4Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRuinValleyTrainer5Text:
	text_asm
	ld hl, SeviiRuinValleyTrainer5Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRuinValleyTrainer6Text:
	text_asm
	ld hl, SeviiRuinValleyTrainer6Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRuinValleyTrainer7Text:
	text_asm
	ld hl, SeviiRuinValleyTrainer7Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRuinValleyTrainer8Text:
	text_asm
	ld hl, SeviiRuinValleyTrainer8Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRuinValleyTrainer9Text:
	text_asm
	ld hl, SeviiRuinValleyTrainer9Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRuinValleyTrainer10Text:
	text_asm
	ld hl, SeviiRuinValleyTrainer10Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRuinValleyTrainer11Text:
	text_asm
	ld hl, SeviiRuinValleyTrainer11Header
	call TalkToTrainer
	jp TextScriptEnd
