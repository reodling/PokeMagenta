OutcastIsland_Script:
	jp EnableAutoTextBoxDrawing

OutcastIsland_TextPointers:
	def_text_pointers
	dw_const OutcastIslandT1, TEXT_OUTCAST_ISLAND_OBJ_1
	dw_const OutcastIslandT2, TEXT_OUTCAST_ISLAND_OBJ_2
	dw_const OutcastIslandT3, TEXT_OUTCAST_ISLAND_OBJ_3
	dw_const OutcastIslandT4, TEXT_OUTCAST_ISLAND_OBJ_4
	dw_const OutcastIslandT5, TEXT_OUTCAST_ISLAND_OBJ_5
	dw_const OutcastIslandT6, TEXT_OUTCAST_ISLAND_OBJ_6
OutcastIslandT1:
	text_far _OutcastIslandText1
	text_end
OutcastIslandT2:
	text_far _OutcastIslandText2
	text_end
OutcastIslandT3:
	text_far _OutcastIslandText3
	text_end
OutcastIslandT4:
	text_far _OutcastIslandText4
	text_end
OutcastIslandT5:
	text_far _OutcastIslandText5
	text_end
OutcastIslandT6:
	text_far _OutcastIslandText6
	text_end
