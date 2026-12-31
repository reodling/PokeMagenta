KindleRoad_Script:
	jp EnableAutoTextBoxDrawing
KindleRoad_TextPointers:
	def_text_pointers
	dw_const KindleRoadT1, TEXT_KINDLE_ROAD_OBJ_1
	dw_const KindleRoadT2, TEXT_KINDLE_ROAD_OBJ_2
	dw_const KindleRoadT3, TEXT_KINDLE_ROAD_OBJ_3
	dw_const KindleRoadT4, TEXT_KINDLE_ROAD_OBJ_4
	dw_const KindleRoadT5, TEXT_KINDLE_ROAD_OBJ_5
	dw_const KindleRoadT6, TEXT_KINDLE_ROAD_OBJ_6
	dw_const KindleRoadT7, TEXT_KINDLE_ROAD_OBJ_7
	dw_const KindleRoadT8, TEXT_KINDLE_ROAD_OBJ_8
	dw_const KindleRoadT9, TEXT_KINDLE_ROAD_OBJ_9
	dw_const KindleRoadT10, TEXT_KINDLE_ROAD_OBJ_10
KindleRoadT1:
	text_asm
	ld hl, _KindleRoadText1
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .st
	ld a, VERMILION_CITY
	ld [wDestinationMap], a
	ld hl, wStatusFlags6
	set BIT_FLY_OR_DUNGEON_WARP, [hl]
	set BIT_NO_MENU_BUTTON_SOUND, [hl]
	ld a, SFX_GO_OUTSIDE
	call PlaySound
	call WaitForSoundToFinish
.st
	jp TextScriptEnd
KindleRoadT2:
	text_far _KindleRoadText2
	text_end
KindleRoadT3:
	text_far _KindleRoadText3
	text_end
KindleRoadT4:
	text_far _KindleRoadText4
	text_end
KindleRoadT5:
	text_far _KindleRoadText5
	text_end
KindleRoadT6:
	text_far _KindleRoadText6
	text_end
KindleRoadT7:
	text_far _KindleRoadText7
	text_end
KindleRoadT8:
	text_far _KindleRoadText8
	text_end
KindleRoadT9:
	text_far _KindleRoadText9
	text_end
KindleRoadT10:
	text_far _KindleRoadText10
	text_end
