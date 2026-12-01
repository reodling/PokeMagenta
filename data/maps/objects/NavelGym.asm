	object_const_def
	const_export NAVELGYM_DANNY

NavelGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 13, ORANGE_NORTH_SEA, 1
	warp_event  5, 13, ORANGE_NORTH_SEA, 1

	def_bg_events

	def_object_events
	object_event  4,  2, SPRITE_HIKER, STAY, DOWN, TEXT_NAVELGYM_DANNY, OPP_DANNY, 1

	def_warps_to NAVEL_GYM
