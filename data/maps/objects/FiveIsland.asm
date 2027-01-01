object_const_def
const_export FIVE_ISLAND_OBJ_1
const_export FIVE_ISLAND_OBJ_2
const_export FIVE_ISLAND_OBJ_3
const_export FIVE_ISLAND_OBJ_4
const_export FIVE_ISLAND_LUANA
const_export FIVE_ISLAND_PICROSS_HOST

FiveIsland_Object:
db $0f ; border block
def_warp_events
	warp_event  5,  5, SEVII_POKECENTER, 1

def_bg_events
	bg_event  2,  6, TEXT_FIVE_ISLAND_SIGN

def_object_events
	object_event  8,  5, SPRITE_FISHER, STAY, LEFT, FIVE_ISLAND_OBJ_1 ; Fisher
	object_event 16, 10, SPRITE_HIKER, STAY, DOWN, FIVE_ISLAND_OBJ_2 ; Bug Catcher (using Hiker sprite)
	object_event  6, 11, SPRITE_ROCKET, STAY, DOWN, TEXT_FIVE_ISLAND_OBJ_3
	object_event 15,  6, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_FIVE_ISLAND_OBJ_4
	object_event 20,  8, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_FIVE_ISLAND_LUANA, OPP_LUANA, 1
	object_event 22,  8, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_FIVE_ISLAND_PICROSS_HOST
