WaterLabyrinth_Script:
	jp EnableAutoTextBoxDrawing

WaterLabyrinth_TextPointers:
	def_text_pointers
	dw_const WaterLabyrinthT1, TEXT_WATER_LABYRINTH_OBJ_1
	dw_const WaterLabyrinthT2, TEXT_WATER_LABYRINTH_OBJ_2
WaterLabyrinthT1:
	text_far _WaterLabyrinthText1
	text_end
WaterLabyrinthT2:
	text_far _WaterLabyrinthText2
	text_end
