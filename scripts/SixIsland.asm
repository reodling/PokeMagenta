SixIsland_Script:
	jp EnableAutoTextBoxDrawing
SixIsland_TextPointers:
	def_text_pointers
	dw_const SixIslandT1, TEXT_SIX_ISLAND_OBJ_1
	dw_const SixIslandT2, TEXT_SIX_ISLAND_OBJ_2
SixIslandT1:
	text_asm
	ld hl, _SixIslandText1
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .st
	ld a, VERMILION_CITY
	ld [wDestinationMap], a
	ld hl, wStatusFlags6
	set BIT_FLY_OR_DUNGEON_WARP, [hl]
	set BIT_NO_MENU_BUTTON_SOUND, [hl]
	ld a, SFX_GO_OUTSIDE
	call PlaySound
	call WaitForSoundToFinish
.st
	jp TextScriptEnd
SixIslandT2:
	text_far _SixIslandText2
	text_end
SixIslandT3:
