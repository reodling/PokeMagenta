object_const_def
const_export OUTCAST_ISLAND_OBJ_1
const_export OUTCAST_ISLAND_OBJ_2
const_export OUTCAST_ISLAND_OBJ_3
const_export OUTCAST_ISLAND_OBJ_4
const_export OUTCAST_ISLAND_OBJ_5
const_export OUTCAST_ISLAND_OBJ_6

OutcastIsland_Object:
	db $0 ; border block
	def_warp_events
	def_bg_events
	def_object_events
	object_event 12, 15, SPRITE_FISHER, STAY, DOWN, TEXT_OUTCAST_ISLAND_OBJ_1
	object_event 13, 34, SPRITE_SWIMMER, STAY, DOWN, TEXT_OUTCAST_ISLAND_OBJ_2
	object_event 14, 61, SPRITE_SWIMMER, STAY, DOWN, TEXT_OUTCAST_ISLAND_OBJ_3
	object_event 10, 44, SPRITE_SWIMMER, STAY, DOWN, TEXT_OUTCAST_ISLAND_OBJ_4
	object_event 11, 44, SPRITE_SWIMMER, STAY, DOWN, TEXT_OUTCAST_ISLAND_OBJ_5
	object_event  9, 24, SPRITE_ROCKET, STAY, DOWN, TEXT_OUTCAST_ISLAND_OBJ_6
	def_warps_to OUTCAST_ISLAND
