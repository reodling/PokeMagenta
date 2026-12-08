	object_const_def
	const_export SEVAULT_CANYON_OBJ_1
	const_export SEVAULT_CANYON_OBJ_2

SevaultCanyon_Object:
	db $0f ; border block

	def_warp_events
	warp_event  7, 11, SEVAULT_CANYON, 1

	def_bg_events

	def_object_events
	object_event  7, 10, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_SEVAULT_CANYON_OBJ_1
	object_event  8, 18, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_SEVAULT_CANYON_OBJ_2

	def_warps_to SEVAULT_CANYON
