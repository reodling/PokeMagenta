object_const_def
const_export ONE_ISLAND_OBJ_1
const_export ONE_ISLAND_OBJ_2
const_export ONE_ISLAND_OBJ_3
const_export ONE_ISLAND_OBJ_4
const_export ONE_ISLAND_OBJ_5
const_export ONE_ISLAND_CISSY

OneIsland_Object:
db $0f ; border block
def_warp_events
	warp_event 12,  5, ONE_ISLAND_PC, 1
	warp_event  5, 11, SUMMER_BEACH_HOUSE, 1
def_bg_events
	bg_event 14, 13, TEXT_ONE_ISLAND_SIGN
	bg_event 15,  6, TEXT_ONE_ISLAND_NET_CENTER_SIGN
def_object_events
	object_event  8, 12, SPRITE_SAILOR, STAY, DOWN, TEXT_ONE_ISLAND_OBJ_1
	object_event 10,  9, SPRITE_GIRL, STAY, DOWN, TEXT_ONE_ISLAND_OBJ_2
	object_event 14, 11, SPRITE_COOLTRAINER_M, STAY, LEFT, TEXT_ONE_ISLAND_OBJ_3
	object_event 12, 16, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_ONE_ISLAND_OBJ_4 ; BILL
	object_event 16, 12, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_ONE_ISLAND_OBJ_5 ; OLD MAN
	object_event 18, 10, SPRITE_SWIMMER_F, STAY, DOWN, TEXT_ONE_ISLAND_CISSY, OPP_CISSY, 1
	object_event 22, 15, SPRITE_SWIMMER_F, STAY, DOWN, TEXT_ONE_ISLAND_SEVII_TRAINER_1, OPP_SWIMMER_F, 1
def_warps_to ONE_ISLAND
