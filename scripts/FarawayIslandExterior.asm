FarawayIslandExterior_Script:
	jp EnableAutoTextBoxDrawing
FarawayIslandExterior_TextPointers:
	def_text_pointers
	dw_const FarawayExtSailorText, TEXT_FARAWAYEXT_SAILOR
FarawayExtSailorText:
	text_asm
	ld hl, .PromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .stay
	ld a, ORANGE_EAST_SEA
	ld [wDestinationMap], a
	ld hl, wStatusFlags6
	set BIT_FLY_OR_DUNGEON_WARP, [hl]
	set BIT_NO_MENU_BUTTON_SOUND, [hl]
	ld a, SFX_GO_OUTSIDE
	call PlaySound
	call WaitForSoundToFinish
	jp TextScriptEnd
.stay
	ld hl, .StayText
	call PrintText
	jp TextScriptEnd
.PromptText:
	text_far _FarawayExtSailorPromptText
	text_end
.StayText:
	text_far _FarawayExtSailorStayText
	text_end
