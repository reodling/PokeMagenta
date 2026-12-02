IcefallCave_Script:
	jp EnableAutoTextBoxDrawing
IcefallCave_TextPointers:
	def_text_pointers
	dw_const IcefallCaveT1, TEXT_ICEFALL_CAVE_OBJ_1
	dw_const IcefallCaveT2, TEXT_ICEFALL_CAVE_OBJ_2
IcefallCaveT1:
	text_far _IcefallCaveText1
	text_end
IcefallCaveT2:
	text_far _IcefallCaveText2
	text_end
