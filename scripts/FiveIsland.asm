FiveIsland_Script:
	jp EnableAutoTextBoxDrawing
FiveIsland_TextPointers:
	def_text_pointers
	dw_const FiveIslandT1, TEXT_FIVE_ISLAND_OBJ_1
	dw_const FiveIslandT2, TEXT_FIVE_ISLAND_OBJ_2
	dw_const FiveIslandT3, TEXT_FIVE_ISLAND_OBJ_3
	dw_const FiveIslandT4, TEXT_FIVE_ISLAND_OBJ_4
	dw_const FiveIslandSignText, TEXT_FIVE_ISLAND_SIGN
	dw_const FiveIslandLuanaText, TEXT_FIVE_ISLAND_LUANA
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
	text_far _FiveIsleMeadowText1
	text_end
FiveIslandT4:
	text_far _FiveIsleMeadowText2
	text_end
FiveIslandSignText:
	text_far _FiveIsleMeadowSignText
	text_end

FiveIslandTrainerHeaders:
	def_trainers 5
LuanaTrainerHeader:
	trainer EVENT_BEAT_ORANGE_LUANA, 0, FiveIslandLuanaBattleText, FiveIslandLuanaEndBattleText, FiveIslandLuanaAfterBattleText
	db -1 ; end

FiveIslandLuanaText:
	text_asm
	ld hl, LuanaTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd

FiveIslandLuanaBattleText:
	text_far _FiveIslandLuanaBattleText
	text_end

FiveIslandLuanaEndBattleText:
	text_far _FiveIslandLuanaEndBattleText
	text_end

FiveIslandLuanaAfterBattleText:
	text_far _FiveIslandLuanaAfterBattleText
	text_end
