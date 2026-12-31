	object_const_def
	const_export SEVAULT_CANYON_OBJ_1
	const_export SEVAULT_CANYON_OBJ_2
	const_export SEVAULT_CANYON_OBJ_3
	const_export SEVAULT_CANYON_OBJ_4

SevaultCanyon_Object:
	db $0f ; border block

	def_warp_events
	warp_event  7, 11, SEVAULT_CANYON, 1

	def_bg_events
	bg_event 20, 20, TEXT_SEVAULT_CANYON_SIGN

	def_object_events
	object_event  7, 10, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_SEVAULT_CANYON_OBJ_1
	object_event  8, 18, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_SEVAULT_CANYON_OBJ_2
	object_event  5,  5, SPRITE_SCIENTIST, STAY, DOWN, TEXT_SEVAULT_CANYON_OBJ_3
	object_event  4,  6, SPRITE_BOULDER, STAY, DOWN, TEXT_SEVAULT_CANYON_OBJ_4

	def_warps_to SEVAULT_CANYON
