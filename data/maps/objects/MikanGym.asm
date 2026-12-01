	object_const_def
	const_export MIKANGYM_CISSY
	const_export MIKANGYM_GYM_GUIDE

MikanGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 13, ORANGE_ARCHIPELAGO, 2
	warp_event  5, 13, ORANGE_ARCHIPELAGO, 2

	def_bg_events

	def_object_events
	object_event  4,  2, SPRITE_BRUNETTE_GIRL, STAY, DOWN, TEXT_MIKANGYM_CISSY, OPP_CISSY, 1
	object_event  7, 10, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_MIKANGYM_GYM_GUIDE

	def_warps_to MIKAN_GYM
