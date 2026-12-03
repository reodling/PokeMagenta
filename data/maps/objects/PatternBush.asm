	object_const_def
	const_export PATTERN_BUSH_OBJ_1
PatternBush_Object:
	db $0b
	def_warp_events
	warp_event 6, 13, WATER_PATH, 1
	def_bg_events
	def_object_events
	object_event 6, 8, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_PATTERN_BUSH_OBJ_1
	def_warps_to PATTERN_BUSH
