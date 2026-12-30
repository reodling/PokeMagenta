CeladonMansionRoofHouse_Script:
	call EnableAutoTextBoxDrawing
	ret

CeladonMansionRoofHouse_TextPointers:
	def_text_pointers
	dw_const CeladonMansionRoofHouseHikerText,         TEXT_CELADONMANSION_ROOF_HOUSE_HIKER
	dw_const CeladonMansionRoofHouseEeveePokeballText, TEXT_CELADONMANSION_ROOF_HOUSE_EEVEE_POKEBALL

CeladonMansionRoofHouseHikerText:
	text_asm
	CheckEvent EVENT_GOT_PORYHACK
	ld hl, CeladonRoofPoryhackGivenText
	jr nz, .got_item
	ld hl, _CeladonMansionRoofHouseHikerText
	call PrintText
	lb bc, PORYHACK, 1
	call GiveItem
	jr nc, .bag_full
	SetEvent EVENT_GOT_PORYHACK
	ld hl, CeladonRoofPoryhackGotText
	jr .got_item
.bag_full
	ld hl, CeladonRoofPoryhackNoRoomText
.got_item
	call PrintText
	jp TextScriptEnd

CeladonRoofPoryhackGivenText:
	text_far _CeladonRoofPoryhackText
	text_end

CeladonRoofPoryhackGotText:
	text_far _CeladonRoofPoryhackGotText
	text_end

CeladonRoofPoryhackNoRoomText:
	text_far _CeladonRoofPoryhackNoRoomText
	text_end

CeladonMansionRoofHouseEeveePokeballText:
	text_asm
	lb bc, EEVEE, 25
	call GivePokemon
	jr nc, .party_full
	ld a, TOGGLE_CELADON_MANSION_EEVEE_GIFT
	ld [wToggleableObjectIndex], a
	predef HideObject
.party_full
	jp TextScriptEnd
