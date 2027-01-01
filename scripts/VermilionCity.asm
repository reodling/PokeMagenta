VermilionCity_Script:
	call EnableAutoTextBoxDrawing
	ld hl, wCLEFAIRYMAPScriptFlags
	res BIT_CLEFAIRY_MAP_SCRIPT_ACTIVE, [hl]
	ld hl, wCurrentMapScriptFlags
	bit BIT_CUR_MAP_LOADED_2, [hl]
	res BIT_CUR_MAP_LOADED_2, [hl]
	push hl
	call nz, VermilionCityLeftSSAnneCallbackScript
	pop hl
	bit BIT_CUR_MAP_LOADED_1, [hl]
	res BIT_CUR_MAP_LOADED_1, [hl]
	call nz, .setFirstLockTrashCanIndex
	ld hl, VermilionCity_ScriptPointers
	ld a, [wVermilionCityCurScript]
	call CallFunctionInTable
	call .checkLeftFanClubAfterBikeVoucher
	ret

.checkLeftFanClubAfterBikeVoucher
	CheckEventHL EVENT_LEFT_FANCLUB_AFTER_BIKE_VOUCHER
	ret nz
	CheckEventReuseHL EVENT_GOT_BIKE_VOUCHER
	ret z
	SetEventReuseHL EVENT_LEFT_FANCLUB_AFTER_BIKE_VOUCHER
	ret

.setFirstLockTrashCanIndex
	call Random
	ldh a, [hRandomAdd]
	ld b, a
	ldh a, [hRandomSub]
	adc b
	and $e
	ld [wFirstLockTrashCanIndex], a
	ret

VermilionCityLeftSSAnneCallbackScript:
	CheckEventHL EVENT_SS_ANNE_LEFT
	ret z
	CheckEventReuseHL EVENT_WALKED_PAST_GUARD_AFTER_SS_ANNE_LEFT
	SetEventReuseHL EVENT_WALKED_PAST_GUARD_AFTER_SS_ANNE_LEFT
	ret nz
	ld a, ONE_ISLAND
	ld [wDestinationMap], a
	ld hl, wStatusFlags6
	set BIT_FLY_OR_DUNGEON_WARP, [hl]
	set BIT_NO_MENU_BUTTON_SOUND, [hl]
	ret

VermilionCity_ScriptPointers:
	def_script_pointers
	dw_const VermilionCityDefaultScript,             SCRIPT_VERMILIONCITY_DEFAULT
	dw_const VermilionCityPlayerMovingUp1Script,     SCRIPT_VERMILIONCITY_PLAYER_MOVING_UP1
	dw_const VermilionCityPlayerExitShipScript,      SCRIPT_VERMILIONCITY_PLAYER_EXIT_SHIP
	dw_const VermilionCityPlayerMovingUp2Script,     SCRIPT_VERMILIONCITY_PLAYER_MOVING_UP2
	dw_const VermilionCityPlayerAllowedToPassScript, SCRIPT_VERMILIONCITY_PLAYER_ALLOWED_TO_PASS

VermilionCityDefaultScript:
	CheckEvent EVENT_SS_ANNE_LEFT
	ret nz
	ld a, [wSpritePlayerStateData1FacingDirection]
	and a ; cp SPRITE_FACING_DOWN
	jr nz, .return
	ld hl, SSAnneTicketCheckCoords
	call ArePlayerCoordsInArray
	jr nc, .return
	xor a
	ldh [hJoyHeld], a
	ld [wSavedCoordIndex], a ; unnecessary
	ld a, TEXT_VERMILIONCITY_SAILOR1
	ldh [hTextID], a
	call DisplayTextID
	ld b, S_S_TICKET
	predef GetQuantityOfItemInBag
	ld a, b
	and a
	ret nz
	ld a, PAD_UP
	ld [wSimulatedJoypadStatesEnd], a
	ld a, $1
	ld [wSimulatedJoypadStatesIndex], a
	call StartSimulatingJoypadStates
	ld a, SCRIPT_VERMILIONCITY_PLAYER_MOVING_UP1
	ld [wVermilionCityCurScript], a
	ret

.return
	ret

SSAnneTicketCheckCoords:
	dbmapcoord 18, 30
	db -1 ; end

VermilionCityPlayerAllowedToPassScript:
	ld hl, SSAnneTicketCheckCoords
	call ArePlayerCoordsInArray
	ret c
	ld a, SCRIPT_VERMILIONCITY_DEFAULT
	ld [wVermilionCityCurScript], a
	ret

