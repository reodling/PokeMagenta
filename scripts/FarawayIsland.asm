FarawayIsland_Script:
	jp EnableAutoTextBoxDrawing

FarawayIsland_TextPointers:
	def_text_pointers
	dw_const FarawayIslandSailorText, TEXT_FARAWAYISLAND_SAILOR
	dw_const FarawayIslandMewText,    TEXT_FARAWAYISLAND_MEW
	dw_const FarawayIslandSignText,   TEXT_FARAWAYISLAND_SIGN

FarawayIslandSailorText:
	text_asm
	ld hl, .PromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .stay
	ld a, VERMILION_CITY
	ld [wDestinationMap], a
	ld hl, wStatusFlags6
	set BIT_FLY_OR_DUNGEON_WARP, [hl]
	set BIT_NO_MENU_BUTTON_SOUND, [hl]
	ld a, SFX_GO_OUTSIDE
	call PlaySound
	call WaitForSoundToFinish
	jp TextScriptEnd
.stay
	ld hl, .StayText
	call PrintText
	jp TextScriptEnd
.PromptText:
	text_far _FarawayIslandSailorPromptText
	text_end
.StayText:
	text_far _FarawayIslandSailorStayText
	text_end

	def_trainers 3
MewTrainerHeader:
	trainer EVENT_CAUGHT_FARAWAY_MEW, 0, FarawayIslandMewBattleText, FarawayIslandMewBattleText, FarawayIslandMewBattleText
	db -1 ; end

FarawayIslandMewText:
	text_asm
	ld hl, MewTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd

FarawayIslandMewBattleText:
	text_far _FarawayIslandMewCryText
	text_asm
	ld a, MEW
	call PlayCry
	call WaitForSoundToFinish
	jp TextScriptEnd

FarawayIslandSignText:
	text_far _FarawayIslandSignText
	text_end
