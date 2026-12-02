	object_const_def
	const_export FOUR_ISLAND_HOUSE_OBJ_1
	const_export FOUR_ISLAND_HOUSE_OBJ_2

FourIslandHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  6,  7, FOUR_ISLAND, 1

	def_bg_events

	def_object_events
	object_event  4,  3, SPRITE_LORELEI, STAY, DOWN, TEXT_FOUR_ISLAND_HOUSE_OBJ_1
	object_event  9,  3, SPRITE_GRANNY, STAY, DOWN, TEXT_FOUR_ISLAND_HOUSE_OBJ_2

	def_warps_to FOUR_ISLAND_HOUSE
