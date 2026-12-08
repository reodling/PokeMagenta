KindleRoad_Script:
	jp EnableAutoTextBoxDrawing
KindleRoad_TextPointers:
	def_text_pointers
	dw_const KindleRoadT1, TEXT_KINDLE_ROAD_OBJ_1
	dw_const KindleRoadT2, TEXT_KINDLE_ROAD_OBJ_2
KindleRoadT1:
	text_far _KindleRoadText1
	text_end
KindleRoadT2:
	text_far _KindleRoadText2
	text_end
