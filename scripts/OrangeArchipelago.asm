OrangeArchipelago_Script:
	call EnableAutoTextBoxDrawing
	CheckEvent EVENT_GOT_OLD_SEA_MAP
	ret z
	ld a, $14
	ld [wNewTileBlockID], a
	lb bc, 41, 38
	predef ReplaceTileBlock
	ret

OrangeArchipelago_TextPointers:
	def_text_pointers
	dw_const OrangeArchipelagoSailorText,     TEXT_ORANGEARCHIPELAGO_SAILOR
	dw_const OrangeArchipelagoLassText,       TEXT_ORANGEARCHIPELAGO_LASS
	dw_const OrangeArchipelagoKumquatNPCText, TEXT_ORANGEARCHIPELAGO_KUMQUAT_NPC
	dw_const OrangeArchipelagoMikanSignText,  TEXT_ORANGEARCHIPELAGO_MIKAN_SIGN

OrangeArchipelagoSailorText:
	text_asm
	ld hl, .SailBackPromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .stay
	ld hl, .SettingSailText
	call PrintText
	ld a, VERMILION_CITY
	ld [wDestinationMap], a
	ld hl, wStatusFlags6
	set BIT_FLY_OR_DUNGEON_WARP, [hl]
	set BIT_NO_MENU_BUTTON_SOUND, [hl]
	ld a, SFX_GO_OUTSIDE
	call PlaySound
	call WaitForSoundToFinish
	jp TextScriptEnd
.stay
	ld hl, .StayText
	call PrintText
	jp TextScriptEnd

.SailBackPromptText:
	text_far _OrangeArchipelagoSailorPromptText
	text_end
.SettingSailText:
	text_far _OrangeArchipelagoSailorSetSailText
	text_end
.StayText:
	text_far _OrangeArchipelagoSailorStayText
	text_end

OrangeArchipelagoLassText:
	text_far _OrangeArchipelagoLassText
	text_end
OrangeArchipelagoKumquatNPCText:
	text_far _OrangeArchipelagoKumquatNPCText
	text_end
OrangeArchipelagoMikanSignText:
	text_far _OrangeArchipelagoMikanSignText
	text_end
