	object_const_def
	const_export FIVE_ISLAND_OBJ_1
	const_export FIVE_ISLAND_OBJ_2

FiveIsland_Object:
	db $0b ; border block

	def_warp_events
	warp_event   6,  9, SEVII_POKECENTER, 1
	warp_event 14,  9, SEVII_MART, 1
	warp_event 12,  7, FIVE_ISLAND_HOUSE_1, 1
	warp_event 18,  7, FIVE_ISLAND_HOUSE_2, 1

	def_bg_events

	def_object_events
	object_event  7, 13, SPRITE_SAILOR, STAY, DOWN, TEXT_FIVE_ISLAND_OBJ_1
	object_event  6,  8, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_FIVE_ISLAND_OBJ_2

	def_warps_to FIVE_ISLAND
