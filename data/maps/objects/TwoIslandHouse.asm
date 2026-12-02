	object_const_def
	const_export TWO_ISLAND_HOUSE_OBJ_1
	const_export TWO_ISLAND_HOUSE_OBJ_2

TwoIslandHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  6,  7, TWO_ISLAND, 1

	def_bg_events

	def_object_events
	object_event  3,  3, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_TWO_ISLAND_HOUSE_OBJ_1
	object_event  9,  3, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_TWO_ISLAND_HOUSE_OBJ_2

	def_warps_to TWO_ISLAND_HOUSE
