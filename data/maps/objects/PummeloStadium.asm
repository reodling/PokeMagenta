	object_const_def
	const_export PUMMELOSTADIUM_DRAKE

PummeloStadium_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 13, ORANGE_EAST_SEA, 2
	warp_event  5, 13, ORANGE_EAST_SEA, 2

	def_bg_events

	def_object_events
	object_event  4,  2, SPRITE_LANCE, STAY, DOWN, TEXT_PUMMELOSTADIUM_DRAKE, OPP_DRAKE, 1

	def_warps_to PUMMELO_STADIUM
