MtEmberExterior_Script:
	jp EnableAutoTextBoxDrawing

MtEmberExterior_TextPointers:
	def_text_pointers
	dw_const MtEmberExteriorMoltresText, TEXT_MT_EMBER_EXTERIOR_OBJ_1
	dw_const SeviiMtEmberExteriorTrainer4Text,           TEXT_MT_EMBER_EXTERIOR_OBJ_2
	dw_const SeviiMtEmberExteriorTrainer1Text, TEXT_MT_EMBER_EXTERIOR_SEVII_TRAINER_1
	dw_const SeviiMtEmberExteriorTrainer2Text, TEXT_MT_EMBER_EXTERIOR_SEVII_TRAINER_2
	dw_const SeviiMtEmberExteriorTrainer3Text, TEXT_MT_EMBER_EXTERIOR_SEVII_TRAINER_3
	dw_const SeviiMtEmberExteriorTrainer5Text, TEXT_MT_EMBER_EXTERIOR_SEVII_TRAINER_4

MtEmberExteriorTrainerHeaders:
	def_trainers 6
MoltresTrainerHeader:
	trainer EVENT_BEAT_MOLTRES, 0, MtEmberExteriorMoltresBattleText, MtEmberExteriorMoltresBattleText, MtEmberExteriorMoltresBattleText
SeviiMtEmberExteriorTrainer1Header:
	trainer EVENT_BEAT_SEVII_MT_EMBER_0, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiMtEmberExteriorTrainer2Header:
	trainer EVENT_BEAT_SEVII_MT_EMBER_1, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiMtEmberExteriorTrainer3Header:
	trainer EVENT_BEAT_SEVII_MT_EMBER_2, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiMtEmberExteriorTrainer4Header:
	trainer EVENT_BEAT_SEVII_MT_EMBER_3, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiMtEmberExteriorTrainer5Header:
	trainer EVENT_BEAT_SEVII_MT_EMBER_4, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

MtEmberExteriorMoltresText:
	text_asm
	CheckEvent EVENT_BEAT_BLAINE
	jr nz, .available
	ld hl, .BlaineBlockedText
	call PrintText
	jp TextScriptEnd
.available
	ld hl, MoltresTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd

.BlaineBlockedText:
	text_far _MtEmberExteriorMoltresBlockedText
	text_end

MtEmberExteriorMoltresBattleText:
	text_far _MtEmberExteriorMoltresBattleText
	text_asm
	ld a, MOLTRES
	call PlayCry
	call WaitForSoundToFinish
	jp TextScriptEnd

MtEmberExteriorT2:
	text_far _MtEmberExteriorText2
	text_end

SeviiMtEmberExteriorTrainer1Text:
	text_asm
	ld hl, SeviiMtEmberExteriorTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiMtEmberExteriorTrainer2Text:
	text_asm
	ld hl, SeviiMtEmberExteriorTrainer2Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiMtEmberExteriorTrainer3Text:
	text_asm
	ld hl, SeviiMtEmberExteriorTrainer3Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiMtEmberExteriorTrainer4Text:
	text_asm
	ld hl, SeviiMtEmberExteriorTrainer4Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiMtEmberExteriorTrainer5Text:
	text_asm
	ld hl, SeviiMtEmberExteriorTrainer5Header
	call TalkToTrainer
	jp TextScriptEnd
