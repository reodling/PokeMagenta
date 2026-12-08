	object_const_def
	const_export BERRY_FOREST_OBJ_1
BerryForest_Object:
	db $0b
	def_warp_events
	warp_event 6, 13, THREE_ISLAND, 1
	def_bg_events
	def_object_events
	object_event 6, 8, SPRITE_GIRL, STAY, DOWN, TEXT_BERRY_FOREST_OBJ_1
	def_warps_to BERRY_FOREST
