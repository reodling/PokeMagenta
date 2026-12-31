object_const_def
const_export SEVEN_ISLAND_OBJ_1
const_export SEVEN_ISLAND_OBJ_2
const_export SEVEN_ISLAND_OBJ_3

SevenIsland_Object:
db $0f ; border block
def_warp_events
	warp_event  5,  5, ONE_ISLAND_PC, 1
def_object_events
	object_event  7, 18, SPRITE_COOLTRAINER_M, STAY, LEFT, SEVEN_ISLAND_OBJ_1 ; Swords Dance tutor
	object_event  9,  7, SPRITE_SUPER_NERD, STAY, DOWN, SEVEN_ISLAND_OBJ_2 ; Old Woman (substitute)
	object_event 15,  5, SPRITE_YOUNGSTER, STAY, RIGHT, SEVEN_ISLAND_OBJ_3 ; Scientist (substitute)
