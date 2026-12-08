	object_const_def
	const_export SIX_ISLAND_OBJ_1
	const_export SIX_ISLAND_OBJ_2

WaterPath_Object:
	db $0b ; border block

	def_warp_events
	warp_event  5,  4, PATTERN_BUSH, 1
	warp_event  7, 11, DOTTED_HOLE, 1

	def_bg_events

	def_object_events
	object_event  7, 10, SPRITE_HIKER, STAY, DOWN, TEXT_SIX_ISLAND_OBJ_1
	object_event  9, 16, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_SIX_ISLAND_OBJ_2

	def_warps_to SIX_ISLAND
