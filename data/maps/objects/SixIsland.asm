object_const_def
const_export SIX_ISLAND_OBJ_1
const_export SIX_ISLAND_OBJ_2

SixIsland_Object:
db $0f ; border block
def_warp_events
	warp_event  5,  5, ONE_ISLAND_PC, 1
def_object_events
	object_event 10, 15, SPRITE_LITTLE_BOY, STAY, LEFT, SIX_ISLAND_OBJ_1 ; Boy
	object_event 15, 13, SPRITE_HIKER, STAY, DOWN, SIX_ISLAND_OBJ_2 ; Hiker
