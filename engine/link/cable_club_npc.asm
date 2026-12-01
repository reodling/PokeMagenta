CableClubNPC::
	ld hl, StadiumWelcomeText
	call PrintText
.mainMenu
	call SaveScreenTilesToBuffer2
	hlcoord 0, 0
	lb bc, 6, 16
	call TextBoxBorder
	hlcoord 2, 1
	ld de, StadiumMainMenuText
	call PlaceString
	call UpdateSprites
	ld hl, wTopMenuItemY
	ld a, 1
	ld [hli], a ; wTopMenuItemY
	ld a, 1
	ld [hli], a ; wTopMenuItemX
	xor a
	ld [hli], a ; wCurrentMenuItem
	inc hl
	ld a, 2
	ld [hli], a ; wMaxMenuItem
	ld a, PAD_A | PAD_B
	ld [hli], a ; wMenuWatchedKeys
	xor a
	ld [hl], a ; wLastMenuItem
	call HandleMenuInput
	bit B_PAD_B, a
	jr nz, .cancel
	ld a, [wCurrentMenuItem]
	and a
	jr z, .choseHelpDesk
	cp 1
	jr z, .chosePrizeExchange
.cancel
	call LoadScreenTilesFromBuffer2
	ld hl, StadiumComeAgainText
	call PrintText
	ret

.chosePrizeExchange
	call LoadScreenTilesFromBuffer2
	farcall RunPrizeExchangeMenu
	jp .mainMenu

.choseHelpDesk
	call LoadScreenTilesFromBuffer2
.helpLoop
	call SaveScreenTilesToBuffer2
	hlcoord 0, 0
	lb bc, 8, 16
	call TextBoxBorder
	hlcoord 2, 1
	ld de, HelpDeskMenuText
	call PlaceString
	call UpdateSprites
	ld hl, wTopMenuItemY
	ld a, 1
	ld [hli], a ; wTopMenuItemY
	ld a, 1
	ld [hli], a ; wTopMenuItemX
	xor a
	ld [hli], a ; wCurrentMenuItem
	inc hl
	ld a, 3
	ld [hli], a ; wMaxMenuItem
	ld a, PAD_A | PAD_B
	ld [hli], a ; wMenuWatchedKeys
	xor a
	ld [hl], a ; wLastMenuItem
	call HandleMenuInput
	bit B_PAD_B, a
	jr nz, .helpBack
	ld a, [wCurrentMenuItem]
	and a
	jr z, .helpStorage
	cp 1
	jr z, .helpOakLeague
	cp 2
	jr z, .helpLinkPC
.helpBack
	call LoadScreenTilesFromBuffer2
	jp .mainMenu

.helpStorage
	call LoadScreenTilesFromBuffer2
	ld hl, HelpStorageText
	call PrintText
	jr .helpLoop

.helpOakLeague
	call LoadScreenTilesFromBuffer2
	ld hl, HelpOakLeagueText
	call PrintText
	jr .helpLoop

.helpLinkPC
	call LoadScreenTilesFromBuffer2
	ld hl, HelpLinkPCText
	call PrintText
	jr .helpLoop

StadiumWarpToMap::
	xor a
	ld [wCableClubDestinationMap], a
	ldh [hSerialConnectionStatus], a
	ld [wLinkState], a
	ld [wEnteringCableClub], a
	ld [wStatusFlags3], a
	ld [wJoyIgnore], a
	ld hl, wStatusFlags5
	res BIT_SCRIPTED_MOVEMENT_STATE, [hl]
	res BIT_SCRIPTED_NPC_MOVEMENT, [hl]
	ld a, [wLastMap]
	ld [wDestinationMap], a
	ld a, $ff
	ld [wDestinationWarpID], a
	ld hl, wStatusFlags6
	set BIT_DEBUG_MODE, [hl]
	jpfar SpecialEnterMap

StadiumWelcomeText:
	text "Welcome to the"
	line "CABLE CLUB DESK!"
	para "How may I help"
	line "you today?"
	prompt

StadiumMainMenuText:
	db   "PC HELP DESK"
	next "TOKEN EXCHANGE"
	next "GOODBYE@"

HelpDeskMenuText:
	db   "STORAGE PCs"
	next "OAK / LEAGUE"
	next "LINK PC"
	next "BACK@"

HelpStorageText:
	text "BILL's PC stores"
	line "your #MON in"
	cont "remote BOXES."
	para "<PLAYER>'s PC keeps"
	line "your extra items"
	cont "safe anytime!"
	prompt

HelpOakLeagueText:
	text "PROF.OAK's PC"
	line "rates your"
	cont "#DEX progress."
	para "<PKMN>LEAGUE PC"
	line "shows your HALL"
	cont "OF FAME teams!"
	prompt

HelpLinkPCText:
	text "LINK PC connects"
	line "you to DIGITAL"
	cont "LEAGUE cups!"
	para "Enter your own"
	line "team or a RENTAL"
	cont "TEAM to earn"
	cont "LINK TOKENS (LT)!"
	prompt

StadiumComeAgainText:
	text "Enjoy the CABLE"
	line "CLUB terminals!"
	done

CloseLinkConnection:
	ret
