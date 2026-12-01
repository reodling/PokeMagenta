TrovitaGym_Script:
	call EnableAutoTextBoxDrawing
	ld hl, TrovitaGym_ScriptPointers
	ld a, [wRudyGymCurScript]
	jp CallFunctionInTable

TrovitaGym_ScriptPointers:
	def_script_pointers
	dw_const TrovitaGymDefaultScript,    SCRIPT_TROVITAGYM_DEFAULT
	dw_const TrovitaGymPostBattleScript, SCRIPT_TROVITAGYM_POST_BATTLE

TrovitaGymDefaultScript:
	ret

TrovitaGymPostBattleScript:
	ld a, [wIsInBattle]
	cp $ff
	jr z, .reset
	SetEvent EVENT_BEAT_RUDY
	ld a, TEXT_TROVITAGYM_RUDY_AFTER
	ldh [hTextID], a
	call DisplayTextID
.reset
	xor a
	ld [wJoyIgnore], a
	ld [wRudyGymCurScript], a
	ret

TrovitaGym_TextPointers:
	def_text_pointers
	dw_const TrovitaGymRudyText,      TEXT_TROVITAGYM_RUDY
	dw_const TrovitaGymRudyAfterText, TEXT_TROVITAGYM_RUDY_AFTER

TrovitaGymRudyText:
	text_asm
	CheckEvent EVENT_BEAT_RUDY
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
	ld a, OPP_RUDY
	ld [wCurOpponent], a
	ld a, 1
	ld [wTrainerNo], a
	ld a, SCRIPT_TROVITAGYM_POST_BATTLE
	ld [wRudyGymCurScript], a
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
	text_far _TrovitaGymIntroText
	text_end
.MiniText:
	text_far _TrovitaGymMiniText
	text_end
.BattleStartText:
	text_far _TrovitaGymBattleStartText
	text_end
.EndBattleText:
	text_far _TrovitaGymEndBattleText
	text_end
.DeclinedText:
	text_far _TrovitaGymDeclinedText
	text_end
.AfterText:
	text_far _TrovitaGymAfterText
	text_end

TrovitaGymRudyAfterText:
	text_far _TrovitaGymAfterText
	text_end
