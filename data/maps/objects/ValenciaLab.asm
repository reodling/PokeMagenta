	object_const_def
	const_export VALENCIALAB_IVY

ValenciaLab_Object:
	db $0 ; border block

	def_warp_events
	warp_event  3,  7, ORANGE_EAST_SEA, 3
	warp_event  4,  7, ORANGE_EAST_SEA, 3

	def_bg_events

	def_object_events
	object_event  4,  2, SPRITE_SCIENTIST, STAY, DOWN, TEXT_VALENCIALAB_IVY

	def_warps_to VALENCIA_LAB
