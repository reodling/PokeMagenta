MikanGym_Script:
	call EnableAutoTextBoxDrawing
	ld hl, MikanGym_ScriptPointers
	ld a, [wMikanGymCurScript]
	jp CallFunctionInTable

MikanGym_ScriptPointers:
	def_script_pointers
	dw_const MikanGymDefaultScript,    SCRIPT_MIKANGYM_DEFAULT
	dw_const MikanGymPostBattleScript, SCRIPT_MIKANGYM_POST_BATTLE

MikanGymDefaultScript:
	ret

MikanGymPostBattleScript:
	ld a, [wIsInBattle]
	cp $ff
	jr z, .reset
	SetEvent EVENT_BEAT_CISSY
	ld a, TEXT_MIKANGYM_CISSY_AFTER
	ldh [hTextID], a
	call DisplayTextID
.reset
	xor a
	ld [wJoyIgnore], a
	ld [wMikanGymCurScript], a
	ret

MikanGym_TextPointers:
	def_text_pointers
	dw_const MikanGymCissyText,      TEXT_MIKANGYM_CISSY
	dw_const MikanGymGymGuideText,   TEXT_MIKANGYM_GYM_GUIDE
	dw_const MikanGymCissyAfterText, TEXT_MIKANGYM_CISSY_AFTER

MikanGymCissyText:
	text_asm
	CheckEvent EVENT_BEAT_CISSY
	jr nz, .afterBeat
	ld hl, .IntroText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .declined
	ld hl, .StartSurfText
	call PrintText
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	farcall SurfingClefairyMinigame
	ld hl, .BattleStartText
	call PrintText
	ld hl, .EndBattleText
	ld de, .EndBattleText
	call SaveEndBattleTextPointers
	ld a, OPP_CISSY
	ld [wCurOpponent], a
	ld a, 1
	ld [wTrainerNo], a
	ld a, SCRIPT_MIKANGYM_POST_BATTLE
	ld [wMikanGymCurScript], a
	jp TextScriptEnd
.declined
	ld hl, .DeclinedText
	call PrintText
	jp TextScriptEnd
.afterBeat
	ld hl, .AfterText
	call PrintText
	jp TextScriptEnd

.IntroText:
	text_far _MikanGymCissyIntroText
	text_end
.StartSurfText:
	text_far _MikanGymCissyStartSurfText
	text_end
.BattleStartText:
	text_far _MikanGymCissyBattleStartText
	text_end
.EndBattleText:
	text_far _MikanGymCissyEndBattleText
	text_end
.DeclinedText:
	text_far _MikanGymCissyDeclinedText
	text_end
.AfterText:
	text_far _MikanGymCissyAfterText
	text_end

MikanGymCissyAfterText:
	text_far _MikanGymCissyAfterText
	text_end

MikanGymGymGuideText:
	text_far _MikanGymGymGuideText
	text_end
