	object_const_def
	const_export MT_EMBER_EXTERIOR_OBJ_1
	const_export MT_EMBER_EXTERIOR_OBJ_2

MtEmberExterior_Object:
	db $0f ; border block

	def_warp_events
	warp_event 34, 60, MT_EMBER_INTERIOR, 1

	def_bg_events

	def_object_events
	object_event 19,  8, SPRITE_BIRD, STAY, DOWN, TEXT_MT_EMBER_EXTERIOR_OBJ_1, MOLTRES, 50, MOLTRES, 50
	object_event 33, 61, SPRITE_ROCKET, STAY, DOWN, TEXT_MT_EMBER_EXTERIOR_OBJ_2

	def_warps_to MT_EMBER_EXTERIOR
