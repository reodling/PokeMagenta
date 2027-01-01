object_const_def
const_export SIX_ISLAND_OBJ_1
const_export SIX_ISLAND_OBJ_2
const_export SIX_ISLAND_OBJ_3
const_export SIX_ISLAND_OBJ_4

SixIsland_Object:
db $0f ; border block
def_warp_events
	warp_event  5,  5, SEVII_POKECENTER, 1
	warp_event  4,  8, WATER_LABYRINTH, 1
	warp_event 20, 26, PATTERN_BUSH, 1

def_bg_events
	bg_event  5,  7, TEXT_SIX_ISLAND_SIGN

def_object_events
	object_event 10, 15, SPRITE_LITTLE_BOY, STAY, LEFT, SIX_ISLAND_OBJ_1 ; Boy
	object_event 15, 13, SPRITE_HIKER, STAY, DOWN, SIX_ISLAND_OBJ_2 ; Hiker
	object_event  7, 10, SPRITE_HIKER, STAY, DOWN, TEXT_SIX_ISLAND_OBJ_3
	object_event  9, 16, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_SIX_ISLAND_OBJ_4
	object_event 18, 20, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_SIX_ISLAND_SEVII_TRAINER_1, OPP_PSYCHIC_TR, 6
