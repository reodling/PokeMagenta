CeruleanGym_Script:
	ld hl, wCurrentMapScriptFlags
	bit BIT_CUR_MAP_LOADED_2, [hl]
	res BIT_CUR_MAP_LOADED_2, [hl]
	call nz, .LoadNames
	call EnableAutoTextBoxDrawing
	ld hl, CeruleanGymTrainerHeaders
	ld de, CeruleanGym_ScriptPointers
	ld a, [wCeruleanGymCurScript]
	call ExecuteCurMapScriptInTable
	ld [wCeruleanGymCurScript], a
	ret

.LoadNames:
	ld hl, .CityName
	ld de, .LeaderName
	jp LoadGymLeaderAndCityName

.CityName:
	db "CERULEAN CITY@"

.LeaderName:
	db "LORELEI@"

CeruleanGymResetScripts:
	xor a ; SCRIPT_CERULEANGYM_DEFAULT
	ld [wJoyIgnore], a
	ld [wCeruleanGymCurScript], a
	ld [wCurMapScript], a
	ret

CeruleanGym_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_CERULEANGYM_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_CERULEANGYM_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_CERULEANGYM_END_BATTLE
	dw_const CeruleanGymLoreleiPostBattleScript,      SCRIPT_CERULEANGym_Lorelei_POST_BATTLE

CeruleanGymLoreleiPostBattleScript:
	ld a, [wIsInBattle]
	cp LOST_BATTLE
	jp z, CeruleanGymResetScripts
	; if this was a post-game rematch, skip TM/badge flow
	CheckEvent EVENT_GOT_TM11
	jp nz, CeruleanGymResetScripts
	ld a, PAD_CTRL_PAD
	ld [wJoyIgnore], a

CeruleanGymReceiveTM11:
	ld a, TEXT_CERULEANGym_Lorelei_ICEFALL_BADGE_INFO
	ldh [hTextID], a
	call DisplayTextID
	SetEvent EVENT_BEAT_LORELEI
	lb bc, TM_AURORA_BEAM, 1
	call GiveItem
	jr nc, .BagFull
	ld a, TEXT_CERULEANGym_Lorelei_RECEIVED_TM11
	ldh [hTextID], a
	call DisplayTextID
	SetEvent EVENT_GOT_TM11
	jr .gymVictory
.BagFull
	ld a, TEXT_CERULEANGym_Lorelei_TM11_NO_ROOM
	ldh [hTextID], a
	call DisplayTextID
.gymVictory
	ld hl, wObtainedBadges
	set BIT_ICEFALLBADGE, [hl]
	ld hl, wBeatGymFlags
	set BIT_ICEFALLBADGE, [hl]

	; deactivate gym trainers
	SetEvents EVENT_BEAT_CERULEAN_GYM_TRAINER_0, EVENT_BEAT_CERULEAN_GYM_TRAINER_1

	jp CeruleanGymResetScripts

CeruleanGym_TextPointers:
	def_text_pointers
	dw_const CeruleanGymLoreleiText,                 TEXT_CERULEANGym_Lorelei
	dw_const CeruleanGymCooltrainerFText,          TEXT_CERULEANGYM_COOLTRAINER_F
	dw_const CeruleanGymSwimmerText,               TEXT_CERULEANGYM_OFFICER
	dw_const CeruleanGymGymGuideText,              TEXT_CERULEANGYM_GYM_GUIDE
	dw_const CeruleanGymLoreleiICEFALLBADGEInfoText, TEXT_CERULEANGym_Lorelei_ICEFALL_BADGE_INFO
	dw_const CeruleanGymLoreleiReceivedTM11Text,     TEXT_CERULEANGym_Lorelei_RECEIVED_TM11
	dw_const CeruleanGymLoreleiTM11NoRoomText,       TEXT_CERULEANGym_Lorelei_TM11_NO_ROOM

CeruleanGymTrainerHeaders:
	def_trainers 2
CeruleanGymTrainerHeader0:
	trainer EVENT_BEAT_CERULEAN_GYM_TRAINER_0, 3, CeruleanGymBattleText1, CeruleanGymEndBattleText1, CeruleanGymAfterBattleText1
CeruleanGymTrainerHeader1:
	trainer EVENT_BEAT_CERULEAN_GYM_TRAINER_1, 3, CeruleanGymBattleText2, CeruleanGymEndBattleText2, CeruleanGymAfterBattleText2
	db -1 ; end

CeruleanGymLoreleiText:
	text_asm
	CheckEvent EVENT_BEAT_LORELEI
	jr z, .beforeBeat
	CheckEventReuseA EVENT_GOT_TM11
	jr nz, .afterBeat
	call z, CeruleanGymReceiveTM11
	call DisableWaitingAfterTextDisplay
	jp .done
