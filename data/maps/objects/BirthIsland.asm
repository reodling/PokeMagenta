	object_const_def
	const_export BIRTH_ISLAND_OBJ_1
BirthIsland_Object:
	db $0b
	def_warp_events
	warp_event 6, 13, VERMILION_CITY, 1
	def_bg_events
	def_object_events
	object_event 6, 8, SPRITE_SAILOR, STAY, DOWN, TEXT_BIRTH_ISLAND_OBJ_1
	def_warps_to BIRTH_ISLAND
