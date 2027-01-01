LostCave_Script:
	jp EnableAutoTextBoxDrawing
LostCave_TextPointers:
	def_text_pointers
	dw_const LostCaveT1, TEXT_LOST_CAVE_OBJ_1
	dw_const LostCaveT2, TEXT_LOST_CAVE_OBJ_2
	dw_const SeviiLostCaveTrainer1Text, TEXT_LOST_CAVE_SEVII_TRAINER_1
	dw_const SeviiLostCaveTrainer2Text, TEXT_LOST_CAVE_SEVII_TRAINER_2
	dw_const SeviiLostCaveTrainer3Text, TEXT_LOST_CAVE_SEVII_TRAINER_3
LostCaveT1:
	text_far _LostCaveText1
	text_end
LostCaveT2:
	text_far _LostCaveText2
	text_end

LostCaveSeviiTrainerHeaders:
	def_trainers 1
SeviiLostCaveTrainer1Header:
	trainer EVENT_BEAT_SEVII_LOST_CAVE_0, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiLostCaveTrainer2Header:
	trainer EVENT_BEAT_SEVII_LOST_CAVE_1, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiLostCaveTrainer3Header:
	trainer EVENT_BEAT_SEVII_LOST_CAVE_2, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

SeviiLostCaveTrainer1Text:
	text_asm
	ld hl, SeviiLostCaveTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiLostCaveTrainer2Text:
	text_asm
	ld hl, SeviiLostCaveTrainer2Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiLostCaveTrainer3Text:
	text_asm
	ld hl, SeviiLostCaveTrainer3Header
	call TalkToTrainer
	jp TextScriptEnd
