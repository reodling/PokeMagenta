ThreeIsland_Script:
	jp EnableAutoTextBoxDrawing
ThreeIsland_TextPointers:
	def_text_pointers
	dw_const ThreeIslandT1, TEXT_THREE_ISLAND_OBJ_1
	dw_const ThreeIslandT2, TEXT_THREE_ISLAND_OBJ_2
	dw_const ThreeIslandT3, TEXT_THREE_ISLAND_OBJ_3
	dw_const ThreeIslandT4, TEXT_THREE_ISLAND_OBJ_4
	dw_const ThreeIslandT5, TEXT_THREE_ISLAND_OBJ_5
	dw_const ThreeIslandT6, TEXT_THREE_ISLAND_OBJ_6
	dw_const ThreeIslandT7, TEXT_THREE_ISLAND_OBJ_7
	dw_const ThreeIslandT8, TEXT_THREE_ISLAND_OBJ_8
	dw_const ThreeIslandT9, TEXT_THREE_ISLAND_OBJ_9
	dw_const ThreeIslandRudyText, TEXT_THREE_ISLAND_RUDY
	dw_const ThreeIslandSignText, TEXT_THREE_ISLAND_SIGN
ThreeIslandT1:
	text_asm
	ld hl, _ThreeIslandText1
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
ThreeIslandT2:
	text_far _ThreeIslandText2
	text_end
ThreeIslandT3:
	text_far _ThreeIslandText3
	text_end
ThreeIslandT4:
	text_far _ThreeIslandText4
	text_end
ThreeIslandT5:
	text_far _ThreeIslandText5
	text_end
ThreeIslandT6:
	text_far _ThreeIslandText6
	text_end
ThreeIslandT7:
	text_far _ThreeIslandText7
	text_end

ThreeIslandT8:
	text_far _BondBridgeText1
	text_end

ThreeIslandT9:
	text_far _BondBridgeText2
	text_end

ThreeIslandSignText:
	text_far _BondBridgeSignText
	text_end

ThreeIslandTrainerHeaders:
	def_trainers 0
RudyTrainerHeader:
	trainer EVENT_BEAT_ORANGE_RUDY, 0, ThreeIslandRudyBattleText, ThreeIslandRudyEndBattleText, ThreeIslandRudyAfterBattleText
	db -1 ; end

ThreeIslandRudyText:
	text_asm
	ld hl, RudyTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd

ThreeIslandRudyBattleText:
	text_far _ThreeIslandRudyBattleText
	text_end

ThreeIslandRudyEndBattleText:
	text_far _ThreeIslandRudyEndBattleText
	text_end

ThreeIslandRudyAfterBattleText:
	text_far _ThreeIslandRudyAfterBattleText
	text_end
