RocketWarehouse_Script:
	jp EnableAutoTextBoxDrawing
RocketWarehouse_TextPointers:
	def_text_pointers
	dw_const RocketWarehouseT1, TEXT_ROCKET_WAREHOUSE_OBJ_1
	dw_const RocketWarehouseT2, TEXT_ROCKET_WAREHOUSE_OBJ_2
	dw_const RocketWarehouseT3, TEXT_ROCKET_WAREHOUSE_OBJ_3
	dw_const RocketWarehouseSilverText, TEXT_ROCKET_WAREHOUSE_OBJ_4
RocketWarehouseT1:
	text_far _RocketWarehouseText1
	text_end
RocketWarehouseT2:
	text_far _RocketWarehouseText2
	text_end
RocketWarehouseT3:
	text_far _RocketWarehouseText3
	text_end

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
