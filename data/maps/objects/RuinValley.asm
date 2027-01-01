object_const_def
const_export RUIN_VALLEY_OBJ_1
const_export RUIN_VALLEY_OBJ_2
const_export RUIN_VALLEY_OBJ_3
const_export RUIN_VALLEY_OBJ_4
const_export RUIN_VALLEY_OBJ_5
const_export RUIN_VALLEY_OBJ_6

RuinValley_Object:
	db $0 ; border block
	def_warp_events
	def_bg_events
	bg_event 20, 20, TEXT_RUIN_VALLEY_SHRINE
	def_object_events
	object_event 24, 25, SPRITE_SCIENTIST, STAY, DOWN, TEXT_RUIN_VALLEY_OBJ_1
	object_event 32, 11, SPRITE_HIKER, STAY, DOWN, TEXT_RUIN_VALLEY_OBJ_2
	object_event 33, 16, SPRITE_HIKER, STAY, DOWN, TEXT_RUIN_VALLEY_OBJ_3
	object_event 31, 24, SPRITE_HIKER, STAY, DOWN, TEXT_RUIN_VALLEY_OBJ_4
	object_event 14, 10, SPRITE_HIKER, STAY, DOWN, TEXT_RUIN_VALLEY_OBJ_5
	object_event 21, 29, SPRITE_HIKER, STAY, DOWN, TEXT_RUIN_VALLEY_OBJ_6
	def_warps_to RUIN_VALLEY
