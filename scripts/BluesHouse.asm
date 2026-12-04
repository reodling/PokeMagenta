BluesHouse_Script:
	call EnableAutoTextBoxDrawing
	ld hl, BluesHouse_ScriptPointers
	xor a
	call CallFunctionInTable
	ret

BluesHouse_ScriptPointers:
	def_script_pointers
	dw_const BluesHouseDefaultScript, SCRIPT_BLUESHOUSE_DEFAULT
	dw_const BluesHouseNoopScript,    SCRIPT_BLUESHOUSE_NOOP

BluesHouseDefaultScript:
	SetEvent EVENT_ENTERED_BLUES_HOUSE
	ld a, SCRIPT_BLUESHOUSE_NOOP
	ld [wBluesHouseCurScript], a
BluesHouseNoopScript:
	ret

BluesHouse_TextPointers:
	def_text_pointers
	dw_const BluesHouseDaisySittingText, TEXT_BLUESHOUSE_DAISY_SITTING
	dw_const BluesHouseDaisyWalkingText, TEXT_BLUESHOUSE_DAISY_WALKING
	dw_const BluesHouseTownMapText,      TEXT_BLUESHOUSE_TOWN_MAP

BluesHouseDaisySittingText:
	text_asm
	CheckEvent EVENT_GOT_TOWN_MAP
	jr nz, .got_town_map
	CheckEvent EVENT_GOT_POKEDEX
	jr nz, .give_town_map
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .blue_at_lab
	ld hl, BluesHouseCyanRivalAtLabText
	jr .print_done
.blue_at_lab
	ld hl, BluesHouseBlueRivalAtLabText
	jr .print_done

.give_town_map
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .blue_offer
	ld hl, BluesHouseCyanOfferMapText
	jr .do_offer
.blue_offer
	ld hl, BluesHouseBlueOfferMapText
.do_offer
	call PrintText
	lb bc, TOWN_MAP, 1
	call GiveItem
	jr nc, .bag_full
	ld a, TOGGLE_TOWN_MAP
	ld [wToggleableObjectIndex], a
	predef HideObject
	ld hl, GotMapText
	call PrintText
	SetEvent EVENT_GOT_TOWN_MAP
	jr .done

.got_town_map
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .blue_use_map
	ld hl, BluesHouseCyanUseMapText
	jr .print_done
.blue_use_map
	ld hl, BluesHouseBlueUseMapText
	jr .print_done

.bag_full
	ld hl, BluesHouseDaisyBagFullText
.print_done
	call PrintText
.done
	jp TextScriptEnd

BluesHouseCyanRivalAtLabText:
	text_far _BluesHouseCyanRivalAtLabText
	text_end

BluesHouseBlueRivalAtLabText:
	text_far _BluesHouseBlueRivalAtLabText
	text_end

BluesHouseCyanOfferMapText:
	text_far _BluesHouseCyanOfferMapText
	text_end

BluesHouseBlueOfferMapText:
	text_far _BluesHouseBlueOfferMapText
	text_end

GotMapText:
	text_far _GotMapText
	sound_get_key_item
	text_end

BluesHouseDaisyBagFullText:
	text_far _BluesHouseDaisyBagFullText
	text_end

BluesHouseCyanUseMapText:
	text_far _BluesHouseCyanUseMapText
	text_end

BluesHouseBlueUseMapText:
	text_far _BluesHouseBlueUseMapText
	text_end

BluesHouseDaisyWalkingText:
	text_asm
	ld a, [wPlayerGender]
	cp PLAYER_YELLOW
	jr z, .blue_walking
	cp PLAYER_ORANGE
	jr z, .blue_walking
	ld hl, BluesHouseMagentaWalkingText
	jr .print
.blue_walking
	ld hl, BluesHouseBlueWalkingText
.print
	call PrintText
	jp TextScriptEnd

BluesHouseMagentaWalkingText:
	text_far _BluesHouseMagentaWalkingText
	text_end

BluesHouseBlueWalkingText:
	text_far _BluesHouseBlueWalkingText
	text_end

BluesHouseTownMapText:
	text_far _BluesHouseTownMapText
	text_end
