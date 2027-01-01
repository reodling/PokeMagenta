FiveIsland_Script:
	jp EnableAutoTextBoxDrawing
FiveIsland_TextPointers:
	def_text_pointers
	dw_const FiveIslandT1, TEXT_FIVE_ISLAND_OBJ_1
	dw_const FiveIslandT2, TEXT_FIVE_ISLAND_OBJ_2
	dw_const FiveIslandT3, TEXT_FIVE_ISLAND_OBJ_3
	dw_const FiveIslandT4, TEXT_FIVE_ISLAND_OBJ_4
	dw_const FiveIslandLuanaText, TEXT_FIVE_ISLAND_LUANA
	dw_const FiveIslandPicrossHostText, TEXT_FIVE_ISLAND_PICROSS_HOST
	dw_const SeviiFiveIslandTrainer1Text, TEXT_FIVE_ISLAND_SEVII_TRAINER_1
	dw_const SeviiFiveIslandTrainer2Text, TEXT_FIVE_ISLAND_SEVII_TRAINER_2
	dw_const SeviiFiveIslandTrainer3Text, TEXT_FIVE_ISLAND_SEVII_TRAINER_3
	dw_const SeviiFiveIslandTrainer4Text, TEXT_FIVE_ISLAND_SEVII_TRAINER_4
	dw_const SeviiFiveIslandTrainer5Text, TEXT_FIVE_ISLAND_SEVII_TRAINER_5
	dw_const SeviiFiveIslandTrainer6Text, TEXT_FIVE_ISLAND_SEVII_TRAINER_6
	dw_const SeviiFiveIslandTrainer7Text, TEXT_FIVE_ISLAND_SEVII_TRAINER_7
	dw_const SeviiFiveIslandTrainer8Text, TEXT_FIVE_ISLAND_SEVII_TRAINER_8
	dw_const SeviiFiveIslandTrainer9Text, TEXT_FIVE_ISLAND_SEVII_TRAINER_9
	dw_const SeviiFiveIslandTrainer10Text, TEXT_FIVE_ISLAND_SEVII_TRAINER_10
	dw_const FiveIslandSignText, TEXT_FIVE_ISLAND_SIGN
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
SeviiFiveIslandTrainer1Header:
	trainer EVENT_BEAT_SEVII_FIVE_ISLAND_0, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiFiveIslandTrainer2Header:
	trainer EVENT_BEAT_SEVII_FIVE_ISLAND_1, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiFiveIslandTrainer3Header:
	trainer EVENT_BEAT_SEVII_FIVE_ISLAND_2, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiFiveIslandTrainer4Header:
	trainer EVENT_BEAT_SEVII_FIVE_ISLAND_3, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiFiveIslandTrainer5Header:
	trainer EVENT_BEAT_SEVII_FIVE_ISLAND_4, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiFiveIslandTrainer6Header:
	trainer EVENT_BEAT_SEVII_FIVE_ISLAND_5, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiFiveIslandTrainer7Header:
	trainer EVENT_BEAT_SEVII_FIVE_ISLAND_6, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiFiveIslandTrainer8Header:
	trainer EVENT_BEAT_SEVII_FIVE_ISLAND_7, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiFiveIslandTrainer9Header:
	trainer EVENT_BEAT_SEVII_FIVE_ISLAND_8, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiFiveIslandTrainer10Header:
	trainer EVENT_BEAT_SEVII_FIVE_ISLAND_9, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

FiveIslandLuanaText:
	text_asm
	CheckEvent EVENT_ORANGE_MINIGAME_LUANA
	jr z, .picrossFirst
	ld hl, LuanaTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd
.picrossFirst
	ld hl, .LuanaPicrossFirstText
	call PrintText
	jp TextScriptEnd

.LuanaPicrossFirstText:
	text_far _FiveIslandLuanaPicrossFirstText
	text_end

FiveIslandPicrossHostText:
	text_asm
	ld hl, .PicrossIntroText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .done
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	farcall OrangeCrewMinigame_Luana
.done
	jp TextScriptEnd

.PicrossIntroText:
	text_far _FiveIslandPicrossIntroText
	text_end

FiveIslandLuanaBattleText:
	text_far _FiveIslandLuanaBattleText
	text_end

FiveIslandLuanaEndBattleText:
	text_far _FiveIslandLuanaEndBattleText
	text_end

FiveIslandLuanaAfterBattleText:
	text_far _FiveIslandLuanaAfterBattleText
	text_end

SeviiFiveIslandTrainer1Text:
	text_asm
	ld hl, SeviiFiveIslandTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiFiveIslandTrainer2Text:
	text_asm
	ld hl, SeviiFiveIslandTrainer2Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiFiveIslandTrainer3Text:
	text_asm
	ld hl, SeviiFiveIslandTrainer3Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiFiveIslandTrainer4Text:
	text_asm
	ld hl, SeviiFiveIslandTrainer4Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiFiveIslandTrainer5Text:
	text_asm
	ld hl, SeviiFiveIslandTrainer5Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiFiveIslandTrainer6Text:
	text_asm
	ld hl, SeviiFiveIslandTrainer6Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiFiveIslandTrainer7Text:
	text_asm
	ld hl, SeviiFiveIslandTrainer7Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiFiveIslandTrainer8Text:
	text_asm
	ld hl, SeviiFiveIslandTrainer8Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiFiveIslandTrainer9Text:
	text_asm
	ld hl, SeviiFiveIslandTrainer9Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiFiveIslandTrainer10Text:
	text_asm
	ld hl, SeviiFiveIslandTrainer10Header
	call TalkToTrainer
	jp TextScriptEnd
