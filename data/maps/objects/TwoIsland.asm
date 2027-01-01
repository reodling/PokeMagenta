object_const_def
const_export TWO_ISLAND_OBJ_1
const_export TWO_ISLAND_OBJ_2
const_export TWO_ISLAND_OBJ_3
const_export TWO_ISLAND_OBJ_4
const_export TWO_ISLAND_OBJ_5
const_export TWO_ISLAND_OBJ_6
const_export TWO_ISLAND_OBJ_7
const_export TWO_ISLAND_OBJ_8
const_export TWO_ISLAND_OBJ_9
const_export TWO_ISLAND_OBJ_10
const_export TWO_ISLAND_RUDY
const_export TWO_ISLAND_JOYFUL_HOST

TwoIsland_Object:
db $2c ; border block
def_warp_events
	warp_event 20,  7, TWO_ISLAND_HOUSE, 1
def_bg_events
	bg_event 29,  8, TEXT_TWO_ISLAND_SIGN
	bg_event 40, 10, TEXT_TWO_ISLAND_JOYFUL_SIGN
	bg_event  8,  3, TEXT_TWO_ISLAND_FAST_CURRENT_SIGN
	bg_event 10, 20, TEXT_TWO_ISLAND_CAPE_BRINK_SIGN
def_object_events
	object_event  8, 11, SPRITE_SAILOR, STAY, DOWN, TEXT_TWO_ISLAND_OBJ_1
	object_event  9, 10, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_TWO_ISLAND_OBJ_2
	object_event 28,  4, SPRITE_CLERK, STAY, DOWN, TEXT_TWO_ISLAND_OBJ_3 ; Clerk
	object_event 31,  6, SPRITE_GIRL, STAY, DOWN, TEXT_TWO_ISLAND_OBJ_4 ; Woman (hidden by flag)
	object_event 30, 11, SPRITE_BEAUTY, STAY, DOWN, TEXT_TWO_ISLAND_OBJ_5 ; Beauty (hidden by flag)
	object_event 26,  5, SPRITE_SAILOR, STAY, RIGHT, TEXT_TWO_ISLAND_OBJ_6 ; Sailor
	object_event 27,  6, SPRITE_HIKER, STAY, DOWN, TEXT_TWO_ISLAND_OBJ_7 ; Poké Maniac
	object_event 30, 13, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_TWO_ISLAND_OBJ_8 ; Item revive
	object_event 37, 12, SPRITE_LITTLE_BOY, STAY, DOWN, TEXT_TWO_ISLAND_OBJ_9 ; Little Boy
	object_event 24, 12, SPRITE_LITTLE_BOY, STAY, RIGHT, TEXT_TWO_ISLAND_OBJ_9 ; Boy (same sprite/text as Little Boy)
	object_event  5,  4, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_TWO_ISLAND_OBJ_10
	object_event 12, 20, SPRITE_ACE, STAY, DOWN, TEXT_TWO_ISLAND_RUDY, OPP_RUDY, 1
	object_event 39, 11, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_TWO_ISLAND_JOYFUL_HOST
