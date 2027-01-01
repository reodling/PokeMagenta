OneIsland_Script:
	jp EnableAutoTextBoxDrawing
OneIsland_TextPointers:
	def_text_pointers
	dw_const OneIslandT1, TEXT_ONE_ISLAND_OBJ_1
	dw_const OneIslandT2, TEXT_ONE_ISLAND_OBJ_2
	dw_const OneIslandT3, TEXT_ONE_ISLAND_OBJ_3
	dw_const OneIslandT4, TEXT_ONE_ISLAND_OBJ_4
	dw_const OneIslandT5, TEXT_ONE_ISLAND_OBJ_5
	dw_const OneIslandCissyText, TEXT_ONE_ISLAND_CISSY
	dw_const SeviiOneIslandTrainer1Text, TEXT_ONE_ISLAND_SEVII_TRAINER_1
	dw_const OneIslandSignText, TEXT_ONE_ISLAND_SIGN
	dw_const OneIslandNetCenterSignText, TEXT_ONE_ISLAND_NET_CENTER_SIGN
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
OneIslandT4:
	text_far _OneIslandBillText
	text_end
OneIslandT5:
	text_far _OneIslandOldManText
	text_end

OneIslandTrainerHeaders:
	def_trainers 6
CissyTrainerHeader:
	trainer EVENT_BEAT_ORANGE_CISSY, 0, OneIslandCissyBattleText, OneIslandCissyEndBattleText, OneIslandCissyAfterBattleText
SeviiOneIslandTrainer1Header:
	trainer EVENT_BEAT_SEVII_ONE_ISLAND, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

OneIslandCissyText:
	text_asm
	CheckEvent EVENT_ORANGE_MINIGAME_CISSY
	jr nz, .ready
	ld hl, .SurfFirstText
	call PrintText
	jp TextScriptEnd
.ready
	ld hl, CissyTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd

.SurfFirstText:
	text_far _OneIslandCissySurfFirstText
	text_end

OneIslandCissyBattleText:
	text_far _OneIslandCissyBattleText
	text_end

OneIslandCissyEndBattleText:
	text_far _OneIslandCissyEndBattleText
	text_end

OneIslandCissyAfterBattleText:
	text_far _OneIslandCissyAfterBattleText
	text_end

SeviiOneIslandTrainer1Text:
	text_asm
	ld hl, SeviiOneIslandTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd
