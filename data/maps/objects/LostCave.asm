	object_const_def
	const_export LOST_CAVE_OBJ_1
	const_export LOST_CAVE_OBJ_2

LostCave_Object:
	db $03 ; border block

	def_warp_events
	warp_event  9, 19, FIVE_ISLAND, 3

	def_bg_events

	def_object_events
	object_event  5,  1, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_LOST_CAVE_OBJ_1
	object_event  4,  5, SPRITE_GRANNY, STAY, DOWN, TEXT_LOST_CAVE_OBJ_2

	object_event 10, 10, SPRITE_GUARD, STAY, DOWN, TEXT_LOST_CAVE_SEVII_TRAINER_1, OPP_SOLDIER, 2
	object_event 18, 10, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_LOST_CAVE_SEVII_TRAINER_2, OPP_PSYCHIC_TR, 5
	object_event 26, 16, SPRITE_BEAUTY, STAY, DOWN, TEXT_LOST_CAVE_SEVII_TRAINER_3, OPP_BEAUTY, 17
	def_warps_to LOST_CAVE
