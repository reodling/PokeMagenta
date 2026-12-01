	object_const_def
	const_export FARAWAYEXT_SAILOR

FarawayIslandExterior_Object:
	db $14 ; border block

	def_warp_events
	warp_event 14,  8, FARAWAY_ISLAND_INTERIOR, 1

	def_bg_events

	def_object_events
	object_event  7, 13, SPRITE_SAILOR, STAY, UP, TEXT_FARAWAYEXT_SAILOR

	def_warps_to FARAWAY_ISLAND_EXTERIOR
