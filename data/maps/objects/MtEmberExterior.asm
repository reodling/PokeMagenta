	object_const_def
	const_export KINDLE_ROAD_OBJ_1
	const_export KINDLE_ROAD_OBJ_2

MtEmberExterior_Object:
	db $0f ; border block

	def_warp_events
	warp_event 16, 32, KINDLE_ROAD, 1

	def_bg_events

	def_object_events
	object_event  8,  3, SPRITE_BIRD, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_1
	object_event  7,  7, SPRITE_ROCKET, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_2

	def_warps_to KINDLE_ROAD