VermilionCityPlayerExitShipScript:
	ld a, PAD_BUTTONS | PAD_CTRL_PAD
	ld [wJoyIgnore], a
	ld a, PAD_UP
	ld [wSimulatedJoypadStatesEnd], a
	ld [wSimulatedJoypadStatesEnd + 1], a
	ld a, 2
	ld [wSimulatedJoypadStatesIndex], a
	call StartSimulatingJoypadStates
	ld a, SCRIPT_VERMILIONCITY_PLAYER_MOVING_UP2
	ld [wVermilionCityCurScript], a
	ret

VermilionCityPlayerMovingUp2Script:
	ld a, [wSimulatedJoypadStatesIndex]
	and a
	ret nz
	xor a
	ld [wJoyIgnore], a
	ldh [hJoyHeld], a
	ld a, SCRIPT_VERMILIONCITY_DEFAULT
	ld [wVermilionCityCurScript], a
	ret

VermilionCityPlayerMovingUp1Script:
	ld a, [wSimulatedJoypadStatesIndex]
	and a
	ret nz
	ld c, 10
	call DelayFrames
	ld a, SCRIPT_VERMILIONCITY_DEFAULT
	ld [wVermilionCityCurScript], a
	ret

VermilionCity_TextPointers:
	def_text_pointers
	dw_const VermilionCityBeautyText,             TEXT_VERMILIONCITY_BEAUTY
	dw_const VermilionCityGambler1Text,           TEXT_VERMILIONCITY_GAMBLER1
	dw_const VermilionCitySailor1Text,            TEXT_VERMILIONCITY_SAILOR1
	dw_const VermilionCityGambler2Text,           TEXT_VERMILIONCITY_GAMBLER2
	dw_const VermilionCityMachopText,             TEXT_VERMILIONCITY_MACHOP
	dw_const VermilionCitySailor2Text,            TEXT_VERMILIONCITY_SAILOR2
	dw_const VermilionCityOfficerJennyText,       TEXT_VERMILIONCITY_OFFICER_JENNY
	dw_const VermilionCitySignText,               TEXT_VERMILIONCITY_SIGN
	dw_const VermilionCityNoticeSignText,         TEXT_VERMILIONCITY_NOTICE_SIGN
	dw_const MartSignText,                        TEXT_VERMILIONCITY_MART_SIGN
	dw_const PokeCenterSignText,                  TEXT_VERMILIONCITY_POKECENTER_SIGN
	dw_const VermilionCityPokemonFanClubSignText, TEXT_VERMILIONCITY_POKEMON_FAN_CLUB_SIGN
	dw_const VermilionCityGymSignText,            TEXT_VERMILIONCITY_GYM_SIGN
	dw_const VermilionCityHarborSignText,         TEXT_VERMILIONCITY_HARBOR_SIGN

VermilionCityBeautyText:
	text_far _VermilionCityBeautyText
	text_end

VermilionCityGambler1Text:
	text_asm
	CheckEvent EVENT_SS_ANNE_LEFT
	jr nz, .ship_departed
	ld hl, .DidYouSeeText
	call PrintText
	jr .text_script_end
.ship_departed
	ld hl, .SSAnneDepartedText
	call PrintText
.text_script_end
	jp TextScriptEnd

.DidYouSeeText:
	text_far _VermilionCityGambler1DidYouSeeText
	text_end

.SSAnneDepartedText:
	text_far _VermilionCityGambler1SSAnneDepartedText
	text_end

VermilionCitySailor1Text:
	text_asm
	CheckEvent EVENT_SS_ANNE_LEFT
	jr nz, .seagallop_ferry
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_RIGHT
	jr z, .welcome_player
	ld hl, .inFrontOfOrBehindGuardCoords
	call ArePlayerCoordsInArray
	jr nc, .ticket_prompt
.welcome_player
	ld hl, .WelcomeToSSAnneText
	call PrintText
	jr .done
.ticket_prompt
	ld hl, .DoYouHaveATicketText
	call PrintText
	ld b, S_S_TICKET
	predef GetQuantityOfItemInBag
	ld a, b
	and a
	jr nz, .has_ticket
	ld hl, .YouNeedATicketText
	call PrintText
	jr .done
.has_ticket
	ld hl, .FlashedTicketText
	call PrintText
	ld a, SCRIPT_VERMILIONCITY_PLAYER_ALLOWED_TO_PASS
	ld [wVermilionCityCurScript], a
.done
	jp TextScriptEnd

.seagallop_ferry
	ld hl, .SeagallopPromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .two_island
	ld a, ONE_ISLAND
	jr .set_destination
.two_island
	CheckEvent EVENT_SEVII_MET_CELIO
	jr z, .four_island
	ld hl, .TwoIslandPromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .three_island
	ld a, TWO_ISLAND
	jr .set_destination
.three_island
	ld hl, .ThreeIslandPromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .four_island
	ld a, THREE_ISLAND
	jr .set_destination
