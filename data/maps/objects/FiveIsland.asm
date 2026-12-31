object_const_def
const_export FIVE_ISLAND_OBJ_1
const_export FIVE_ISLAND_OBJ_2

FiveIsland_Object:
db $0f ; border block
def_warp_events
	warp_event  5,  5, ONE_ISLAND_PC, 1
def_object_events
	object_event  8,  5, SPRITE_FISHER, STAY, LEFT, FIVE_ISLAND_OBJ_1 ; Fisher
	object_event 16, 10, SPRITE_HIKER, STAY, DOWN, FIVE_ISLAND_OBJ_2 ; Bug Catcher (using Hiker sprite)
