	object_const_def
	const_export THREE_ISLAND_OBJ_1
	const_export THREE_ISLAND_OBJ_2

BondBridge_Object:
	db $0b ; border block

	def_warp_events
	warp_event  2,  4, BERRY_FOREST, 1

	def_bg_events

	def_object_events
	object_event  12,  4, SPRITE_LITTLE_GIRL, STAY, DOWN, TEXT_THREE_ISLAND_OBJ_1
	object_event 14,  8, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_THREE_ISLAND_OBJ_2

	def_warps_to THREE_ISLAND
