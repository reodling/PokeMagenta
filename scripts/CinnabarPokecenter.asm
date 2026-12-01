CinnabarPokecenter_Script:
	call Serial_TryEstablishingExternallyClockedConnection
	jp EnableAutoTextBoxDrawing

CinnabarPokecenter_TextPointers:
	def_text_pointers
	dw_const CinnabarPokecenterNurseText,            TEXT_CINNABARPOKECENTER_NURSE
	dw_const CinnabarPokecenterCooltrainerFText,     TEXT_CINNABARPOKECENTER_COOLTRAINER_F
	dw_const CinnabarPokecenterGentlemanText,        TEXT_CINNABARPOKECENTER_GENTLEMAN
	dw_const CinnabarPokecenterLinkReceptionistText, TEXT_CINNABARPOKECENTER_LINK_RECEPTIONIST
	dw_const CinnabarPokecenterChanseyText,          TEXT_CINNABARPOKECENTER_CHANSEY
	dw_const CinnabarPokecenterChannelerText,        TEXT_CINNABARPOKECENTER_CHANNELER

CinnabarPokecenterNurseText:
	script_pokecenter_nurse

CinnabarPokecenterCooltrainerFText:
	text_far _CinnabarPokecenterCooltrainerFText
	text_end

CinnabarPokecenterGentlemanText:
	text_far _CinnabarPokecenterGentlemanText
	text_end

CinnabarPokecenterLinkReceptionistText:
	script_cable_club_receptionist

CinnabarPokecenterChanseyText:
	text_asm
	callfar PokecenterChanseyText
	jp TextScriptEnd

CinnabarPokecenterChannelerText:
	text_asm
	CheckEvent EVENT_GOT_TM28
	jr nz, .gotTM28
	CheckEvent EVENT_BEAT_BLAINE
	jr nz, .beatBlaine
	ld hl, .BeforeBlaineText
	call PrintText
	jp TextScriptEnd
.beatBlaine
	ld hl, .GiveTM28Text
	call PrintText
	lb bc, TM_TOMBSTONER, 1
	call GiveItem
	jr nc, .bagFull
	SetEvent EVENT_GOT_TM28
	ld hl, .ReceivedTM28Text
	call PrintText
	jp TextScriptEnd
.bagFull
	ld hl, .NoRoomText
	call PrintText
	jp TextScriptEnd
.gotTM28
	ld hl, .AfterTM28Text
	call PrintText
	jp TextScriptEnd

.BeforeBlaineText:
	text_far _CinnabarPokecenterChannelerBeforeBlaineText
	text_end

.GiveTM28Text:
	text_far _CinnabarPokecenterChannelerGiveTM28Text
	text_end

.ReceivedTM28Text:
	text_far _CinnabarPokecenterChannelerReceivedTM28Text
	sound_get_item_1
	text_end

.AfterTM28Text:
	text_far _CinnabarPokecenterChannelerAfterTM28Text
	text_end

.NoRoomText:
	text_far _CinnabarPokecenterChannelerNoRoomText
	text_end
