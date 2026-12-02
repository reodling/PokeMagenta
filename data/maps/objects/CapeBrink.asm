	object_const_def
	const_export CAPE_BRINK_OBJ_1

CapeBrink_Object:
	db $0b ; border block

	def_warp_events

	def_bg_events

	def_object_events
	object_event  5,  4, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_CAPE_BRINK_OBJ_1

	def_warps_to CAPE_BRINK
