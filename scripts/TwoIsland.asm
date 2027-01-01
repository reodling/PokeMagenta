TwoIsland_Script:
	jp EnableAutoTextBoxDrawing
TwoIsland_TextPointers:
	def_text_pointers
	dw_const TwoIslandT1, TEXT_TWO_ISLAND_OBJ_1
	dw_const TwoIslandT2, TEXT_TWO_ISLAND_OBJ_2
	dw_const TwoIslandT3, TEXT_TWO_ISLAND_OBJ_3
	dw_const TwoIslandT4, TEXT_TWO_ISLAND_OBJ_4
	dw_const TwoIslandT5, TEXT_TWO_ISLAND_OBJ_5
	dw_const TwoIslandT6, TEXT_TWO_ISLAND_OBJ_6
	dw_const TwoIslandT7, TEXT_TWO_ISLAND_OBJ_7
	dw_const TwoIslandT8, TEXT_TWO_ISLAND_OBJ_8
	dw_const TwoIslandT9, TEXT_TWO_ISLAND_OBJ_9
	dw_const TwoIslandT10, TEXT_TWO_ISLAND_OBJ_10
	dw_const TwoIslandSignText, TEXT_TWO_ISLAND_SIGN
	dw_const TwoIslandJoyfulSignText, TEXT_TWO_ISLAND_JOYFUL_SIGN
	dw_const TwoIslandFastCurrentSignText, TEXT_TWO_ISLAND_FAST_CURRENT_SIGN
	dw_const TwoIslandRudyText, TEXT_TWO_ISLAND_RUDY
	dw_const TwoIslandCapeBrinkSignText, TEXT_TWO_ISLAND_CAPE_BRINK_SIGN
	dw_const TwoIslandJoyfulHostText, TEXT_TWO_ISLAND_JOYFUL_HOST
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
TwoIslandT3:
	text_far _TwoIslandText3
	text_end
TwoIslandT4:
	text_far _TwoIslandText4
	text_end
TwoIslandT5:
	text_far _TwoIslandText5
	text_end
TwoIslandT6:
	text_far _TwoIslandText6
	text_end
TwoIslandT7:
	text_far _TwoIslandText7
	text_end
TwoIslandT8:
	text_far _TwoIslandText8
	text_end
TwoIslandT9:
	text_far _TwoIslandText9
	text_end

TwoIslandT10:
	text_far _CapeBrinkText1
	text_end

TwoIslandCapeBrinkSignText:
	text_far _CapeBrinkSignText
	text_end

TwoIslandTrainerHeaders:
	def_trainers 0
RudyTrainerHeader:
	trainer EVENT_BEAT_ORANGE_RUDY, 0, TwoIslandRudyBattleText, TwoIslandRudyEndBattleText, TwoIslandRudyAfterBattleText
	db -1 ; end

TwoIslandRudyText:
	text_asm
	CheckEvent EVENT_SEVII_RESCUED_LOSTELLE
	jr z, .lostelle
	ld hl, RudyTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd
.lostelle
	ld hl, .RudyLostelleText
	call PrintText
	jp TextScriptEnd

.RudyLostelleText:
	text_far _TwoIslandRudyLostelleText
	text_end

TwoIslandRudyBattleText:
	text_far _TwoIslandRudyBattleText
	text_end

TwoIslandRudyEndBattleText:
	text_far _TwoIslandRudyEndBattleText
	text_end

TwoIslandRudyAfterBattleText:
	text_far _TwoIslandRudyAfterBattleText
	text_end

TwoIslandJoyfulHostText:
	text_asm
	ld hl, _TwoIslandJoyfulIntroText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .done
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	farcall OrangeCrewMinigame_Rudy
.done
	jp TextScriptEnd
