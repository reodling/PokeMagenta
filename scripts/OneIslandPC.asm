OneIslandPC_Script:
	jp EnableAutoTextBoxDrawing
OneIslandPC_TextPointers:
	def_text_pointers
	dw_const OneIslandPCCelioText, TEXT_ONE_ISLAND_PC_OBJ_1
	dw_const OneIslandPCBillText,  TEXT_ONE_ISLAND_PC_OBJ_2
	dw_const OneIslandPCT3,        TEXT_ONE_ISLAND_PC_OBJ_3

OneIslandPCCelioText:
	text_asm
	CheckEvent EVENT_SEVII_GAVE_SAPPHIRE
	jr nz, .online
	CheckEvent EVENT_SEVII_GAVE_RUBY
	jr z, .check_ruby
	CheckEvent EVENT_SEVII_GIDEON_STOLE_SAPPHIRE
	jr z, .need_sapphire
	CheckEvent EVENT_SEVII_BEAT_ROCKET_WAREHOUSE
	jr z, .sapphire_stolen
	CheckEvent EVENT_SEVII_RECOVERED_GS_BALL
	jr z, .sapphire_stolen
	; The recovered plates and GS Ball complete Celio's investigation.
	lb bc, LINK_CABLE, 1
	call GiveItem
	jr nc, .bag_full
	SetEvent EVENT_SEVII_GAVE_SAPPHIRE
	SetEvent EVENT_GOT_OLD_SEA_MAP
	ld hl, OneIslandPCCelioGotSapphireText
	call PrintText
	jp TextScriptEnd
.bag_full
	ld hl, OneIslandPCCelioBagFullText
	call PrintText
	jp TextScriptEnd
.check_ruby
	CheckEvent EVENT_SEVII_FOUND_RUBY
	jr z, .intro
	ld hl, OneIslandPCCelioFindRubyText
	call PrintText
	SetEvent EVENT_SEVII_GAVE_RUBY
	ld hl, OneIslandPCCelioGotRubyText
	call PrintText
	jp TextScriptEnd
.intro
	SetEvent EVENT_SEVII_MET_CELIO
	ld hl, OneIslandPCCelioIntroText
	call PrintText
	jp TextScriptEnd
.sapphire_stolen
	ld hl, OneIslandPCCelioSapphireStolenText
	call PrintText
	jp TextScriptEnd
.need_sapphire
	ld hl, OneIslandPCCelioNeedSapphireText
	call PrintText
	jp TextScriptEnd
.online
	ld hl, OneIslandPCCelioOnlineText
	call PrintText
	jp TextScriptEnd

OneIslandPCBillText:
	text_asm
	CheckEvent EVENT_SEVII_GAVE_SAPPHIRE
	jr nz, .online
	ld hl, OneIslandPCBillHintText
	call PrintText
	jp TextScriptEnd
.online
	ld hl, OneIslandPCBillOnlineText
	call PrintText
	jp TextScriptEnd

OneIslandPCT3:
	script_pokecenter_nurse

OneIslandPCCelioIntroText:
	text_far _OneIslandPCCelioIntroText
	text_end
OneIslandPCCelioFindRubyText:
	text_far _OneIslandPCCelioFindRubyText
	text_end
OneIslandPCCelioGotRubyText:
	text_far _OneIslandPCCelioGotRubyText
	text_end
OneIslandPCCelioSapphireStolenText:
	text_far _OneIslandPCCelioSapphireStolenText
	text_end
OneIslandPCCelioNeedSapphireText:
	text_far _OneIslandPCCelioNeedSapphireText
	text_end
OneIslandPCCelioGotSapphireText:
	text_far _OneIslandPCCelioGotSapphireText
	text_end
OneIslandPCCelioBagFullText:
	text_far _OneIslandPCCelioBagFullText
	text_end
OneIslandPCCelioOnlineText:
	text_far _OneIslandPCCelioOnlineText
	text_end
OneIslandPCBillHintText:
	text_far _OneIslandPCBillHintText
	text_end
OneIslandPCBillOnlineText:
	text_far _OneIslandPCBillOnlineText
	text_end
