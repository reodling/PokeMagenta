PummeloStadium_Script:
	call EnableAutoTextBoxDrawing
	ld hl, PummeloStadium_ScriptPointers
	ld a, [wPummeloStadiumCurScript]
	jp CallFunctionInTable

PummeloStadium_ScriptPointers:
	def_script_pointers
	dw_const PummeloStadiumDefaultScript,    SCRIPT_PUMMELOSTADIUM_DEFAULT
	dw_const PummeloStadiumPostBattleScript, SCRIPT_PUMMELOSTADIUM_POST_BATTLE

PummeloStadiumDefaultScript:
	ret

PummeloStadiumPostBattleScript:
	ld a, [wIsInBattle]
	cp $ff
	jr z, .reset
	SetEvent EVENT_BEAT_DRAKE
	ld a, TEXT_PUMMELOSTADIUM_DRAKE_AFTER
	ldh [hTextID], a
	call DisplayTextID
.reset
	xor a
	ld [wJoyIgnore], a
	ld [wPummeloStadiumCurScript], a
	ret

PummeloStadium_TextPointers:
	def_text_pointers
	dw_const PummeloStadiumDrakeText,      TEXT_PUMMELOSTADIUM_DRAKE
	dw_const PummeloStadiumDrakeAfterText, TEXT_PUMMELOSTADIUM_DRAKE_AFTER

PummeloStadiumDrakeText:
	text_asm
	CheckEvent EVENT_BEAT_DRAKE
	jr nz, .afterBeat
	CheckEvent EVENT_BEAT_CISSY
	jr z, .needBadges
	CheckEvent EVENT_BEAT_DANNY
	jr z, .needBadges
	CheckEvent EVENT_BEAT_RUDY
	jr z, .needBadges
	CheckEvent EVENT_BEAT_LUANA
	jr z, .needBadges
	ld hl, .IntroText
	call PrintText
	ld hl, .EndBattleText
	ld de, .EndBattleText
	call SaveEndBattleTextPointers
	ld a, OPP_DRAKE
	ld [wCurOpponent], a
	ld a, 1
	ld [wTrainerNo], a
	ld a, SCRIPT_PUMMELOSTADIUM_POST_BATTLE
	ld [wPummeloStadiumCurScript], a
	jp TextScriptEnd
.needBadges
	ld hl, .NeedBadgesText
	call PrintText
	jp TextScriptEnd
.afterBeat
	ld hl, .AfterText
	call PrintText
	jp TextScriptEnd

.IntroText:
	text_far _PummeloStadiumDrakeIntroText
	text_end
.EndBattleText:
	text_far _PummeloStadiumDrakeEndBattleText
	text_end
.NeedBadgesText:
	text_far _PummeloStadiumDrakeNeedBadgesText
	text_end
.AfterText:
	text_far _PummeloStadiumDrakeAfterText
	text_end

PummeloStadiumDrakeAfterText:
	text_far _PummeloStadiumDrakeAfterText
	text_end
