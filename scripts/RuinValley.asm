RuinValley_Script:
	jp EnableAutoTextBoxDrawing

RuinValley_TextPointers:
	def_text_pointers
	dw_const RuinValleyT1, TEXT_RUIN_VALLEY_OBJ_1
	dw_const RuinValleyT2, TEXT_RUIN_VALLEY_OBJ_2
	dw_const RuinValleyT3, TEXT_RUIN_VALLEY_OBJ_3
	dw_const RuinValleyT4, TEXT_RUIN_VALLEY_OBJ_4
	dw_const RuinValleyT5, TEXT_RUIN_VALLEY_OBJ_5
	dw_const RuinValleyT6, TEXT_RUIN_VALLEY_OBJ_6
	dw_const RuinValleyShrineText, TEXT_RUIN_VALLEY_SHRINE
RuinValleyT1:
	SetEvent EVENT_SEVII_GIDEON_STOLE_SAPPHIRE
	text_far _RuinValleyText1
	text_end
RuinValleyT2:
	text_far _RuinValleyText2
	text_end
RuinValleyT3:
	text_far _RuinValleyText3
	text_end
RuinValleyT4:
	text_far _RuinValleyText4
	text_end
RuinValleyT5:
	text_far _RuinValleyText5
	text_end
RuinValleyT6:
	text_far _RuinValleyText6
	text_end

RuinValleyShrineText:
	text_far _RuinValleyShrineText
	text_end
