	object_const_def
	const_export ORANGEARCHIPELAGO_SAILOR
	const_export ORANGEARCHIPELAGO_LASS
	const_export ORANGEARCHIPELAGO_ROCKER

OrangeArchipelago_Object:
	db $14 ; border block

	def_warp_events
	warp_event 15, 75, MIKAN_POKECENTER, 1
	warp_event 21, 75, MIKAN_GYM, 1
	warp_event 23, 19, NAVEL_GYM, 1
	warp_event 23, 47, TROVITA_GYM, 1
	warp_event 55, 49, KUMQUAT_GYM, 1
	warp_event 83, 47, ROCKET_WAREHOUSE, 1
	warp_event 57, 77, PUMMELO_STADIUM, 1
	warp_event 81, 17, VALENCIA_LAB, 1
	warp_event 86, 81, FARAWAY_ISLAND_INTERIOR, 1

	def_bg_events
	bg_event 17, 77, TEXT_ORANGEARCHIPELAGO_MIKAN_SIGN

	def_object_events
	object_event 18, 89, SPRITE_SAILOR, STAY, UP, TEXT_ORANGEARCHIPELAGO_SAILOR
	object_event 16, 78, SPRITE_GIRL, WALK, 1, TEXT_ORANGEARCHIPELAGO_LASS
	object_event 46, 48, SPRITE_ROCKER, STAY, DOWN, TEXT_ORANGEARCHIPELAGO_KUMQUAT_NPC

	def_warps_to ORANGE_ARCHIPELAGO
