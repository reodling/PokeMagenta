OrangeTower_Script:
	jp EnableAutoTextBoxDrawing

OrangeTower_TextPointers:
	def_text_pointers
	dw_const OrangeTowerDrakeText, TEXT_ORANGE_TOWER_DRAKE
	dw_const SeviiOrangeTowerTrainer1Text,  TEXT_ORANGE_TOWER_NPC1
	dw_const SeviiOrangeTowerTrainer2Text,  TEXT_ORANGE_TOWER_NPC2
	dw_const OrangeTowerGauntletText, TEXT_ORANGE_TOWER_GAUNTLET
	dw_const SeviiOrangeTowerTrainer3Text, TEXT_ORANGE_TOWER_SEVII_TRAINER_1
	dw_const SeviiOrangeTowerTrainer4Text, TEXT_ORANGE_TOWER_SEVII_TRAINER_2
	dw_const OrangeTowerSignText,  TEXT_ORANGE_TOWER_SIGN

OrangeTowerTrainerHeaders:
	def_trainers 4
DrakeTrainerHeader:
	trainer EVENT_BEAT_ORANGE_DRAKE, 0, OrangeTowerDrakeBattleText, OrangeTowerDrakeEndBattleText, OrangeTowerDrakeAfterBattleText
SeviiOrangeTowerTrainer1Header:
	trainer EVENT_BEAT_ORANGE_TOWER_TRAINER_0, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiOrangeTowerTrainer2Header:
	trainer EVENT_BEAT_ORANGE_TOWER_TRAINER_1, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiOrangeTowerTrainer3Header:
	trainer EVENT_BEAT_ORANGE_TOWER_TRAINER_2, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiOrangeTowerTrainer4Header:
	trainer EVENT_BEAT_ORANGE_TOWER_TRAINER_3, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

; Orange League gate: all four prior Orange Crewmembers must be beaten.
OrangeTower_CheckCrewComplete:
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

OrangeTowerDrakeText:
	text_asm
	call OrangeTower_CheckCrewComplete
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
	text_far _OrangeTowerDrakeText
	text_end

.GauntletFirstText:
	text_far _OrangeTowerDrakeGauntletFirstText
	text_end

OrangeTowerGauntletText:
	text_asm
	call OrangeTower_CheckCrewComplete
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
	ld hl, OrangeTowerDrakeText.IntroText
	call PrintText
	jp TextScriptEnd

.GauntletIntroText:
	text_far _OrangeTowerGauntletIntroText
	text_end

OrangeTowerDrakeBattleText:
	text_far _OrangeTowerDrakeBattleText
	text_end

OrangeTowerDrakeEndBattleText:
	text_far _OrangeTowerDrakeEndBattleText
	text_end

OrangeTowerDrakeAfterBattleText:
	text_far _OrangeTowerDrakeAfterBattleText
	text_end

OrangeTowerNpc1Text:
	text_far _OrangeTowerNpc1Text
	text_end

OrangeTowerNpc2Text:
	text_far _OrangeTowerNpc2Text
	text_end

OrangeTowerSignText:
	text_far _OrangeTowerSignText
	text_end

SeviiOrangeTowerTrainer1Text:
	text_asm
	ld hl, SeviiOrangeTowerTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiOrangeTowerTrainer2Text:
	text_asm
	ld hl, SeviiOrangeTowerTrainer2Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiOrangeTowerTrainer3Text:
	text_asm
	ld hl, SeviiOrangeTowerTrainer3Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiOrangeTowerTrainer4Text:
	text_asm
	ld hl, SeviiOrangeTowerTrainer4Header
	call TalkToTrainer
	jp TextScriptEnd


SeviiGenericTrainerBattleText::
	text_far _SeviiGenericTrainerChallengeText
	text_end

SeviiGenericTrainerEndText::
	text_far _SeviiGenericTrainerDefeatedText
	text_end

SeviiGenericTrainerAfterText::
	text_far _SeviiGenericTrainerAfterBattleText
	text_end
