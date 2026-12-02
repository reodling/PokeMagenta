	object_const_def
	const_export ONE_ISLAND_OBJ_1
	const_export ONE_ISLAND_OBJ_2
	const_export ONE_ISLAND_OBJ_3

OneIsland_Object:
	db $0b ; border block

	def_warp_events
	warp_event 18,  8, ONE_ISLAND_PC, 1

	def_bg_events

	def_object_events
	object_event  7, 13, SPRITE_SAILOR, STAY, DOWN, TEXT_ONE_ISLAND_OBJ_1
	object_event  9,  8, SPRITE_GRAMPS, STAY, DOWN, TEXT_ONE_ISLAND_OBJ_2
	object_event  6,  6, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_ONE_ISLAND_OBJ_3

	def_warps_to ONE_ISLAND
