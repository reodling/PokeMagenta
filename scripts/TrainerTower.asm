TrainerTower_Script:
	jp EnableAutoTextBoxDrawing

TrainerTower_TextPointers:
	def_text_pointers
	dw_const TrainerTowerDrakeText, TEXT_TRAINER_TOWER_DRAKE
	dw_const TrainerTowerNpc1Text,  TEXT_TRAINER_TOWER_NPC1
	dw_const TrainerTowerNpc2Text,  TEXT_TRAINER_TOWER_NPC2
	dw_const TrainerTowerGauntletText, TEXT_TRAINER_TOWER_GAUNTLET
	dw_const TrainerTowerSignText,  TEXT_TRAINER_TOWER_SIGN

TrainerTowerTrainerHeaders:
	def_trainers 4
DrakeTrainerHeader:
	trainer EVENT_BEAT_ORANGE_DRAKE, 0, TrainerTowerDrakeBattleText, TrainerTowerDrakeEndBattleText, TrainerTowerDrakeAfterBattleText
	db -1 ; end

; Orange League gate: all four prior Orange Crewmembers must be beaten.
TrainerTower_CheckCrewComplete:
	CheckEvent EVENT_BEAT_ORANGE_CISSY
	jr z, .notReady
	CheckEvent EVENT_BEAT_ORANGE_DANNY
	jr z, .notReady
	CheckEvent EVENT_BEAT_ORANGE_RUDY
	jr z, .notReady
	CheckEvent EVENT_BEAT_ORANGE_LUANA
	jr z, .notReady
	ld a, 1
	ret
.notReady
	xor a
	ret

TrainerTowerDrakeText:
	text_asm
	call TrainerTower_CheckCrewComplete
	and a
	jr z, .notReady
	CheckEvent EVENT_ORANGE_MINIGAME_DRAKE
	jr z, .gauntletFirst
	ld hl, DrakeTrainerHeader
	call TalkToTrainer
	jr .done
.gauntletFirst
	ld hl, .GauntletFirstText
	call PrintText
	jr .done
.notReady
	ld hl, .IntroText
	call PrintText
.done
	jp TextScriptEnd

.IntroText:
	text_far _TrainerTowerDrakeText
	text_end

.GauntletFirstText:
	text_far _TrainerTowerDrakeGauntletFirstText
	text_end

TrainerTowerGauntletText:
	text_asm
	call TrainerTower_CheckCrewComplete
	and a
	jr z, .notReady
	ld hl, .GauntletIntroText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .done
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	farcall OrangeCrewMinigame_Drake
.done
	jp TextScriptEnd
.notReady
	ld hl, TrainerTowerDrakeText.IntroText
	call PrintText
	jp TextScriptEnd

.GauntletIntroText:
	text_far _TrainerTowerGauntletIntroText
	text_end

TrainerTowerDrakeBattleText:
	text_far _TrainerTowerDrakeBattleText
	text_end

TrainerTowerDrakeEndBattleText:
	text_far _TrainerTowerDrakeEndBattleText
	text_end

TrainerTowerDrakeAfterBattleText:
	text_far _TrainerTowerDrakeAfterBattleText
	text_end

TrainerTowerNpc1Text:
	text_far _TrainerTowerNpc1Text
	text_end

TrainerTowerNpc2Text:
	text_far _TrainerTowerNpc2Text
	text_end

TrainerTowerSignText:
	text_far _TrainerTowerSignText
	text_end
