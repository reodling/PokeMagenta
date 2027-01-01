object_const_def
const_export WATER_LABYRINTH_OBJ_1
const_export WATER_LABYRINTH_OBJ_2

WaterLabyrinth_Object:
	db $0 ; border block
	def_warp_events
	def_bg_events
	def_object_events
	object_event 14, 11, SPRITE_GENTLEMAN, STAY, DOWN, TEXT_WATER_LABYRINTH_OBJ_1
	object_event  9,  7, SPRITE_MIDDLE_AGED_WOMAN, STAY, DOWN, TEXT_WATER_LABYRINTH_OBJ_2
	object_event 22, 14, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_WATER_LABYRINTH_SEVII_TRAINER_1, OPP_JR_TRAINER_F, 28
	def_warps_to WATER_LABYRINTH
