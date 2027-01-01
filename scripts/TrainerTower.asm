TrainerTower_Script:
	jp EnableAutoTextBoxDrawing

TrainerTower_TextPointers:
	def_text_pointers
	dw_const TrainerTowerDrakeText, TEXT_TRAINER_TOWER_DRAKE
	dw_const TrainerTowerNpc1Text,  TEXT_TRAINER_TOWER_NPC1
	dw_const TrainerTowerNpc2Text,  TEXT_TRAINER_TOWER_NPC2
	dw_const TrainerTowerSignText,  TEXT_TRAINER_TOWER_SIGN

TrainerTowerDrakeText:
	text_asm
	ld a, [wObtainedBadges]
	cp %11111111
	jr nz, .notReady
	ld hl, .AfterText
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

.AfterText:
	text_far _TrainerTowerDrakeAfterText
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
