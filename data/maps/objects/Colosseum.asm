	object_const_def
	const_export SEVII_HOUSE_2_RECEPTIONIST

Colosseum_Object:
	db $e ; border block

	def_warp_events
	warp_event  9,  7, INDIGO_PLATEAU_LOBBY, 4
	warp_event 10,  7, INDIGO_PLATEAU_LOBBY, 4

	def_bg_events
	bg_event  4,  4, TEXT_SEVII_HOUSE_2_OPPONENT
	bg_event  5,  4, TEXT_SEVII_HOUSE_2_OPPONENT
	bg_event 14,  4, TEXT_SEVII_HOUSE_2_OPPONENT
	bg_event 15,  4, TEXT_SEVII_HOUSE_2_OPPONENT

	def_object_events
	object_event  9,  1, SPRITE_LINK_RECEPTIONIST, STAY, DOWN, TEXT_SEVII_HOUSE_2_RECEPTIONIST

	def_warps_to SEVII_HOUSE_2
