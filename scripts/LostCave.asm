LostCave_Script:
	jp EnableAutoTextBoxDrawing
LostCave_TextPointers:
	def_text_pointers
	dw_const LostCaveT1, TEXT_LOST_CAVE_OBJ_1
	dw_const LostCaveT2, TEXT_LOST_CAVE_OBJ_2
LostCaveT1:
	text_far _LostCaveText1
	text_end
LostCaveT2:
	text_far _LostCaveText2
	text_end
