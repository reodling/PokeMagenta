	object_const_def
	const_export TWO_ISLAND_OBJ_1
	const_export TWO_ISLAND_OBJ_2

TwoIsland_Object:
	db $0b ; border block

	def_warp_events
	warp_event 20,  7, TWO_ISLAND_HOUSE, 1
	warp_event 32,  9, TWO_ISLAND_HOUSE_2, 1
	warp_event 38,  9, TWO_ISLAND_HOUSE_3, 1

	def_bg_events

	def_object_events
	object_event  8, 11, SPRITE_SAILOR, STAY, DOWN, TEXT_TWO_ISLAND_OBJ_1
	object_event 9,  10, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_TWO_ISLAND_OBJ_2

	def_warps_to TWO_ISLAND
