object_const_def
const_export ONE_ISLAND_OBJ_1
const_export ONE_ISLAND_OBJ_2
const_export ONE_ISLAND_OBJ_3

OneIsland_Object:
db $0b ; border block

def_warp_events
	warp_event   6,  9, ONE_ISLAND_PC, 1
	warp_event 14,  9, SEVII_MART, 1
	warp_event 14,  5, ONE_ISLAND_HOUSE_1, 1
	warp_event 18,  9, ONE_ISLAND_HOUSE_2, 1
	warp_event  8, 11, ONE_ISLAND_HOUSE_3, 1
warp_event   6,  9, ONE_ISLAND_PC, 1
warp_event 14,  9, SEVII_MART, 1

def_bg_events

def_object_events
object_event  8, 12, SPRITE_SAILOR, STAY, DOWN, TEXT_ONE_ISLAND_OBJ_1
object_event 10,  9, SPRITE_GIRL, STAY, DOWN, TEXT_ONE_ISLAND_OBJ_2
object_event 14, 11, SPRITE_COOLTRAINER_M, STAY, LEFT, TEXT_ONE_ISLAND_OBJ_3

def_warps_to ONE_ISLAND
