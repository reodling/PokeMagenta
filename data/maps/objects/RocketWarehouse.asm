	object_const_def
	const_export ROCKET_WAREHOUSE_OBJ_1
	const_export ROCKET_WAREHOUSE_OBJ_2
	const_export ROCKET_WAREHOUSE_OBJ_3
	const_export ROCKET_WAREHOUSE_OBJ_4

RocketWarehouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event 17, 18, FIVE_ISLE_MEADOW, 1

	def_bg_events

	def_object_events
	object_event  4,  4, SPRITE_ROCKET, STAY, DOWN, TEXT_ROCKET_WAREHOUSE_OBJ_1
	object_event  0,  5, SPRITE_ROCKET, STAY, DOWN, TEXT_ROCKET_WAREHOUSE_OBJ_2
	object_event  7,  4, SPRITE_ROCKET, STAY, DOWN, TEXT_ROCKET_WAREHOUSE_OBJ_3
	object_event 10,  7, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_ROCKET_WAREHOUSE_OBJ_4

	def_warps_to ROCKET_WAREHOUSE
