	object_const_def
	const_export MT_EMBER_INTERIOR_OBJ_1
	const_export MT_EMBER_INTERIOR_OBJ_2

MtEmberInterior_Object:
	db $03 ; border block

	def_warp_events
	warp_event  9, 19, MT_EMBER_EXTERIOR, 1

	def_bg_events

	def_object_events
	object_event  4,  5, SPRITE_ROCKET, STAY, DOWN, TEXT_MT_EMBER_INTERIOR_OBJ_1
	object_event  5,  1, SPRITE_POKE_BALL, STAY, DOWN, TEXT_MT_EMBER_INTERIOR_OBJ_2

	def_warps_to MT_EMBER_INTERIOR
