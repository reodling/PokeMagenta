	object_const_def
	const_export THREE_ISLAND_OBJ_1
	const_export THREE_ISLAND_OBJ_2
	const_export THREE_ISLAND_OBJ_3

ThreeIsland_Object:
	db $0b ; border block

	def_warp_events
	warp_event   6, 11, SEVII_POKECENTER, 1
	warp_event 14, 11, SEVII_MART, 1
	warp_event  4,  7, THREE_ISLAND_HOUSE_1, 1
	warp_event 12,  7, THREE_ISLAND_HOUSE_2, 1
	warp_event 12, 13, THREE_ISLAND_HOUSE_3, 1
	warp_event 18, 13, THREE_ISLAND_HOUSE_4, 1
	warp_event 12, 19, THREE_ISLAND_HOUSE_5, 1
	warp_event 14, 27, THREE_ISLAND_HOUSE_6, 1

	def_bg_events

	def_object_events
	object_event  11, 11, SPRITE_SAILOR, STAY, DOWN, TEXT_THREE_ISLAND_OBJ_1
	object_event  9,  8, SPRITE_BIKER, STAY, DOWN, TEXT_THREE_ISLAND_OBJ_2
	object_event  8,  7, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_THREE_ISLAND_OBJ_3

	def_warps_to THREE_ISLAND
