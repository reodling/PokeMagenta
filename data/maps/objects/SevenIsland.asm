object_const_def
const_export SEVEN_ISLAND_OBJ_1
const_export SEVEN_ISLAND_OBJ_2
const_export SEVEN_ISLAND_OBJ_3
const_export SEVEN_ISLAND_OBJ_4

SevenIsland_Object:
db $0f ; border block
def_warp_events
	warp_event  5,  5, SEVII_POKECENTER, 1
	warp_event 15, 20, SEVAULT_CANYON, 1
	warp_event 18,  5, ORANGE_TOWER, 1
	warp_event 19,  5, ORANGE_TOWER, 2

	def_bg_events
	bg_event 13,  7, TEXT_SEVEN_ISLAND_SIGN

	def_object_events
	object_event  7, 18, SPRITE_COOLTRAINER_M, STAY, LEFT, SEVEN_ISLAND_OBJ_1 ; Swords Dance tutor
	object_event  9,  7, SPRITE_SUPER_NERD, STAY, DOWN, SEVEN_ISLAND_OBJ_2 ; Old Woman (substitute)
	object_event 15,  5, SPRITE_YOUNGSTER, STAY, RIGHT, SEVEN_ISLAND_OBJ_3 ; Scientist (substitute)
	object_event 20, 12, SPRITE_BEAUTY, STAY, DOWN, TEXT_SEVEN_ISLAND_OBJ_4
	object_event 22, 15, SPRITE_GENTLEMAN, STAY, DOWN, TEXT_SEVEN_ISLAND_SEVII_TRAINER_1, OPP_GENTLEMAN, 6
	object_event 27, 15, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_SEVEN_ISLAND_SEVII_TRAINER_2, OPP_COOLTRAINER_F, 12
	object_event 32, 15, SPRITE_GUARD, STAY, DOWN, TEXT_SEVEN_ISLAND_SEVII_TRAINER_3, OPP_SOLDIER, 4
	object_event 37, 15, SPRITE_GUARD, STAY, DOWN, TEXT_SEVEN_ISLAND_SEVII_TRAINER_4, OPP_SOLDIER, 4
