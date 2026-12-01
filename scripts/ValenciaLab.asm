ValenciaLab_Script:
	jp EnableAutoTextBoxDrawing

ValenciaLab_TextPointers:
	def_text_pointers
	dw_const ValenciaLabIvyText, TEXT_VALENCIALAB_IVY

ValenciaLabIvyText:
	text_asm
	CheckEvent EVENT_GOT_OLD_SEA_MAP
	jr nz, .afterMap
	CheckEvent EVENT_BEAT_ROCKET_WAREHOUSE
	jr z, .needNotes
	CheckEvent EVENT_BEAT_DRAKE
	jr z, .needDrake
	SetEvent EVENT_GOT_OLD_SEA_MAP
	ld hl, .GiveMapText
	call PrintText
	jp TextScriptEnd
.needNotes
	ld hl, .NeedNotesText
	call PrintText
	jp TextScriptEnd
.needDrake
	ld hl, .NeedDrakeText
	call PrintText
	jp TextScriptEnd
.afterMap
	ld hl, .AfterMapText
	call PrintText
	jp TextScriptEnd

.NeedNotesText:
	text_far _ValenciaLabIvyNeedNotesText
	text_end
.NeedDrakeText:
	text_far _ValenciaLabIvyNeedDrakeText
	text_end
.GiveMapText:
	text_far _ValenciaLabIvyGiveMapText
	sound_get_key_item
	text_end
.AfterMapText:
	text_far _ValenciaLabIvyAfterMapText
	text_end
