	object_const_def
	const_export ICEFALL_CAVE_OBJ_1
	const_export ICEFALL_CAVE_OBJ_2

IcefallCave_Object:
	db $03 ; border block

	def_warp_events
	warp_event 11, 23, FOUR_ISLAND, 1

	def_bg_events

	def_object_events
	object_event  6,  4, SPRITE_LORELEI, STAY, DOWN, TEXT_ICEFALL_CAVE_OBJ_1
	object_event  5,  5, SPRITE_ROCKET, STAY, DOWN, TEXT_ICEFALL_CAVE_OBJ_2

	def_warps_to ICEFALL_CAVE
