	object_const_def
	const_export ORANGENORTHSEA_NAVEL_GIRL
	const_export ORANGENORTHSEA_KUMQUAT_OLD_MAN

OrangeNorthSea_Object:
	db $14 ; border block

	def_warp_events
	warp_event 25, 43, NAVEL_GYM, 1
	warp_event 65, 27, KUMQUAT_GYM, 1

	def_bg_events
	bg_event 21, 45, TEXT_ORANGENORTHSEA_NAVEL_SIGN
	bg_event 61, 29, TEXT_ORANGENORTHSEA_KUMQUAT_SIGN

	def_object_events
	object_event 22, 46, SPRITE_GIRL, WALK, 1, TEXT_ORANGENORTHSEA_NAVEL_GIRL
	object_event 62, 30, SPRITE_GRAMPS, WALK, 1, TEXT_ORANGENORTHSEA_KUMQUAT_OLD_MAN

	def_warps_to ORANGE_NORTH_SEA
