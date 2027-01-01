object_const_def
const_export THREE_ISLAND_OBJ_1
const_export THREE_ISLAND_OBJ_2
const_export THREE_ISLAND_OBJ_3
const_export THREE_ISLAND_OBJ_4
const_export THREE_ISLAND_OBJ_5
const_export THREE_ISLAND_OBJ_6
const_export THREE_ISLAND_OBJ_7
const_export THREE_ISLAND_OBJ_8
const_export THREE_ISLAND_OBJ_9
const_export THREE_ISLAND_RUDY

ThreeIsland_Object:
db $0f ; border block
def_warp_events
	warp_event  4,  7, THREE_ISLAND_HOUSE_1, 1
	warp_event 12,  7, THREE_ISLAND_HOUSE_2, 1

def_bg_events
	bg_event  5, 25, TEXT_THREE_ISLAND_SIGN

def_object_events
	object_event 11, 11, SPRITE_SAILOR, STAY, DOWN, THREE_ISLAND_OBJ_1
	object_event  7, 24, SPRITE_SUPER_NERD, STAY, DOWN, THREE_ISLAND_OBJ_4 ; Anti-Biker 1
	object_event  8, 23, SPRITE_SUPER_NERD, STAY, DOWN, THREE_ISLAND_OBJ_5 ; Anti-Biker 2
	object_event  8, 24, SPRITE_BIKER, STAY, LEFT, THREE_ISLAND_OBJ_6 ; Lone Biker
	object_event  9, 23, SPRITE_BIKER, STAY, LEFT, THREE_ISLAND_OBJ_7 ; Biker (group)
	object_event 15, 14, SPRITE_LITTLE_BOY, STAY, RIGHT, THREE_ISLAND_OBJ_1 ; Little Boy
	object_event 12,  4, SPRITE_LITTLE_GIRL, STAY, DOWN, TEXT_THREE_ISLAND_OBJ_8
	object_event 14,  8, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_THREE_ISLAND_OBJ_9
	object_event 16, 10, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_THREE_ISLAND_RUDY, OPP_RUDY, 1
	; object_event removed: cut tree (sprite not available in PM)
