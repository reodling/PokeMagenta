	object_const_def
	const_export DOTTED_HOLE_OBJ_1
	const_export DOTTED_HOLE_OBJ_2

DottedHole_Object:
	db $03 ; border block

	def_warp_events
	warp_event  9, 19, WATER_PATH, 1

	def_bg_events

	def_object_events
	object_event  5,  1, SPRITE_SCIENTIST, STAY, DOWN, TEXT_DOTTED_HOLE_OBJ_1
	object_event  4,  1, SPRITE_POKE_BALL, STAY, DOWN, TEXT_DOTTED_HOLE_OBJ_2

	def_warps_to DOTTED_HOLE
