object_const_def
const_export FOUR_ISLAND_OBJ_1
const_export FOUR_ISLAND_OBJ_2
const_export FOUR_ISLAND_OBJ_3
const_export FOUR_ISLAND_OBJ_4
const_export FOUR_ISLAND_OBJ_5

FourIsland_Object:
db $0f ; border block
def_warp_events
	warp_event  5, 13, SEVII_POKECENTER, 1
	warp_event 32, 13, FOUR_ISLAND_HOUSE, 1
	warp_event 33, 13, FOUR_ISLAND_HOUSE, 2
	warp_event 38, 10, ICEFALL_CAVE, 1
def_object_events
	object_event 16, 13, SPRITE_SUPER_NERD, STAY, DOWN, FOUR_ISLAND_OBJ_1 ; Daycare Man
	object_event 26, 19, SPRITE_GIRL, STAY, LEFT, FOUR_ISLAND_OBJ_2 ; Old Woman (using Girl sprite)
	object_event 36, 13, SPRITE_SUPER_NERD, STAY, DOWN, FOUR_ISLAND_OBJ_3 ; Fat Man (reuse)
	object_event 31, 21, SPRITE_LITTLE_GIRL, STAY, RIGHT, FOUR_ISLAND_OBJ_4 ; Little Girl
	object_event 17,  9, SPRITE_SUPER_NERD, STAY, DOWN, FOUR_ISLAND_OBJ_5 ; Extra NPC
