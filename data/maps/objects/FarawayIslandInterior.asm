	object_const_def
	const_export FARAWAYISLAND_MEW

FarawayIslandInterior_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 13, FARAWAY_ISLAND_EXTERIOR, 1
	warp_event  5, 13, FARAWAY_ISLAND_EXTERIOR, 1

	def_bg_events
	bg_event  4,  8, TEXT_FARAWAYISLAND_SIGN

	def_object_events
	object_event  4,  3, SPRITE_FAIRY, STAY, DOWN, TEXT_FARAWAYISLAND_MEW

	def_warps_to FARAWAY_ISLAND_INTERIOR
