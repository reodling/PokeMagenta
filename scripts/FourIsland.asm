FourIsland_Script:
	jp EnableAutoTextBoxDrawing
FourIsland_TextPointers:
	def_text_pointers
	dw_const FourIslandT1, TEXT_FOUR_ISLAND_OBJ_1
	dw_const FourIslandT2, TEXT_FOUR_ISLAND_OBJ_2
	dw_const FourIslandT3, TEXT_FOUR_ISLAND_OBJ_3
	dw_const FourIslandT4, TEXT_FOUR_ISLAND_OBJ_4
	dw_const FourIslandT5, TEXT_FOUR_ISLAND_OBJ_5
FourIslandT1:
	text_asm
	ld hl, _FourIslandText1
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
FourIslandT2:
	text_far _FourIslandText2
	text_end
FourIslandT3:
	text_far _FourIslandText3
	text_end
FourIslandT4:
	text_far _FourIslandText4
	text_end
FourIslandT5:
	text_far _FourIslandText5
	text_end
