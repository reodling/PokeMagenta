TanobyRuins_Script:
	jp EnableAutoTextBoxDrawing
TanobyRuins_TextPointers:
	def_text_pointers
	dw_const TanobyRuinsT1, TEXT_TANOBY_RUINS_OBJ_1
	dw_const TanobyRuinsT2, TEXT_TANOBY_RUINS_OBJ_2
TanobyRuinsT1:
	text_far _TanobyRuinsText1
	text_end
TanobyRuinsT2:
	text_far _TanobyRuinsText2
	text_end
