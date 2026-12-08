TwoIsland_Script:
	jp EnableAutoTextBoxDrawing
TwoIsland_TextPointers:
	def_text_pointers
	dw_const TwoIslandT1, TEXT_TWO_ISLAND_OBJ_1
	dw_const TwoIslandT2, TEXT_TWO_ISLAND_OBJ_2
TwoIslandT1:
	text_asm
	ld hl, _TwoIslandText1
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
TwoIslandT2:
	text_far _TwoIslandText2
	text_end
