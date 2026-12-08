SevaultCanyon_Script:
	jp EnableAutoTextBoxDrawing
SevaultCanyon_TextPointers:
	def_text_pointers
	dw_const SevaultCanyonT1, TEXT_SEVAULT_CANYON_OBJ_1
	dw_const SevaultCanyonT2, TEXT_SEVAULT_CANYON_OBJ_2
SevaultCanyonT1:
	text_far _SevaultCanyonText1
	text_end
SevaultCanyonT2:
	text_far _SevaultCanyonText2
	text_end
