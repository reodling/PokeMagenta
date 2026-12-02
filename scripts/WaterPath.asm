WaterPath_Script:
	jp EnableAutoTextBoxDrawing
WaterPath_TextPointers:
	def_text_pointers
	dw_const WaterPathT1, TEXT_WATER_PATH_OBJ_1
	dw_const WaterPathT2, TEXT_WATER_PATH_OBJ_2
WaterPathT1:
	text_far _WaterPathText1
	text_end
WaterPathT2:
	text_far _WaterPathText2
	text_end
