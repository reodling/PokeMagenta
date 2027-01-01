	object_const_def
	const_export TRAINER_TOWER_DRAKE
	const_export TRAINER_TOWER_NPC1
	const_export TRAINER_TOWER_NPC2
	const_export TRAINER_TOWER_GAUNTLET

TrainerTower_Object:
	db $a
	def_warp_events
	warp_event 2,7,LAST_MAP,1
	warp_event 3,7,LAST_MAP,1
	def_bg_events
	bg_event 3, 0, TEXT_TRAINER_TOWER_SIGN
	def_object_events
	object_event 3, 3, SPRITE_LANCE, STAY, DOWN, TEXT_TRAINER_TOWER_DRAKE, OPP_DRAKE, 1
	object_event 1, 5, SPRITE_COOLTRAINER_M, STAY, RIGHT, TEXT_TRAINER_TOWER_NPC1
	object_event 5, 5, SPRITE_COOLTRAINER_F, STAY, LEFT, TEXT_TRAINER_TOWER_NPC2
	object_event 6, 3, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_TRAINER_TOWER_GAUNTLET
	def_warps_to TRAINER_TOWER
