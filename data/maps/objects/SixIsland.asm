	object_const_def
	const_export SIX_ISLAND_OBJ_1
	const_export SIX_ISLAND_OBJ_2

SixIsland_Object:
	db $0b ; border block

	def_warp_events
	warp_event   6, 11, SEVII_POKECENTER, 1
	warp_event 14, 11, SEVII_MART, 1
	warp_event 10, 11, SIX_ISLAND_HOUSE_1, 1
	warp_event 16, 17, SIX_ISLAND_HOUSE_2, 1

	def_bg_events

	def_object_events
	object_event  12, 7, SPRITE_SAILOR, STAY, DOWN, TEXT_SIX_ISLAND_OBJ_1
	object_event  8,  5, SPRITE_GRAMPS, STAY, DOWN, TEXT_SIX_ISLAND_OBJ_2

	def_warps_to SIX_ISLAND
