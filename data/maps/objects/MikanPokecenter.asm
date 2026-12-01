	object_const_def
	const_export MIKANPOKECENTER_NURSE
	const_export MIKANPOKECENTER_CLERK
	const_export MIKANPOKECENTER_COOLTRAINER_F

MikanPokecenter_Object:
	db $0 ; border block

	def_warp_events
	warp_event  3,  7, ORANGE_ARCHIPELAGO, 1
	warp_event  4,  7, ORANGE_ARCHIPELAGO, 1

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, STAY, DOWN, TEXT_MIKANPOKECENTER_NURSE
	object_event 11,  2, SPRITE_CLERK, STAY, DOWN, TEXT_MIKANPOKECENTER_CLERK
	object_event  8,  5, SPRITE_COOLTRAINER_F, WALK, 1, TEXT_MIKANPOKECENTER_COOLTRAINER_F

	def_warps_to MIKAN_POKECENTER
