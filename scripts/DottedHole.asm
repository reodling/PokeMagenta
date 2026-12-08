DottedHole_Script:
	jp EnableAutoTextBoxDrawing
DottedHole_TextPointers:
	def_text_pointers
	dw_const DottedHoleT1, TEXT_DOTTED_HOLE_OBJ_1
	dw_const DottedHoleT2, TEXT_DOTTED_HOLE_OBJ_2
DottedHoleT1:
	text_far _DottedHoleText1
	text_end
DottedHoleT2:
	text_far _DottedHoleText2
	text_end
