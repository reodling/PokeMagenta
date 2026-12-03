	object_const_def
	const_export SEVEN_ISLAND_OBJ_1
	const_export SEVEN_ISLAND_OBJ_2

SevenIsland_Object:
	db $0b ; border block

	def_warp_events
	warp_event  7,  9, SEVII_POKECENTER, 1
	warp_event 15,  9, SEVII_MART, 1

	def_bg_events

	def_object_events
	object_event  3, 13, SPRITE_SAILOR, STAY, DOWN, TEXT_SEVEN_ISLAND_OBJ_1
	object_event  3,  10, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_SEVEN_ISLAND_OBJ_2

	def_warps_to SEVEN_ISLAND
