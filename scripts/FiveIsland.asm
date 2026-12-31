FiveIsland_Script:
	jp EnableAutoTextBoxDrawing
FiveIsland_TextPointers:
	def_text_pointers
	dw_const FiveIslandT1, TEXT_FIVE_ISLAND_OBJ_1
	dw_const FiveIslandT2, TEXT_FIVE_ISLAND_OBJ_2
FiveIslandT1:
	text_asm
	ld hl, _FiveIslandText1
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
FiveIslandT2:
	text_far _FiveIslandText2
	text_end
FiveIslandT3:
