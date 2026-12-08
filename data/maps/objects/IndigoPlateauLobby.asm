	object_const_def
	const_export INDIGOPLATEAULOBBY_NURSE
	const_export INDIGOPLATEAULOBBY_GYM_GUIDE
	const_export INDIGOPLATEAULOBBY_COOLTRAINER_F
	const_export INDIGOPLATEAULOBBY_CLERK
	const_export INDIGOPLATEAULOBBY_CHANSEY

IndigoPlateauLobby_Object:
	db $0 ; border block

	def_warp_events
	warp_event  7,  9, LAST_MAP, 1
	warp_event  8,  9, LAST_MAP, 2
	warp_event  8,  0, MISTYS_ROOM, 1
	warp_event  9,  7, SEVII_HOUSE_2, 1
	warp_event  9,  1, SEVII_HOUSE_2, 1

	def_bg_events

	def_object_events
	object_event  7,  5, SPRITE_NURSE, STAY, DOWN, TEXT_INDIGOPLATEAULOBBY_NURSE
	object_event  4,  9, SPRITE_GYM_GUIDE, STAY, RIGHT, TEXT_INDIGOPLATEAULOBBY_GYM_GUIDE
	object_event  5,  1, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_INDIGOPLATEAULOBBY_COOLTRAINER_F
	object_event  0,  5, SPRITE_CLERK, STAY, RIGHT, TEXT_INDIGOPLATEAULOBBY_CLERK
	object_event  8,  5, SPRITE_CHANSEY, STAY, DOWN, TEXT_INDIGOPLATEAULOBBY_CHANSEY

	def_warps_to INDIGO_PLATEAU_LOBBY
