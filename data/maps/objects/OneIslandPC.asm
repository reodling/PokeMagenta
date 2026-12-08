	object_const_def
	const_export ONE_ISLAND_PC_OBJ_1
	const_export ONE_ISLAND_PC_OBJ_2
	const_export ONE_ISLAND_PC_OBJ_3

OneIslandPC_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, ONE_ISLAND, 1
	warp_event  3,  7, ONE_ISLAND, 1

	def_bg_events

	def_object_events
	object_event  3,  2, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_ONE_ISLAND_PC_OBJ_1
	object_event  5,  3, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_ONE_ISLAND_PC_OBJ_2
	object_event 11,  1, SPRITE_NURSE, STAY, DOWN, TEXT_ONE_ISLAND_PC_OBJ_3

	def_warps_to ONE_ISLAND_PC
