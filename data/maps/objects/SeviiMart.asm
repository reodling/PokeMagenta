	object_const_def
	const_export SEVII_MART_OBJ_1

SeviiMart_Object:
	db $00 ; border block

	def_warp_events
	warp_event  3,  7, LAST_MAP, 1
	warp_event  4,  7, LAST_MAP, 1

	def_bg_events

	def_object_events
	object_event  0,  5, SPRITE_CLERK, STAY, DOWN, TEXT_SEVII_MART_OBJ_1

	def_warps_to SEVII_MART
