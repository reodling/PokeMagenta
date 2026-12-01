	object_const_def
	const_export KUMQUATGYM_LUANA

KumquatGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 13, ORANGE_NORTH_SEA, 2
	warp_event  5, 13, ORANGE_NORTH_SEA, 2

	def_bg_events

	def_object_events
	object_event  4,  2, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_KUMQUATGYM_LUANA, OPP_LUANA, 1

	def_warps_to KUMQUAT_GYM
