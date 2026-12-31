SevaultCanyon_Script:
	jp EnableAutoTextBoxDrawing
SevaultCanyon_TextPointers:
	def_text_pointers
	dw_const SevaultCanyonT1, TEXT_SEVAULT_CANYON_OBJ_1
	dw_const SevaultCanyonT2, TEXT_SEVAULT_CANYON_OBJ_2
	dw_const SevaultCanyonT3, TEXT_SEVAULT_CANYON_OBJ_3
	dw_const SevaultCanyonT4, TEXT_SEVAULT_CANYON_OBJ_4
	dw_const SevaultCanyonSignText, TEXT_SEVAULT_CANYON_SIGN
SevaultCanyonT1:
	text_far _SevaultCanyonText1
	text_end
SevaultCanyonT2:
	text_far _SevaultCanyonText2
	text_end

SevaultCanyonT3:
	text_far _TanobyRuinsText1
	text_end

SevaultCanyonT4:
	text_far _TanobyRuinsText2
	text_end

SevaultCanyonSignText:
	text_far _TanobyRuinsSignText
	text_end