.four_island
	CheckEvent EVENT_SEVII_GAVE_RUBY
	jr z, .seven_island
	ld hl, .FourIslandPromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .five_island
	ld a, FOUR_ISLAND
	jr .set_destination
.five_island
	ld hl, .FiveIslandPromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .six_island
	ld a, FIVE_ISLAND
	jr .set_destination
.six_island
	ld hl, .SixIslandPromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .seven_island
	ld a, SIX_ISLAND
	jr .set_destination
.seven_island
	CheckEvent EVENT_SEVII_GAVE_SAPPHIRE
	jr z, .faraway_island
	ld hl, .SevenIslandPromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .faraway_island
	ld a, SEVEN_ISLAND
	jr .set_destination
.faraway_island
	CheckEvent EVENT_GOT_OLD_SEA_MAP
	jr z, .seagallop_decline
	ld hl, .FarawayPromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .seagallop_decline
	ld a, FARAWAY_ISLAND
	ld [wDestinationMap], a
	ld hl, .FarawaySetSailText
	call PrintText
	jr .set_sail
.set_destination
	ld [wDestinationMap], a
	ld hl, .SeagallopSetSailText
	call PrintText
.set_sail
	ld hl, wStatusFlags6
	set BIT_FLY_OR_DUNGEON_WARP, [hl]
	set BIT_NO_MENU_BUTTON_SOUND, [hl]
	ld a, SFX_GO_OUTSIDE
	call PlaySound
	call WaitForSoundToFinish
	jp TextScriptEnd
.seagallop_decline
	ld hl, .SeagallopDeclineText
	call PrintText
	jp TextScriptEnd

.SeagallopPromptText:
	text_far _VermilionCitySeagallopPromptText
	text_end
.TwoIslandPromptText:
	text_far _VermilionCitySeagallopTwoIslandPromptText
	text_end
.ThreeIslandPromptText:
	text_far _VermilionCitySeagallopThreeIslandPromptText
	text_end
.FourIslandPromptText:
	text_far _VermilionCitySeagallopFourIslandPromptText
	text_end
.FiveIslandPromptText:
	text_far _VermilionCitySeagallopFiveIslandPromptText
	text_end
.SixIslandPromptText:
	text_far _VermilionCitySeagallopSixIslandPromptText
	text_end
.SevenIslandPromptText:
	text_far _VermilionCitySeagallopSevenIslandPromptText
	text_end
.SeagallopSetSailText:
	text_far _VermilionCitySeagallopSetSailText
	text_end
.SeagallopDeclineText:
	text_far _VermilionCitySeagallopDeclineText
	text_end
.FarawayPromptText:
	text_far _VermilionCityFarawayPromptText
	text_end
.FarawaySetSailText:
	text_far _VermilionCityFarawaySetSailText
	text_end

.inFrontOfOrBehindGuardCoords
	dbmapcoord 19, 29 ; in front of guard
	dbmapcoord 19, 31 ; behind guard
	db -1 ; end

.WelcomeToSSAnneText:
	text_far _VermilionCitySailor1WelcomeToSSAnneText
	text_end

.DoYouHaveATicketText:
	text_far _VermilionCitySailor1DoYouHaveATicketText
	text_end

.FlashedTicketText:
	text_far _VermilionCitySailor1FlashedTicketText
	text_end

.YouNeedATicketText:
	text_far _VermilionCitySailor1YouNeedATicketText
	text_end

VermilionCityGambler2Text:
	text_far _VermilionCityGambler2Text
	text_end

VermilionCityMachopText:
	text_far _VermilionCityMachopText
	text_asm
	ld a, MACHOP
	call PlayCry
	call WaitForSoundToFinish
	ld hl, .StompingTheLandFlatText
	ret

.StompingTheLandFlatText:
	text_far _VermilionCityMachopStompingTheLandFlatText
	text_end

VermilionCitySailor2Text:
	text_far _VermilionCitySailor2Text
	text_end

VermilionCitySignText:
	text_asm
	farcall VermilionCityPrintSignText
	jp TextScriptEnd

VermilionCityNoticeSignText:
	text_asm
	farcall VermilionCityPrintNoticeSignText
	jp TextScriptEnd

VermilionCityPokemonFanClubSignText:
	text_asm
	farcall VermilionCityPrintPokemonFanClubSignText
	jp TextScriptEnd

VermilionCityGymSignText:
	text_asm
	farcall VermilionCityPrintGymSignText
	jp TextScriptEnd

VermilionCityHarborSignText:
	text_asm
	farcall VermilionCityPrintHarborSignText
	jp TextScriptEnd

VermilionCityOfficerJennyText:
	text_asm
	farcall VermilionCityPrintOfficerJennyText
	jp TextScriptEnd
