MtEmberInterior_Script:
	jp EnableAutoTextBoxDrawing
MtEmberInterior_TextPointers:
	def_text_pointers
	dw_const MtEmberInteriorT1, TEXT_MT_EMBER_INTERIOR_OBJ_1
	dw_const MtEmberInteriorT2, TEXT_MT_EMBER_INTERIOR_OBJ_2

MtEmberInteriorT1:
	text_asm
	CheckEvent EVENT_SEVII_FOUND_RUBY
	jr nz, .after
	ld hl, MtEmberInteriorRocketBeforeText
	call PrintText
	jp TextScriptEnd
.after
	ld hl, MtEmberInteriorRocketAfterText
	call PrintText
	jp TextScriptEnd

MtEmberInteriorT2:
	text_asm
	CheckEvent EVENT_SEVII_FOUND_RUBY
	jr nz, .done
	SetEvent EVENT_SEVII_FOUND_RUBY
	ld a, TOGGLE_MT_EMBER_RUBY
	ld [wToggleableObjectIndex], a
	predef HideObject
	ld hl, MtEmberInteriorFoundRubyText
	call PrintText
.done
	jp TextScriptEnd

MtEmberInteriorRocketBeforeText:
	text_far _MtEmberInteriorText1
	text_end

MtEmberInteriorRocketAfterText:
	text_far _MtEmberInteriorRocketAfterText
	text_end

MtEmberInteriorFoundRubyText:
	text_far _MtEmberInteriorFoundRubyText
	text_end
