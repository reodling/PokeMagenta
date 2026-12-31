SevenIsland_Script:
	jp EnableAutoTextBoxDrawing
SevenIsland_TextPointers:
	def_text_pointers
	dw_const SevenIslandT1, TEXT_SEVEN_ISLAND_OBJ_1
	dw_const SevenIslandT2, TEXT_SEVEN_ISLAND_OBJ_2
	dw_const SevenIslandT3, TEXT_SEVEN_ISLAND_OBJ_3
	dw_const SevenIslandT4, TEXT_SEVEN_ISLAND_OBJ_4
	dw_const SevenIslandSignText, TEXT_SEVEN_ISLAND_SIGN
SevenIslandT1:
	text_asm
	ld hl, _SevenIslandText1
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
SevenIslandT2:
	text_far _SevenIslandText2
	text_end
SevenIslandT3:
	text_far _SevenIslandText3
	text_end

SevenIslandT4:
	text_far _SevenIslandText4
	text_end

SevenIslandSignText:
	text_far _SevenIslandSignText
	text_end
