	object_const_def
	const_export ICEFALL_CAVE_DANNY
	const_export ICEFALL_CAVE_OBJ_2
	const_export ICEFALL_CAVE_SNOWBOARD

IcefallCave_Object:
	db $03 ; border block

	def_warp_events
	warp_event 11, 23, FOUR_ISLAND, 1

	def_bg_events

	def_object_events
	object_event  4,  5, SPRITE_EXPLORER, STAY, DOWN, TEXT_ICEFALL_CAVE_DANNY, OPP_DANNY, 1
	object_event 5, 5, SPRITE_ROCKET, STAY, DOWN, TEXT_ICEFALL_CAVE_OBJ_2, OPP_ROCKET, 51
	object_event  8, 10, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_ICEFALL_CAVE_SNOWBOARD

	def_warps_to ICEFALL_CAVE
