FarawayIslandInterior_Script:
	jp EnableAutoTextBoxDrawing

FarawayIslandInterior_TextPointers:
	def_text_pointers
	dw_const FarawayIslandMewText,  TEXT_FARAWAYISLAND_MEW
	dw_const FarawayIslandSignText, TEXT_FARAWAYISLAND_SIGN

FarawayIslandMewText:
	text_asm
	CheckEvent EVENT_CAUGHT_FARAWAY_MEW
	jr nz, .gone
	ld hl, .CryText
	call PrintText
	ld a, MEW
	call PlayCry
	call WaitForSoundToFinish
	SetEvent EVENT_CAUGHT_FARAWAY_MEW
	ld a, MEW
	ld [wCurOpponent], a
	ld a, 30
	ld [wCurEnemyLevel], a
	jp TextScriptEnd
.gone
	ld hl, .GoneText
	call PrintText
	jp TextScriptEnd

.CryText:
	text_far _FarawayIslandMewCryText
	text_end
.GoneText:
	text_far _FarawayIslandMewGoneText
	text_end

FarawayIslandSignText:
	text_far _FarawayIslandSignText
	text_end
