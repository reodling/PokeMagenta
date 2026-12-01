RocketWarehouse_Script:
	call EnableAutoTextBoxDrawing
	ld hl, RocketWarehouseTrainerHeaders
	ld de, RocketWarehouse_ScriptPointers
	ld a, [wRocketWarehouseCurScript]
	call ExecuteCurMapScriptInTable
	ld [wRocketWarehouseCurScript], a
	ret

RocketWarehouse_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROCKETWAREHOUSE_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROCKETWAREHOUSE_START_BATTLE
	dw_const RocketWarehouseEndBattleScript,        SCRIPT_ROCKETWAREHOUSE_END_BATTLE

RocketWarehouseEndBattleScript:
	call EndTrainerBattle
	ld a, [wIsInBattle]
	cp $ff
	jr z, .reset
	CheckEvent EVENT_BEAT_ROCKET_WAREHOUSE_ARCHER
	jr z, .reset
	SetEvent EVENT_BEAT_ROCKET_WAREHOUSE
.reset
	xor a
	ld [wRocketWarehouseCurScript], a
	ret

RocketWarehouse_TextPointers:
	def_text_pointers
	dw_const RocketWarehouseProtonText, TEXT_ROCKETWAREHOUSE_PROTON
	dw_const RocketWarehousePetrelText, TEXT_ROCKETWAREHOUSE_PETREL
	dw_const RocketWarehouseArianaText, TEXT_ROCKETWAREHOUSE_ARIANA
	dw_const RocketWarehouseArcherText, TEXT_ROCKETWAREHOUSE_ARCHER

RocketWarehouseTrainerHeaders:
	def_trainers
RocketWarehouseTrainerHeader0:
	trainer EVENT_BEAT_ROCKET_WAREHOUSE_PROTON, 2, RocketWarehouseProtonBattleText, RocketWarehouseProtonEndText, RocketWarehouseProtonAfterText
RocketWarehouseTrainerHeader1:
	trainer EVENT_BEAT_ROCKET_WAREHOUSE_PETREL, 2, RocketWarehousePetrelBattleText, RocketWarehousePetrelEndText, RocketWarehousePetrelAfterText
RocketWarehouseTrainerHeader2:
	trainer EVENT_BEAT_ROCKET_WAREHOUSE_ARIANA, 2, RocketWarehouseArianaBattleText, RocketWarehouseArianaEndText, RocketWarehouseArianaAfterText
RocketWarehouseTrainerHeader3:
	trainer EVENT_BEAT_ROCKET_WAREHOUSE_ARCHER, 2, RocketWarehouseArcherBattleText, RocketWarehouseArcherEndText, RocketWarehouseArcherAfterText
	db -1 ; end

RocketWarehouseProtonText:
	text_asm
	ld hl, RocketWarehouseTrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd
RocketWarehousePetrelText:
	text_asm
	ld hl, RocketWarehouseTrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd
RocketWarehouseArianaText:
	text_asm
	ld hl, RocketWarehouseTrainerHeader2
	call TalkToTrainer
	jp TextScriptEnd
RocketWarehouseArcherText:
	text_asm
	ld hl, RocketWarehouseTrainerHeader3
	call TalkToTrainer
	jp TextScriptEnd

RocketWarehouseProtonBattleText:
	text_far _RocketWarehouseProtonBattleText
	text_end
RocketWarehouseProtonEndText:
	text_far _RocketWarehouseProtonEndText
	text_end
RocketWarehouseProtonAfterText:
	text_far _RocketWarehouseProtonAfterText
	text_end
RocketWarehousePetrelBattleText:
	text_far _RocketWarehousePetrelBattleText
	text_end
RocketWarehousePetrelEndText:
	text_far _RocketWarehousePetrelEndText
	text_end
RocketWarehousePetrelAfterText:
	text_far _RocketWarehousePetrelAfterText
	text_end
RocketWarehouseArianaBattleText:
	text_far _RocketWarehouseArianaBattleText
	text_end
RocketWarehouseArianaEndText:
	text_far _RocketWarehouseArianaEndText
	text_end
RocketWarehouseArianaAfterText:
	text_far _RocketWarehouseArianaAfterText
	text_end
RocketWarehouseArcherBattleText:
	text_far _RocketWarehouseArcherBattleText
	text_end
RocketWarehouseArcherEndText:
	text_far _RocketWarehouseArcherEndText
	text_end
RocketWarehouseArcherAfterText:
	text_far _RocketWarehouseArcherAfterText
	text_end
