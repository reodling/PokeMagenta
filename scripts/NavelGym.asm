NavelGym_Script:
	call EnableAutoTextBoxDrawing
	ld hl, NavelGym_ScriptPointers
	ld a, [wDannyGymCurScript]
	jp CallFunctionInTable

NavelGym_ScriptPointers:
	def_script_pointers
	dw_const NavelGymDefaultScript,    SCRIPT_NAVELGYM_DEFAULT
	dw_const NavelGymPostBattleScript, SCRIPT_NAVELGYM_POST_BATTLE

NavelGymDefaultScript:
	ret

NavelGymPostBattleScript:
	ld a, [wIsInBattle]
	cp $ff
	jr z, .reset
	SetEvent EVENT_BEAT_DANNY
	ld a, TEXT_NAVELGYM_DANNY_AFTER
	ldh [hTextID], a
	call DisplayTextID
.reset
	xor a
	ld [wJoyIgnore], a
	ld [wDannyGymCurScript], a
	ret

NavelGym_TextPointers:
	def_text_pointers
	dw_const NavelGymDannyText,      TEXT_NAVELGYM_DANNY
	dw_const NavelGymDannyAfterText, TEXT_NAVELGYM_DANNY_AFTER

NavelGymDannyText:
	text_asm
	CheckEvent EVENT_BEAT_DANNY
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
	ld a, OPP_DANNY
	ld [wCurOpponent], a
	ld a, 1
	ld [wTrainerNo], a
	ld a, SCRIPT_NAVELGYM_POST_BATTLE
	ld [wDannyGymCurScript], a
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
	text_far _NavelGymIntroText
	text_end
.MiniText:
	text_far _NavelGymMiniText
	text_end
.BattleStartText:
	text_far _NavelGymBattleStartText
	text_end
.EndBattleText:
	text_far _NavelGymEndBattleText
	text_end
.DeclinedText:
	text_far _NavelGymDeclinedText
	text_end
.AfterText:
	text_far _NavelGymAfterText
	text_end

NavelGymDannyAfterText:
	text_far _NavelGymAfterText
	text_end
