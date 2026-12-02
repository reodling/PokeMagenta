OneIsland_Script:
	jp EnableAutoTextBoxDrawing
OneIsland_TextPointers:
	def_text_pointers
	dw_const OneIslandT1, TEXT_ONE_ISLAND_OBJ_1
	dw_const OneIslandT2, TEXT_ONE_ISLAND_OBJ_2
	dw_const OneIslandT3, TEXT_ONE_ISLAND_OBJ_3
OneIslandT1:
	text_asm
	ld hl, _OneIslandText1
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
OneIslandT2:
	text_far _OneIslandText2
	text_end
OneIslandT3:
	text_far _OneIslandText3
	text_end
