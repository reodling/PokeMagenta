RocketWarehouse_Script:
	jp EnableAutoTextBoxDrawing
RocketWarehouse_TextPointers:
	def_text_pointers
	dw_const SeviiRocketWarehouseTrainer1Text, TEXT_ROCKET_WAREHOUSE_OBJ_1
	dw_const SeviiRocketWarehouseTrainer2Text, TEXT_ROCKET_WAREHOUSE_OBJ_2
	dw_const SeviiRocketWarehouseTrainer3Text, TEXT_ROCKET_WAREHOUSE_OBJ_3
	dw_const RocketWarehouseSilverText, TEXT_ROCKET_WAREHOUSE_OBJ_4
	dw_const SeviiRocketWarehouseTrainer4Text, TEXT_ROCKET_WAREHOUSE_SEVII_TRAINER_1
	dw_const SeviiRocketWarehouseTrainer5Text, TEXT_ROCKET_WAREHOUSE_SEVII_TRAINER_2
	dw_const SeviiRocketWarehouseTrainer6Text, TEXT_ROCKET_WAREHOUSE_SEVII_TRAINER_3
	dw_const SeviiRocketWarehouseTrainer7Text, TEXT_ROCKET_WAREHOUSE_SEVII_TRAINER_4
	dw_const SeviiRocketWarehouseTrainer8Text, TEXT_ROCKET_WAREHOUSE_SEVII_TRAINER_5
	dw_const SeviiRocketWarehouseTrainer9Text, TEXT_ROCKET_WAREHOUSE_SEVII_TRAINER_6
RocketWarehouseT1:
	text_far _RocketWarehouseText1
	text_end
RocketWarehouseT2:
	text_far _RocketWarehouseText2
	text_end
RocketWarehouseT3:
	text_asm
	CheckEvent EVENT_SEVII_GIDEON_STOLE_SAPPHIRE
	jr z, .proton
	CheckEvent EVENT_SEVII_BEAT_ROCKET_WAREHOUSE
	jr nz, .after
	SetEvent EVENT_SEVII_BEAT_ROCKET_WAREHOUSE
	SetEvent EVENT_SEVII_RECOVERED_GS_BALL
	ld hl, RocketWarehouseRecoveredText
	call PrintText
	jp TextScriptEnd
.after
	ld hl, RocketWarehouseAfterText
	call PrintText
	jp TextScriptEnd
.proton
	text_far _RocketWarehouseText3
	jp TextScriptEnd

RocketWarehouseSilverText:
	text_asm
	CheckEvent EVENT_SEVII_MET_SILVER
	jr nz, .after
	CheckEvent EVENT_SEVII_BEAT_ROCKET_WAREHOUSE
	jr z, .before
	ld hl, RocketWarehouseSilverIntroText
	call PrintText
	SetEvent EVENT_SEVII_MET_SILVER
	lb bc, NUGGET, 1
	call GiveItem
	jr nc, .bag_full
	ld hl, RocketWarehouseSilverGaveNuggetText
	call PrintText
	jr .done
.bag_full
	ld hl, RocketWarehouseSilverBagFullText
	call PrintText
	jr .done
.before
	ld hl, RocketWarehouseSilverBeforeText
	call PrintText
	jr .done
.after
	ld hl, RocketWarehouseSilverAfterText
	call PrintText
.done
	jp TextScriptEnd

RocketWarehouseSilverBeforeText:
	text_far _RocketWarehouseSilverBeforeText
	text_end

RocketWarehouseSilverIntroText:
	text_far _RocketWarehouseSilverText
	text_end

RocketWarehouseSilverGaveNuggetText:
	text_far _RocketWarehouseSilverGaveNuggetText
	text_end

RocketWarehouseSilverBagFullText:
	text_far _RocketWarehouseSilverBagFullText
	text_end

RocketWarehouseSilverAfterText:
	text_far _RocketWarehouseSilverAfterText
	text_end

RocketWarehouseRecoveredText:
	text_far _RocketWarehouseRecoveredText
	text_end

RocketWarehouseAfterText:
	text_far _RocketWarehouseAfterText
	text_end

RocketWarehouseSeviiTrainerHeaders:
	def_trainers 0
SeviiRocketWarehouseTrainer1Header:
	trainer EVENT_BEAT_SEVII_ROCKET_WAREHOUSE_0, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRocketWarehouseTrainer2Header:
	trainer EVENT_BEAT_SEVII_ROCKET_WAREHOUSE_1, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRocketWarehouseTrainer3Header:
	trainer EVENT_BEAT_SEVII_ROCKET_WAREHOUSE_2, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRocketWarehouseTrainer4Header:
	trainer EVENT_BEAT_SEVII_ROCKET_WAREHOUSE_3, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRocketWarehouseTrainer5Header:
	trainer EVENT_BEAT_SEVII_ROCKET_WAREHOUSE_4, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRocketWarehouseTrainer6Header:
	trainer EVENT_BEAT_SEVII_ROCKET_WAREHOUSE_5, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRocketWarehouseTrainer7Header:
	trainer EVENT_BEAT_SEVII_ROCKET_WAREHOUSE_6, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRocketWarehouseTrainer8Header:
	trainer EVENT_BEAT_SEVII_ROCKET_WAREHOUSE_7, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
SeviiRocketWarehouseTrainer9Header:
	trainer EVENT_BEAT_SEVII_ROCKET_WAREHOUSE_8, 0, SeviiGenericTrainerBattleText, SeviiGenericTrainerEndText, SeviiGenericTrainerAfterText
	db -1 ; end

SeviiRocketWarehouseTrainer1Text:
	text_asm
	ld hl, SeviiRocketWarehouseTrainer1Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRocketWarehouseTrainer2Text:
	text_asm
	ld hl, SeviiRocketWarehouseTrainer2Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRocketWarehouseTrainer3Text:
	text_asm
	ld hl, SeviiRocketWarehouseTrainer3Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRocketWarehouseTrainer4Text:
	text_asm
	ld hl, SeviiRocketWarehouseTrainer4Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRocketWarehouseTrainer5Text:
	text_asm
	ld hl, SeviiRocketWarehouseTrainer5Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRocketWarehouseTrainer6Text:
	text_asm
	ld hl, SeviiRocketWarehouseTrainer6Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRocketWarehouseTrainer7Text:
	text_asm
	ld hl, SeviiRocketWarehouseTrainer7Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRocketWarehouseTrainer8Text:
	text_asm
	ld hl, SeviiRocketWarehouseTrainer8Header
	call TalkToTrainer
	jp TextScriptEnd

SeviiRocketWarehouseTrainer9Text:
	text_asm
	ld hl, SeviiRocketWarehouseTrainer9Header
	call TalkToTrainer
	jp TextScriptEnd
