	object_const_def
	const_export FARAWAYISLAND_SAILOR
	const_export FARAWAYISLAND_MEW

FarawayIsland_Object:
	db $0b ; border block

	def_warp_events

	def_bg_events
	bg_event  6,  7, TEXT_FARAWAYISLAND_SIGN

	def_object_events
	object_event  6,  9, SPRITE_SAILOR, STAY, UP, TEXT_FARAWAYISLAND_SAILOR
	object_event  6,  4, SPRITE_FAIRY,  STAY, DOWN, TEXT_FARAWAYISLAND_MEW

	def_warps_to FARAWAY_ISLAND
