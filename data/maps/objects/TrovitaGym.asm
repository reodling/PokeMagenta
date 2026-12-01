	object_const_def
	const_export TROVITAGYM_RUDY

TrovitaGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 13, ORANGE_ARCHIPELAGO, 4
	warp_event  5, 13, ORANGE_ARCHIPELAGO, 4

	def_bg_events

	def_object_events
	object_event  4,  2, SPRITE_ROCKER, STAY, DOWN, TEXT_TROVITAGYM_RUDY, OPP_RUDY, 1

	def_warps_to TROVITA_GYM
