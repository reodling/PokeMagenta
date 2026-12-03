PatternBush_Script:
	jp EnableAutoTextBoxDrawing
PatternBush_TextPointers:
	def_text_pointers
	dw_const PatternBushT1, TEXT_PATTERN_BUSH_OBJ_1
PatternBushT1:
	text_asm
	ld hl, _PatternBushText1
	call PrintText
	jp TextScriptEnd
