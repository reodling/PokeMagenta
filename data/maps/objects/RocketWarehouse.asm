	object_const_def
	const_export ROCKETWAREHOUSE_PROTON
	const_export ROCKETWAREHOUSE_PETREL
	const_export ROCKETWAREHOUSE_ARIANA
	const_export ROCKETWAREHOUSE_ARCHER

RocketWarehouse_Object:
	db $0 ; border block

	def_warp_events
	warp_event  3,  7, ORANGE_EAST_SEA, 1
	warp_event  4,  7, ORANGE_EAST_SEA, 1

	def_bg_events

	def_object_events
	object_event  2,  5, SPRITE_ROCKET, STAY, DOWN, TEXT_ROCKETWAREHOUSE_PROTON, OPP_CHIEF, 1
	object_event  5,  4, SPRITE_ROCKET, STAY, DOWN, TEXT_ROCKETWAREHOUSE_PETREL, OPP_CHIEF, 2
	object_event  8,  3, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_ROCKETWAREHOUSE_ARIANA, OPP_CHIEF, 3
	object_event 11,  2, SPRITE_GIOVANNI, STAY, DOWN, TEXT_ROCKETWAREHOUSE_ARCHER, OPP_CHIEF, 4

	def_warps_to ROCKET_WAREHOUSE
