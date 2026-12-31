	object_const_def
	const_export FIVE_ISLE_MEADOW_OBJ_1
	const_export FIVE_ISLE_MEADOW_OBJ_2

FiveIsleMeadow_Object:
	db $0b ; border block

	def_warp_events
	warp_event 18, 19, ROCKET_WAREHOUSE, 1

	def_bg_events

	def_object_events
	object_event  6, 10, SPRITE_ROCKET, STAY, DOWN, TEXT_FIVE_ISLE_MEADOW_OBJ_1
	object_event 15,  5, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_FIVE_ISLE_MEADOW_OBJ_2

	def_warps_to FIVE_ISLE_MEADOW
