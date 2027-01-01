WaterLabyrinth_Script:
	jp EnableAutoTextBoxDrawing

WaterLabyrinth_TextPointers:
	def_text_pointers
	dw_const WaterLabyrinthT1, TEXT_WATER_LABYRINTH_OBJ_1
	dw_const WaterLabyrinthT2, TEXT_WATER_LABYRINTH_OBJ_2
	dw_const SeviiWaterLabyrinthTrainer1Text, TEXT_WATER_LABYRINTH_SEVII_TRAINER_1
WaterLabyrinthT1:
	text_far _WaterLabyrinthText1
	text_end
WaterLabyrinthT2:
	text_far _WaterLabyrinthText2
	text_end

WaterLabyrinthSeviiTrainerHeaders:
	def_trainers 5
SeviiWaterLabyrinthTrainer1Header:
	trainer EVENT_BEAT_SEVII_WATER_LABYRINTH, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

SeviiWaterLabyrinthTrainer1Text:
	text_asm
	ld hl, SeviiWaterLabyrinthTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd
