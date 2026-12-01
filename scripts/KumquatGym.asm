KumquatGym_Script:
	call EnableAutoTextBoxDrawing
	ld hl, KumquatGym_ScriptPointers
	ld a, [wLuanaGymCurScript]
	jp CallFunctionInTable

KumquatGym_ScriptPointers:
	def_script_pointers
	dw_const KumquatGymDefaultScript,    SCRIPT_KUMQUATGYM_DEFAULT
	dw_const KumquatGymPostBattleScript, SCRIPT_KUMQUATGYM_POST_BATTLE

KumquatGymDefaultScript:
	ret

KumquatGymPostBattleScript:
	ld a, [wIsInBattle]
	cp $ff
	jr z, .reset
	SetEvent EVENT_BEAT_LUANA
	ld a, TEXT_KUMQUATGYM_LUANA_AFTER
	ldh [hTextID], a
	call DisplayTextID
.reset
	xor a
	ld [wJoyIgnore], a
	ld [wLuanaGymCurScript], a
	ret

KumquatGym_TextPointers:
	def_text_pointers
	dw_const KumquatGymLuanaText,      TEXT_KUMQUATGYM_LUANA
	dw_const KumquatGymLuanaAfterText, TEXT_KUMQUATGYM_LUANA_AFTER

KumquatGymLuanaText:
	text_asm
	CheckEvent EVENT_BEAT_LUANA
	jr nz, .afterBeat
	ld hl, .IntroText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .declined
	ld hl, .MiniText
	call PrintText
	ld c, 45
	call DelayFrames
	ld a, SFX_GET_ITEM_1
	call PlaySound
	call WaitForSoundToFinish
	ld hl, .BattleStartText
	call PrintText
	ld hl, .EndBattleText
	ld de, .EndBattleText
	call SaveEndBattleTextPointers
	ld a, OPP_LUANA
	ld [wCurOpponent], a
	ld a, 1
	ld [wTrainerNo], a
	ld a, SCRIPT_KUMQUATGYM_POST_BATTLE
	ld [wLuanaGymCurScript], a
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
	text_far _KumquatGymIntroText
	text_end
.MiniText:
	text_far _KumquatGymMiniText
	text_end
.BattleStartText:
	text_far _KumquatGymBattleStartText
	text_end
.EndBattleText:
	text_far _KumquatGymEndBattleText
	text_end
.DeclinedText:
	text_far _KumquatGymDeclinedText
	text_end
.AfterText:
	text_far _KumquatGymAfterText
	text_end

KumquatGymLuanaAfterText:
	text_far _KumquatGymAfterText
	text_end
