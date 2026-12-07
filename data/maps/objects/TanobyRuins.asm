	object_const_def
	const_export SEVAULT_CANYON_OBJ_1
	const_export SEVAULT_CANYON_OBJ_2

TanobyRuins_Object:
	db $03 ; border block

	def_warp_events
	warp_event  9, 19, SEVAULT_CANYON, 1

	def_bg_events

	def_object_events
	object_event  5,  5, SPRITE_SCIENTIST, STAY, DOWN, TEXT_SEVAULT_CANYON_OBJ_1
	object_event  4,  5, SPRITE_BOULDER, STAY, DOWN, TEXT_SEVAULT_CANYON_OBJ_2

	def_warps_to SEVAULT_CANYON
