OrangeEastSea_Script:
	jp EnableAutoTextBoxDrawing
OrangeEastSea_TextPointers:
	def_text_pointers
	dw_const OrangeEastSeaSailorText,       TEXT_ORANGEEASTSEA_SAILOR
	dw_const OrangeEastSeaAscorbiaBoyText,  TEXT_ORANGEEASTSEA_ASCORBIA_BOY
	dw_const OrangeEastSeaPummeloGirlText,  TEXT_ORANGEEASTSEA_PUMMELO_GIRL
	dw_const OrangeEastSeaAscorbiaSignText, TEXT_ORANGEEASTSEA_ASCORBIA_SIGN
	dw_const OrangeEastSeaPummeloSignText,  TEXT_ORANGEEASTSEA_PUMMELO_SIGN
	dw_const OrangeEastSeaValenciaSignText, TEXT_ORANGEEASTSEA_VALENCIA_SIGN

OrangeEastSeaSailorText:
	text_asm
	CheckEvent EVENT_GOT_OLD_SEA_MAP
	jr z, .noMap
	ld hl, .SailPromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .stay
	ld a, FARAWAY_ISLAND_EXTERIOR
	ld [wDestinationMap], a
	ld hl, wStatusFlags6
	set BIT_FLY_OR_DUNGEON_WARP, [hl]
	set BIT_NO_MENU_BUTTON_SOUND, [hl]
	ld a, SFX_GO_OUTSIDE
	call PlaySound
	call WaitForSoundToFinish
	jp TextScriptEnd
.noMap
	ld hl, .NoMapText
	call PrintText
	jp TextScriptEnd
.stay
	ld hl, .StayText
	call PrintText
	jp TextScriptEnd

.NoMapText:
	text_far _OrangeEastSeaSailorNoMapText
	text_end
.SailPromptText:
	text_far _OrangeEastSeaSailorPromptText
	text_end
.StayText:
	text_far _OrangeEastSeaSailorStayText
	text_end

OrangeEastSeaAscorbiaBoyText:
	text_far _OrangeEastSeaAscorbiaBoyText
	text_end
OrangeEastSeaPummeloGirlText:
	text_far _OrangeEastSeaPummeloGirlText
	text_end
OrangeEastSeaAscorbiaSignText:
	text_far _OrangeEastSeaAscorbiaSignText
	text_end
OrangeEastSeaPummeloSignText:
	text_far _OrangeEastSeaPummeloSignText
	text_end
OrangeEastSeaValenciaSignText:
	text_far _OrangeEastSeaValenciaSignText
	text_end
