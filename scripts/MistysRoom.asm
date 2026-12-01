MISTYSROOM_Script:
	call MISTYShowOrHideExitBlock
	call EnableAutoTextBoxDrawing
	ld hl, MISTYSROOMTrainerHeaders
	ld de, MISTYSROOM_ScriptPointers
	ld a, [wMISTYSROOMCurScript]
	call ExecuteCurMapScriptInTable
	ld [wMISTYSROOMCurScript], a
	ret

MISTYShowOrHideExitBlock:
; Blocks or clears the exit to the next room.
	ld hl, wCurrentMapScriptFlags
	bit BIT_CUR_MAP_LOADED_1, [hl]
	res BIT_CUR_MAP_LOADED_1, [hl]
	ret z
	ld hl, wElite4Flags
	set BIT_STARTED_ELITE_4, [hl]
	CheckEvent EVENT_BEAT_MISTYS_ROOM_TRAINER_0
	jr z, .blockExitToNextRoom
	ld a, $5
	jr .setExitBlock
.blockExitToNextRoom
	ld a, $24
.setExitBlock
	ld [wNewTileBlockID], a
	lb bc, 0, 2
	predef_jump ReplaceTileBlock

ResetMISTYScript:
	xor a ; SCRIPT_MISTYSROOM_DEFAULT
	ld [wMISTYSROOMCurScript], a
	ret

MISTYSROOM_ScriptPointers:
	def_script_pointers
	dw_const MISTYSROOMDefaultScript,             SCRIPT_MISTYSROOM_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_MISTYSROOM_MISTY_START_BATTLE
	dw_const MISTYSROOMMISTYEndBattleScript,    SCRIPT_MISTYSROOM_MISTY_END_BATTLE
	dw_const MISTYSROOMPlayerIsMovingScript,      SCRIPT_MISTYSROOM_PLAYER_IS_MOVING
	dw_const MISTYSROOMNoopScript,                SCRIPT_MISTYSROOM_NOOP

MISTYSROOMNoopScript:
	ret

MISTYScriptWalkIntoRoom:
; Walk six steps upward.
	ld hl, wSimulatedJoypadStatesEnd
	ld a, PAD_UP
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld a, $6
	ld [wSimulatedJoypadStatesIndex], a
	call StartSimulatingJoypadStates
	ld a, SCRIPT_MISTYSROOM_PLAYER_IS_MOVING
	ld [wMISTYSROOMCurScript], a
	ld [wCurMapScript], a
	ret

MISTYSROOMDefaultScript:
	ld hl, MISTYEntranceCoords
	call ArePlayerCoordsInArray
	jp nc, CheckFightingMapTrainers
	xor a
	ldh [hJoyPressed], a
	ldh [hJoyHeld], a
	ld [wSimulatedJoypadStatesEnd], a
	ld [wSimulatedJoypadStatesIndex], a
	ld a, [wCoordIndex]
	cp $3  ; Is player standing one tile above the exit?
	jr c, .stopPlayerFromLeaving
	CheckAndSetEvent EVENT_AUTOWALKED_INTO_MISTYS_ROOM
	jr z, MISTYScriptWalkIntoRoom
.stopPlayerFromLeaving
	ld a, TEXT_MISTYSROOM_DONT_RUN_AWAY
	ldh [hTextID], a
	call DisplayTextID  ; "Don't run away!"
	ld a, PAD_UP
	ld [wSimulatedJoypadStatesEnd], a
	ld a, $1
	ld [wSimulatedJoypadStatesIndex], a
	call StartSimulatingJoypadStates
	ld a, SCRIPT_MISTYSROOM_PLAYER_IS_MOVING
	ld [wMISTYSROOMCurScript], a
	ld [wCurMapScript], a
	ret

MISTYEntranceCoords:
	dbmapcoord  4, 10
	dbmapcoord  5, 10
	dbmapcoord  4, 11
	dbmapcoord  5, 11
	db -1 ; end

MISTYSROOMPlayerIsMovingScript:
	ld a, [wSimulatedJoypadStatesIndex]
	and a
	ret nz
	call Delay3
	xor a
	ld [wJoyIgnore], a
	ld [wMISTYSROOMCurScript], a
	ld [wCurMapScript], a
	ret

MISTYSROOMMISTYEndBattleScript:
	call EndTrainerBattle
	ld a, [wIsInBattle]
	cp LOST_BATTLE
	jp z, ResetMISTYScript
	ld a, TEXT_MISTYSROOM_MISTY
	ldh [hTextID], a
	jp DisplayTextID

MISTYSROOM_TextPointers:
	def_text_pointers
	dw_const MISTYSROOMMISTYText,            TEXT_MISTYSROOM_MISTY
	dw_const MISTYSROOMMISTYDontRunAwayText, TEXT_MISTYSROOM_DONT_RUN_AWAY

MISTYSROOMTrainerHeaders:
	def_trainers
MISTYSROOMTrainerHeader0:
	trainer EVENT_BEAT_MISTYS_ROOM_TRAINER_0, 0, MISTYSROOMMISTYBeforeBattleText, MISTYSROOMMISTYEndBattleText, MISTYSROOMMISTYAfterBattleText
	db -1 ; end

MISTYSROOMMISTYText:
	text_asm
	ld hl, MISTYSROOMTrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

MISTYSROOMMISTYBeforeBattleText:
	text_far _MISTYSROOMMISTYBeforeBattleText
	text_end

MISTYSROOMMISTYEndBattleText:
	text_far _MISTYSROOMMISTYEndBattleText
	text_end

MISTYSROOMMISTYAfterBattleText:
	text_far _MISTYSROOMMISTYAfterBattleText
	text_end

MISTYSROOMMISTYDontRunAwayText:
	text_far _MISTYSROOMMISTYDontRunAwayText
	text_end