.afterBeat
	CheckEvent EVENT_BEAT_CHAMPION_RIVAL
	jr z, .postBattleAdvice
	ld hl, .RematchPreBattleText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .postBattleAdvice
	ld hl, .RematchAcceptedText
	call PrintText
	ld hl, wStatusFlags3
	set BIT_TALKED_TO_TRAINER, [hl]
	set BIT_PRINT_END_BATTLE_TEXT, [hl]
	ld hl, CeruleanGymLoreleiRematchDefeatedText
	ld de, CeruleanGymLoreleiRematchDefeatedText
	call SaveEndBattleTextPointers
	ldh a, [hSpriteIndex]
	ld [wSpriteIndex], a
	call EngageMapTrainer
	ld a, 2
	ld [wTrainerNo], a
	call InitBattleEnemyParameters
	ld a, $2
	ld [wGymLeaderNo], a
	xor a
	ldh [hJoyHeld], a
	ld a, SCRIPT_CERULEANGym_Lorelei_POST_BATTLE
	ld [wCeruleanGymCurScript], a
	jp .done
.postBattleAdvice
	ld hl, .TM11ExplanationText
	call PrintText
	jp .done
.beforeBeat
	ld hl, .PreBattleText
	call PrintText
	ld hl, wStatusFlags3
	set BIT_TALKED_TO_TRAINER, [hl]
	set BIT_PRINT_END_BATTLE_TEXT, [hl]
	ld hl, CeruleanGymLoreleiReceivedICEFALLBADGEText
	ld de, CeruleanGymLoreleiReceivedICEFALLBADGEText
	call SaveEndBattleTextPointers
	ldh a, [hSpriteIndex]
	ld [wSpriteIndex], a
	call EngageMapTrainer
	call InitBattleEnemyParameters
	ld a, $2
	ld [wGymLeaderNo], a
	xor a
	ldh [hJoyHeld], a
	ld a, SCRIPT_CERULEANGym_Lorelei_POST_BATTLE
	ld [wCeruleanGymCurScript], a
.done
	jp TextScriptEnd

.PreBattleText:
	text_far _CeruleanGymLoreleiPreBattleText
	text_end

.TM11ExplanationText:
	text_far _CeruleanGymLoreleiTM11ExplanationText
	text_end

.RematchPreBattleText:
	text_far _CeruleanGymLoreleiRematchPreBattleText
	text_end

.RematchAcceptedText:
	text_far _CeruleanGymLoreleiRematchAcceptedText
	text_end

CeruleanGymLoreleiRematchDefeatedText:
	text_far _CeruleanGymLoreleiRematchDefeatedText
	text_end

CeruleanGymLoreleiICEFALLBADGEInfoText:
	text_far _CeruleanGymLoreleiICEFALLBADGEInfoText
	text_end

CeruleanGymLoreleiReceivedTM11Text:
	text_far _CeruleanGymLoreleiReceivedTM11Text
	sound_get_item_1
	text_end

CeruleanGymLoreleiTM11NoRoomText:
	text_far _CeruleanGymLoreleiTM11NoRoomText
	text_end

CeruleanGymLoreleiReceivedICEFALLBADGEText:
	text_far _CeruleanGymLoreleiReceivedICEFALLBADGEText
	text_end

CeruleanGymCooltrainerFText:
	text_asm
	ld hl, CeruleanGymTrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

CeruleanGymBattleText1:
	text_far _CeruleanGymBattleText1
	text_end

CeruleanGymEndBattleText1:
	text_far _CeruleanGymEndBattleText1
	text_end

CeruleanGymAfterBattleText1:
	text_far _CeruleanGymAfterBattleText1
	text_end

CeruleanGymSwimmerText:
	text_asm
	ld hl, CeruleanGymTrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

CeruleanGymBattleText2:
	text_far _CeruleanGymBattleText2
	text_end

CeruleanGymEndBattleText2:
	text_far _CeruleanGymEndBattleText2
	text_end

CeruleanGymAfterBattleText2:
	text_far _CeruleanGymAfterBattleText2
	text_end

CeruleanGymGymGuideText:
	text_asm
	CheckEvent EVENT_BEAT_LORELEI
	jr nz, .afterBeat
	ld hl, .ChampInMakingText
	call PrintText
	jr .done
.afterBeat
	ld hl, .BeatLoreleiText
	call PrintText
.done
	jp TextScriptEnd

.ChampInMakingText:
	text_far _CeruleanGymGymGuideChampInMakingText
	text_end

.BeatLoreleiText:
	text_far _CeruleanGymGymGuideBeatLoreleiText
	text_end
