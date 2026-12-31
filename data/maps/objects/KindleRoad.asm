KindleRoad_Object:
db $2c ; border block
def_warp_events
	warp_event 13, 13, SEVII_POKECENTER, 1
	def_object_events
	object_event 11, 32, SPRITE_GIRL, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_1 ; Maria (using Girl sprite)
	object_event 17, 13, SPRITE_GIRL, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_2 ; Abigail (using Girl sprite)
	object_event  7, 39, SPRITE_FISHER, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_3 ; Finn (fisher)
	object_event 19, 105, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_4 ; Sharon (cool trainer)
	object_event 18, 64, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_5 ; Tanya (cool trainer)
	object_event 16, 64, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_6 ; Shea (youngster)
	object_event 11, 64, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_7 ; Hugh (youngster)
	object_event 11, 89, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_8 ; Bryce (youngster)
	object_event  9, 108, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_9 ; Claire (cool trainer)
	object_event  8, 68, SPRITE_GIRL, STAY, DOWN, TEXT_KINDLE_ROAD_OBJ_10 ; Kia (using Girl sprite)
