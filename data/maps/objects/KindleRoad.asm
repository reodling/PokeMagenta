	object_const_def
	const_export KINDLE_ROAD_OBJ_1
	const_export KINDLE_ROAD_OBJ_2

KindleRoad_Object:
	db $0b ; border block

	def_warp_events
	warp_event  5, 19, MT_EMBER_EXTERIOR, 1

	def_bg_events

	def_object_events
	object_event  5, 18, SPRITE_SWIMMER, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_1
	object_event  6, 10, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_2

	def_warps_to KINDLE_ROAD
