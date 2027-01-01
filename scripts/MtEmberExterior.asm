MtEmberExterior_Script:
	jp EnableAutoTextBoxDrawing

MtEmberExterior_TextPointers:
	def_text_pointers
	dw_const MtEmberExteriorMoltresText, TEXT_MT_EMBER_EXTERIOR_OBJ_1
	dw_const MtEmberExteriorT2,           TEXT_MT_EMBER_EXTERIOR_OBJ_2

MtEmberExteriorTrainerHeaders:
	def_trainers 6
MoltresTrainerHeader:
	trainer EVENT_BEAT_MOLTRES, 0, MtEmberExteriorMoltresBattleText, MtEmberExteriorMoltresBattleText, MtEmberExteriorMoltresBattleText
	db -1 ; end

MtEmberExteriorMoltresText:
	text_asm
	ld hl, MoltresTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd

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
