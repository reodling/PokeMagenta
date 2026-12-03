BirthIsland_Script:
	jp EnableAutoTextBoxDrawing
BirthIsland_TextPointers:
	def_text_pointers
	dw_const BirthIslandT1, TEXT_BIRTH_ISLAND_OBJ_1
BirthIslandT1:
	text_asm
	farcall SeagallopFerryMenu
	jp TextScriptEnd

SeagallopFerryMenu::
ld hl, _OneIslandText1
call PrintText
call YesNoChoice
ld a, [wCurrentMenuItem]
and a
ret nz
ld a, VERMILION_CITY
ld [wDestinationMap], a
ld hl, wStatusFlags6
set BIT_FLY_OR_DUNGEON_WARP, [hl]
set BIT_NO_MENU_BUTTON_SOUND, [hl]
ld a, SFX_GO_OUTSIDE
call PlaySound
jp WaitForSoundToFinish
