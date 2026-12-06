	object_const_def
	const_export FOUR_ISLAND_OBJ_1
	const_export FOUR_ISLAND_OBJ_2
	const_export FOUR_ISLAND_OBJ_3

FourIsland_Object:
	db $0b ; border block

	def_warp_events
	warp_event 12, 13, FOUR_ISLAND_HOUSE, 1
	warp_event 24, 15, FOUR_ISLAND_HOUSE_2, 1
	warp_event 18, 21, FOUR_ISLAND_HOUSE_3, 1
	warp_event 32, 23, FOUR_ISLAND_HOUSE_4, 1
	warp_event 22, 27, FOUR_ISLAND_HOUSE_5, 1

	def_bg_events

	def_object_events
	object_event  5, 13, SPRITE_SAILOR, STAY, DOWN, TEXT_FOUR_ISLAND_OBJ_1
	object_event  6,  9, SPRITE_GRANNY, STAY, DOWN, TEXT_FOUR_ISLAND_OBJ_2
	object_event 10,  7, SPRITE_LITTLE_BOY, STAY, DOWN, TEXT_FOUR_ISLAND_OBJ_3

	def_warps_to FOUR_ISLAND
