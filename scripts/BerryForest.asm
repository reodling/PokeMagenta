BerryForest_Script:
	jp EnableAutoTextBoxDrawing
BerryForest_TextPointers:
	def_text_pointers
	dw_const BerryForestT1, TEXT_BERRY_FOREST_OBJ_1
BerryForestT1:
	text_asm
	SetEvent EVENT_SEVII_RESCUED_LOSTELLE
	ld hl, _BerryForestText1
	call PrintText
	jp TextScriptEnd
