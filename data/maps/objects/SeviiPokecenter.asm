	object_const_def
	const_export SEVII_POKECENTER_OBJ_1

SeviiPokecenter_Object:
	db $00 ; border block

	def_warp_events
	warp_event  3,  7, LAST_MAP, 1
	warp_event  4,  7, LAST_MAP, 1

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, STAY, DOWN, TEXT_SEVII_POKECENTER_OBJ_1

	def_warps_to SEVII_POKECENTER
