	object_const_def
	const_export LOST_CAVE_OBJ_1
	const_export LOST_CAVE_OBJ_2

LostCave_Object:
	db $03 ; border block

	def_warp_events
	warp_event  9, 19, FIVE_ISLE_MEADOW, 1

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_LOST_CAVE_OBJ_1
	object_event  4,  6, SPRITE_GRANNY, STAY, DOWN, TEXT_LOST_CAVE_OBJ_2

	def_warps_to LOST_CAVE
