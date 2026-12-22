BootOakSpeech::
	xor a
	ldh [hAutoBGTransferDest], a
	ld a, HIGH(vBGMap1)
	ldh [hAutoBGTransferDest + 1], a
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	ld hl, rLCDC
	set B_LCDC_BG_MAP, [hl]
	farcall PlayShootingStar
	call StopAllMusic
	call ClearScreen
	call LoadFontTilePatterns
	xor a
	ldh [hAutoBGTransferDest], a
	ld a, HIGH(vBGMap0)
	ldh [hAutoBGTransferDest + 1], a
	ld a, $90
	ldh [hWY], a
	ldh [rWY], a
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	call Delay3
	farcall BootCheckSave
	xor a
	ldh [hAutoBGTransferDest], a
	ld a, HIGH(vBGMap0)
	ldh [hAutoBGTransferDest + 1], a
	xor a
	ldh [hAutoBGTransferDest], a
	ld a, HIGH(vBGMap0)
	ldh [hAutoBGTransferDest + 1], a
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call LoadFontTilePatterns
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call GBPalNormal
	ld a, 1
	ld [wUnusedFlag], a
	ld a, [wSaveFileStatus]
	cp 2
	jp nz, OakSpeech
	farjp OakKnowAlreadyCutscene

PrepareOakSpeech:
	ld a, [wLetterPrintingDelayFlags]
	push af
	ld a, [wOptions]
	push af
	ld a, [wBackgroundPalette]
	push af
	; Retrieve BIT_DEBUG_MODE set in DebugMenu for StartNewGameDebug.
	; BUG: StartNewGame carries over BIT_ALWAYS_ON_BIKE from previous save files,
	; which causes CheckForceBikeOrSurf to not return.
	; To fix this in debug builds, reset BIT_ALWAYS_ON_BIKE here or in StartNewGame.
	; In non-debug builds, the instructions can be removed.
	ld a, [wStatusFlags6]
	push af
	ld a, [wPrinterSettings]
	push af
	ld hl, wPlayerName
	ld bc, wBoxDataEnd - wPlayerName
	xor a
	call FillMemory
	ld hl, wSpriteDataStart
	ld bc, wSpriteDataEnd - wSpriteDataStart
	xor a
	call FillMemory
	xor a
	ld [wSurfingMinigameHiScore], a
	ld [wSurfingMinigameHiScore + 1], a
	ld [wSurfingMinigameHiScore + 2], a
	pop af
	ld [wPrinterSettings], a
	pop af
	ld [wStatusFlags6], a
	pop af
	ld [wOptions], a
	pop af
	ld [wBackgroundPalette], a
	pop af
	ld [wLetterPrintingDelayFlags], a
	ld a, [wOptionsInitialized]
	and a
	call z, InitOptions
	; These debug names are used for StartNewGameDebug.
	; FightDebugMenu uses the debug names from DebugMenu.
	; A variant of this process is performed in PrepareTitleScreen.
	ld hl, DebugNewGamePlayerName
	ld de, wPlayerName
	ld bc, NAME_LENGTH
	call CopyData
	ld hl, DebugNewGameRivalName
	ld de, wRivalName
	ld bc, NAME_LENGTH
	call CopyData ; rip optimizations
	ret

OakSpeech:
	call StopAllMusic
	ld a, BANK(Music_Routes2)
	ld c, a
	ld a, MUSIC_ROUTES2
	call PlayMusic
	call ClearScreen
	call LoadTextBoxTilePatterns
	call PrepareOakSpeech
	predef InitPlayerData2
	ld hl, wNumBoxItems
	ld a, POTION
	ld [wCurItem], a
	ld a, 1
	ld [wItemQuantity], a
	call AddItemToInventory
	ld a, [wDefaultMap]
	ld [wDestinationMap], a
	call PrepareForSpecialWarp
	xor a
	ldh [hTileAnimations], a
	ld a, [wStatusFlags6]
	bit BIT_DEBUG_MODE, a
	jp nz, .debugGenderSelection
	farcall OakIntroCutscene
	xor a
	ld [wUnusedFlag], a
	call ChoosePlayerGender
	call GBFadeOutToWhite
	call ClearScreen
	call GetPlayerFrontPic
	ld b, l
	ld c, 0
	call IntroDisplayPicCenteredOrUpperRight
	call MovePicLeft
	ld hl, IntroducePlayerText
	call PrintText
	call ChoosePlayerName
	call GBFadeOutToWhite
	call ClearScreen
	call ShowRivalLineup
	call PrintRivalIntroText
	call ChooseRivalName
	call GBFadeOutToWhite
	call ClearScreen
	call ChooseStarterOrPartnerMode
	jr .skipSpeech
.debugGenderSelection
	call GBFadeOutToWhite
	call ClearScreen
	ld hl, ChoosePlayerGenderText
	call PrintText
	call ChoosePlayerGender
	ld a, [wCurrentMenuItem]
	ld [wPlayerGender], a
	jp .skipSpeech
.skipSpeech
	call GBFadeOutToWhite
	call ClearScreen
	call GetPlayerFrontPic
	ld b, l
	ld c, 0
	call IntroDisplayPicCenteredOrUpperRight
	call GBFadeInFromWhite
	ld a, [wStatusFlags3]
	and a ; ???
	jr nz, .next
	ld hl, OakSpeechText3
	call PrintText
.next
	ldh a, [hLoadedROMBank]
	push af
	ld a, SFX_SHRINK
	call PlaySound
	pop af
; bug: switching ROM Bank should not happen outside of Home Bank
; This code does nothing, as PlaySound does all necessary Bank switch
; It looks like a leftover from an early development stage
	call BankswitchCommon
	ld c, 4
	call DelayFrames
	call GetPlayerOverworldSprite
	ld b, l
	ld hl, vSprites
	ld c, $0C
	call CopyVideoData
	ld de, ShrinkPic1
	lb bc, BANK(ShrinkPic1), $00
	call IntroDisplayPicCenteredOrUpperRight
	ld c, 4
	call DelayFrames
	ld de, ShrinkPic2
	lb bc, BANK(ShrinkPic2), $00
	call IntroDisplayPicCenteredOrUpperRight
	call ResetPlayerSpriteData
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(Music_PalletTown)
	ld [wAudioROMBank], a
	ld [wAudioSavedROMBank], a
	ld a, 10
	ld [wAudioFadeOutControl], a
	call StopAllMusic
	pop af
; bug: switching ROM Bank should not happen outside of Home Bank
	call BankswitchCommon
	ld c, 20
	call DelayFrames
	hlcoord 6, 5
	lb bc, 7, 7
	call ClearScreenArea
	call LoadTextBoxTilePatterns
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	ld c, 50
	call DelayFrames
	call GBFadeOutToWhite
	call ClearScreen
	ret

OakSpeechText1:
	text_far _OakSpeechText1
	text_end

OakSpeechText2:
	text_far _OakSpeechText2A
	text_end

IntroducePlayerText:
	text_far _IntroducePlayerText
	text_end

PrintRivalIntroText:
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .daisy
	cp PLAYER_YELLOW
	jr z, .trace
	cp PLAYER_CYAN
	jr z, .trace
	ld hl, IntroduceRivalTextBlue
	jp PrintText
.daisy
	ld hl, IntroduceRivalTextDaisy
	jp PrintText
.trace
	ld hl, IntroduceRivalTextTrace
	jp PrintText

IntroduceRivalTextBlue:
	text_far _IntroduceRivalTextBlue
	text_end
IntroduceRivalTextDaisy:
	text_far _IntroduceRivalTextDaisy
	text_end
IntroduceRivalTextTrace:
	text_far _IntroduceRivalTextTrace
	text_end
OakSpeechTextWhatAboutYou:
	text_far _OakSpeechText2WhatAboutYou
	text_end
OakSpeechTextKnowAlready:
	text_far _OakSpeechText2KnowAlready
	text_end

OakSpeechText3:
	text_far _OakSpeechText3
	text_end

ChoosePlayerGenderText:
	text_far _ChoosePlayerGenderText
	text_end

GetRivalIntroPic::
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .daisy
	cp PLAYER_YELLOW
	jr z, .trace
	cp PLAYER_CYAN
	jr z, .trace
	ld de, BluePic
	ld l, BANK(BluePic)
	ret
.daisy
	ld de, Rival1Pic
	ld l, BANK(Rival1Pic)
	ret
.trace
	ld de, TracePic
	ld l, BANK(TracePic)
	ret

ChoosePlayerGender:
	xor a
	ld [wPlayerGender], a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	call DrawProtagonistSilhouettes
	call SetAllProtagonistsMonochrome
	ld hl, ChoosePlayerGenderText
	call PrintText
	call UpdateProtagonistHighlight
.menuLoop
	call JoypadLowSensitivity
	ldh a, [hJoyPressed]
	bit B_PAD_A, a
	jr nz, .confirmed
	bit B_PAD_LEFT, a
	jr nz, .moveLeft
	bit B_PAD_RIGHT, a
	jr nz, .moveRight
	call DelayFrame
	jr .menuLoop
.moveLeft
	ld a, [wPlayerGender]
	dec a
	and $03
	ld [wPlayerGender], a
	ld a, SFX_PRESS_AB
	call PlaySound
	call UpdateProtagonistHighlight
	jr .menuLoop
.moveRight
	ld a, [wPlayerGender]
	inc a
	and $03
	ld [wPlayerGender], a
	ld a, SFX_PRESS_AB
	call PlaySound
	call UpdateProtagonistHighlight
	jr .menuLoop
.confirmed
	ld a, SFX_PRESS_AB
	call PlaySound
	call ResetOakSpeechOnCGBAttributes
	call ClearScreen
	call Delay3
	call GetPlayerFrontPic
	ld b, l
	ld c, 0
	jp IntroDisplayPicCenteredOrUpperRight

DrawProtagonistSilhouettes:
	call ClearScreen
	xor a
	ld [wNumHoFTeams], a
.loop
	ld a, [wNumHoFTeams]
	cp 4
	jp nc, .doneLoad
	ld [wPlayerGender], a
	call GetPlayerFrontPic
	ld a, l
	call UncompressSpriteFromDE
	ld a, BANK("Sprite Buffers")
	call OpenSRAM
	ld hl, sSpriteBuffer1
	ld de, sSpriteBuffer0
	ld bc, 2 * SPRITEBUFFERSIZE
	call CopyData
	call CloseSRAM
	ld de, wOverworldMap
	call InterlaceMergeSpriteBuffers
	call DisableLCD
	ld a, BANK("Sprite Buffers")
	call OpenSRAM
	call FindFirstNonBlankColumn
	push hl
	ld a, [wNumHoFTeams]
	ld c, a
	ld b, 0
	ld hl, .VramOffsets
	add hl, bc
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	pop hl
	ld c, 4
.copyCol4
	push bc
	ld bc, 6 * 16
	call CopyData
	ld bc, 16
	add hl, bc
	pop bc
	dec c
	jr nz, .copyCol4
	call CloseSRAM
	call EnableLCD
	ld a, [wNumHoFTeams]
	ld c, a
	ld b, 0
	ld hl, .ScreenCoords
	add hl, bc
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld h, d
	ld l, e
	ld a, [wNumHoFTeams]
	add a
	add a
	add a
	ld b, a
	add a
	add b
	ld [wNamedObjectIndex], a
	ld a, [wNumHoFTeams]
	ld [wMiscFlags], a
	call Blit4x7Portrait
	ld hl, wNumHoFTeams
	inc [hl]
	jp .loop
.doneLoad
	xor a
	ld [wPlayerGender], a
	ld [wNumHoFTeams], a
	call SetAllProtagonistsMonochrome
	jp GBPalNormal

.VramOffsets:
	dw vFrontPic + 0 * 24 * 16, vFrontPic + 1 * 24 * 16, vFrontPic + 2 * 24 * 16, vFrontPic + 3 * 24 * 16
.ScreenCoords:
	dwcoord 2, 4
	dwcoord 6, 4
	dwcoord 10, 4
	dwcoord 14, 4

FindFirstNonBlankColumn:
	ld hl, sSpriteBuffer1
	ld d, 0
.colCheck
	push hl
	ld bc, 7 * 16
.byteLoop
	ld a, [hli]
	and a
	jr nz, .found
	dec bc
	ld a, b
	or c
	jr nz, .byteLoop
	pop hl
	ld bc, 7 * 16
	add hl, bc
	inc d
	ld a, d
	cp 3
	jr c, .colCheck
	ret
.found
	pop hl
	ret

Blit4x7Portrait:
	ld c, 4
.colLoop
	push bc
	push hl
	ld b, 6
.rowLoop
	ld a, [wNamedObjectIndex]
	ld [hl], a
	inc a
	ld [wNamedObjectIndex], a
	call SetTileCGBAttrAtHL
	ld de, SCREEN_WIDTH
	add hl, de
	dec b
	jr nz, .rowLoop
	pop hl
	inc hl
	pop bc
	dec c
	jr nz, .colLoop
	ret

Blit5x7Portrait:
	ld c, 5
.colLoop
	push bc
	push hl
	ld b, 6
.rowLoop
	ld a, [wNamedObjectIndex]
	ld [hl], a
	inc a
	ld [wNamedObjectIndex], a
	call SetTileCGBAttrAtHL
	ld de, SCREEN_WIDTH
	add hl, de
	dec b
	jr nz, .rowLoop
	pop hl
	inc hl
	pop bc
	dec c
	jr nz, .colLoop
	ret

SetTileCGBAttrAtHL:
	ldh a, [hOnCGB]
	and a
	ret z
	push hl
	push bc
	ld bc, -wTileMap
	add hl, bc
	ld b, 0
.div20
	ld a, h
	and a
	jr nz, .sub20
	ld a, l
	cp SCREEN_WIDTH
	jr c, .doneDiv20
.sub20
	ld de, -SCREEN_WIDTH
	add hl, de
	inc b
	jr .div20
.doneDiv20
	ld a, l
	ld e, a
	ld d, 0
	ld h, 0
	ld l, b
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, de
	ld bc, vBGMap0
	add hl, bc
	ld a, 1
	ldh [rVBK], a
.waitVRAM
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .waitVRAM
	ld a, [wMiscFlags]
	ld [hl], a
	xor a
	ldh [rVBK], a
	pop bc
	pop hl
	ret

ResetOakSpeechOnCGBAttributes:
	ldh a, [hOnCGB]
	and a
	ret z
	ld a, 1
	ldh [rVBK], a
	ld hl, vBGMap0
	ld bc, $400
	xor a
	call FillMemory
	xor a
	ldh [rVBK], a
	ret

UpdateProtagonistHighlight:
	hlcoord 3, 3
	ld [hl], ' '
	hlcoord 7, 3
	ld [hl], ' '
	hlcoord 11, 3
	ld [hl], ' '
	hlcoord 15, 3
	ld [hl], ' '
	ld a, [wPlayerGender]
	ld c, a
	ld b, 0
	ld hl, .ArrowCoords
	add hl, bc
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, '▼'
	ld [de], a
	hlcoord 1, 1
	ld bc, 18
	ld a, ' '
	call FillMemory
	ld a, [wPlayerGender]
	ld c, a
	ld b, 0
	ld hl, .NamePtrs
	add hl, bc
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	hlcoord 7, 1
	call PlaceString
	ldh a, [hOnCGB]
	and a
	ret z
	xor a
	ld [wNumHoFTeams], a
.palLoop
	ld a, [wNumHoFTeams]
	cp 4
	jr nc, .donePal
	ld b, a
	ld a, [wPlayerGender]
	cp b
	jr z, .activePal
	ld a, b
	call LoadSilhouetteCGBPalette
	jr .nextPal
.activePal
	ld a, b
	ld hl, .ActivePalPtrs
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, [wNumHoFTeams]
	call WriteCGBBGPalette8Bytes
.nextPal
	ld hl, wNumHoFTeams
	inc [hl]
	jr .palLoop
.donePal
	xor a
	ld [wNumHoFTeams], a
	ret

.ArrowCoords:
	dwcoord 3, 3
	dwcoord 7, 3
	dwcoord 11, 3
	dwcoord 15, 3
.NamePtrs:
	dw .NameRed, .NameGreen, .NameYellow, .NameCyan
.NameRed:
	db "  RED@"
.NameGreen:
	db " GREEN@"
.NameYellow:
	db "YELLOW@"
.NameCyan:
	db " CYAN@"
.ActivePalPtrs:
	dw .PalRed, .PalGreen, .PalYellow, .PalCyan
.PalRed:
	RGB 31, 31, 31
	RGB 31, 19, 00
	RGB 31, 07, 00
	RGB 03, 03, 03
.PalGreen:
	RGB 31, 31, 31
	RGB 17, 31, 11
	RGB 01, 22, 06
	RGB 03, 03, 03
.PalYellow:
	RGB 31, 31, 31
	RGB 31, 31, 00
	RGB 28, 14, 00
	RGB 03, 03, 03
.PalCyan:
	RGB 31, 31, 31
	RGB 16, 26, 31
	RGB 00, 17, 31
	RGB 03, 03, 03
.MonochromePal:
	RGB 31, 31, 31
	RGB 21, 21, 21
	RGB 11, 11, 11
	RGB 00, 00, 00
.SilhouettePal:
	RGB 31, 31, 31
	RGB 21, 21, 21
	RGB 11, 11, 11
	RGB 00, 00, 00

SetAllProtagonistsMonochrome:
	ldh a, [hOnCGB]
	and a
	ret z
	xor a
.loop
	cp 4
	ret nc
	push af
	ld de, UpdateProtagonistHighlight.MonochromePal
	call WriteCGBBGPalette8Bytes
	pop af
	inc a
	jr .loop

LoadSilhouetteCGBPalette:
	ld de, UpdateProtagonistHighlight.SilhouettePal
WriteCGBBGPalette8Bytes:
	add a
	add a
	add a
	push af
	push de
	ld c, a
	ld b, 0
	ld hl, wBGPPalsBuffer
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	push hl
	ld bc, 8
	call CopyData
	pop de
	pop af
	or $80
	ldh [rBGPI], a
	ld c, 8
.wait
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .wait
	ld a, [de]
	ldh [rBGPD], a
	inc de
	dec c
	jr nz, .wait
	ret

ShowRivalLineup:
	call ClearScreen
	call ResetOakSpeechOnCGBAttributes
	ld de, BluePic
	ld a, BANK(BluePic)
	ld bc, vFrontPic + 0 * 30 * 16
	call Load5x7FrontPicToVRAM
	hlcoord 2, 4
	xor a
	ld [wNamedObjectIndex], a
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld de, Rival1Pic
	ld a, BANK(Rival1Pic)
	ld bc, vFrontPic + 1 * 30 * 16
	call Load5x7FrontPicToVRAM
	hlcoord 8, 4
	ld a, 30
	ld [wNamedObjectIndex], a
	ld a, 1
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld de, TracePic
	ld a, BANK(TracePic)
	ld bc, vFrontPic + 2 * 30 * 16
	call Load5x7FrontPicToVRAM
	hlcoord 14, 4
	ld a, 60
	ld [wNamedObjectIndex], a
	ld a, 2
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ldh a, [hOnCGB]
	and a
	jr z, .fadeIn
	xor a
	call LoadSilhouetteCGBPalette
	ld a, 1
	call LoadSilhouetteCGBPalette
	ld a, 2
	call LoadSilhouetteCGBPalette
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .litDaisy
	cp PLAYER_YELLOW
	jr z, .litTrace
	cp PLAYER_CYAN
	jr z, .litTrace
	ld de, .PalBlue
	xor a
	call WriteCGBBGPalette8Bytes
	jr .fadeIn
.litDaisy
	ld de, .PalDaisy
	ld a, 1
	call WriteCGBBGPalette8Bytes
	jr .fadeIn
.litTrace
	ld de, .PalTrace
	ld a, 2
	call WriteCGBBGPalette8Bytes
.fadeIn
	jp FadeInIntroPic

.PalBlue:
	RGB 31, 31, 31
	RGB 30, 21, 14
	RGB 08, 12, 28
	RGB 04, 04, 07
.PalDaisy:
	RGB 31, 31, 31
	RGB 31, 22, 16
	RGB 28, 12, 18
	RGB 06, 03, 05
.PalTrace:
	RGB 31, 31, 31
	RGB 30, 22, 15
	RGB 24, 15, 05
	RGB 05, 04, 02

Load5x7FrontPicToVRAM:
	push bc
	call UncompressSpriteFromDE
	ld a, BANK("Sprite Buffers")
	call OpenSRAM
	ld hl, sSpriteBuffer1
	ld de, sSpriteBuffer0
	ld bc, 2 * SPRITEBUFFERSIZE
	call CopyData
	call CloseSRAM
	ld de, wOverworldMap
	call InterlaceMergeSpriteBuffers
	call DisableLCD
	ld a, BANK("Sprite Buffers")
	call OpenSRAM
	pop de
	ld hl, sSpriteBuffer1 + 8 * 16
	ld c, 5
.copyCol5
	push bc
	ld bc, 6 * 16
	call CopyData
	ld bc, 16
	add hl, bc
	pop bc
	dec c
	jr nz, .copyCol5
	call CloseSRAM
	jp EnableLCD

ChooseStarterOrPartnerMode:
	call ResetOakSpeechOnCGBAttributes
	ResetEvent EVENT_STANDARD_STARTER_MODE
	call DrawPartnerSilhouettes
	ld hl, ChooseJourneyStyleText
	call PrintText
.loop
	call JoypadLowSensitivity
	ldh a, [hJoyPressed]
	bit B_PAD_A, a
	jr nz, .done
	bit B_PAD_LEFT, a
	jr nz, .toggle
	bit B_PAD_RIGHT, a
	jr nz, .toggle
	bit B_PAD_UP, a
	jr nz, .toggle
	bit B_PAD_DOWN, a
	jr nz, .toggle
	call DelayFrame
	jr .loop
.toggle
	ld a, SFX_PRESS_AB
	call PlaySound
	CheckEvent EVENT_STANDARD_STARTER_MODE
	jr nz, .setPartner
	SetEvent EVENT_STANDARD_STARTER_MODE
	call DrawStarterSilhouettes
	jr .loop
.setPartner
	ResetEvent EVENT_STANDARD_STARTER_MODE
	call DrawPartnerSilhouettes
	jr .loop
.done
	ld a, SFX_PRESS_AB
	call PlaySound
	jp ResetOakSpeechOnCGBAttributes

DrawStarterSilhouettes:
	call ClearScreen
	call ResetOakSpeechOnCGBAttributes
	ld a, BULBASAUR
	ld bc, vFrontPic + 0 * 30 * 16
	call LoadMon5x7ToVRAM
	hlcoord 2, 3
	xor a
	ld [wNamedObjectIndex], a
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld a, CHARMANDER
	ld bc, vFrontPic + 1 * 30 * 16
	call LoadMon5x7ToVRAM
	hlcoord 8, 3
	ld a, 30
	ld [wNamedObjectIndex], a
	ld a, 1
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld a, SQUIRTLE
	ld bc, vFrontPic + 2 * 30 * 16
	call LoadMon5x7ToVRAM
	hlcoord 14, 3
	ld a, 60
	ld [wNamedObjectIndex], a
	ld a, 2
	ld [wMiscFlags], a
	call Blit5x7Portrait
	hlcoord 2, 11
	ld de, StarterModeLabelText
	call PlaceString
	jr ApplySilhouettePalettes012

DrawPartnerSilhouettes:
	call ClearScreen
	call ResetOakSpeechOnCGBAttributes
	ld a, PIKACHU
	ld bc, vFrontPic + 0 * 30 * 16
	call LoadMon5x7ToVRAM
	hlcoord 4, 3
	xor a
	ld [wNamedObjectIndex], a
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld a, CLEFAIRY
	ld bc, vFrontPic + 1 * 30 * 16
	call LoadMon5x7ToVRAM
	hlcoord 11, 3
	ld a, 30
	ld [wNamedObjectIndex], a
	ld a, 1
	ld [wMiscFlags], a
	call Blit5x7Portrait
	hlcoord 3, 11
	ld de, PartnerModeLabelText
	call PlaceString
ApplySilhouettePalettes012:
	ldh a, [hOnCGB]
	and a
	jr z, .dmg
	xor a
	call LoadSilhouetteCGBPalette
	ld a, 1
	call LoadSilhouetteCGBPalette
	ld a, 2
	call LoadSilhouetteCGBPalette
	ret
.dmg
	ld a, %11111100
	ldh [rBGP], a
	ret

LoadMon5x7ToVRAM:
	push bc
	ld [wCurSpecies], a
	ld [wCurPartySpecies], a
	call GetMonHeader
	ld hl, wMonHFrontSprite - wMonHeader
	call UncompressMonSprite
	pop de
	ld hl, sSpriteBuffer2 + 7 * 16
	ld bc, 35 * 16
	jp CopyData

ChooseJourneyStyleText:
	text "OAK: <PLAYER>!"
	line "Choose a STARTER"
	cont "or find a PARTNER?"
	prompt

StarterModeLabelText:
	db "3-STARTER MODE@"

PartnerModeLabelText:
	db "PARTNER MODE@"

FadeInIntroPic:
	ld hl, IntroFadePalettes
	ld b, 6
.next
	ld a, [hli]
	ldh [rBGP], a
	call UpdateCGBPal_BGP
	ld c, 10
	call DelayFrames
	dec b
	jr nz, .next
	ret

IntroFadePalettes:
	dc 1, 1, 1, 0
	dc 2, 2, 2, 0
	dc 3, 3, 3, 0
	dc 3, 3, 2, 0
	dc 3, 3, 1, 0
	dc 3, 2, 1, 0

MovePicLeft:
	ld a, 119
	ldh [rWX], a
	call DelayFrame

	ld a, %11100100
	ldh [rBGP], a
	call UpdateCGBPal_BGP
.next
	call DelayFrame
	ldh a, [rWX]
	sub 8
	cp $FF
	ret z
	ldh [rWX], a
	jr .next

DisplayPicCenteredOrUpperRight:
	call GetPredefRegisters
IntroDisplayPicCenteredOrUpperRight:
; b = bank
; de = address of compressed pic
; c: 0 = centred, non-zero = upper-right
	push bc
	ld a, b
	call UncompressSpriteFromDE
	ld a, BANK("Sprite Buffers")
	call OpenSRAM
	ld hl, sSpriteBuffer1
	ld de, sSpriteBuffer0
	ld bc, 2 * SPRITEBUFFERSIZE
	call CopyData
	call CloseSRAM
	ld de, wOverworldMap
	call InterlaceMergeSpriteBuffers
	pop bc
	ld a, c
	and a
	hlcoord 15, 1
	jr nz, .next
	hlcoord 6, 4
.next
	xor a
	ldh [hStartTileID], a
	predef_jump CopyUncompressedPicToTilemap

SECTION "Oak Speech Cutscene", ROMX

OakKnowAlreadyCutscene::
	call StopAllMusic
	ld a, BANK(Music_Routes2)
	ld c, a
	ld a, MUSIC_ROUTES2
	call PlayMusic
	call LbSetupBars
	ld de, ProfOakPic
	lb bc, BANK(ProfOakPic), $00
	call LbDisplayPic
	call GBPalNormal
	call LbApplyPal1
	ld de, LbKnow_T1
	call LbTop1
	ld de, LbKnow_B1
	call LbBot1Wait
	call GBFadeOutToWhite
	call LbResetCGB
	jp ClearScreen

OakIntroCutscene::
	; Step 1: Solid black bars first, then Oak fades in inside center frame
	call GBFadeOutToWhite
	call ClearScreen
	call LbSetupBars
	ld de, ProfOakPic
	lb bc, BANK(ProfOakPic), $00
	call LbDisplayPic
	call GBFadeInFromWhite
	call LbRefreshBars
	ld de, LbOak1_T1
	call LbTop1
	ld de, LbOak1_B1
	call LbBot1
	ld de, LbOak1_B2
	call LbBot2Wait
	ld de, LbOak1_T3
	call LbTop1
	ld de, LbOak1_B3
	call LbBot1
	ld de, LbOak1_B4
	call LbBot2Wait
	; Step 2: Wild Nidorino + Oak back sprite + OAM Poke Ball throw & catch
	call LbClearCenter
	ld a, NIDORINO
	ld [wCurSpecies], a
	ld [wCurPartySpecies], a
	call GetMonHeader
	ld b, SET_PAL_POKEMON_WHOLE_SCREEN
	call RunPaletteCommand
	call LbSetupBars
	hlcoord 11, 4
	call LbDrawFrontAt8000
	call LbDrawOakBack
	ld a, NIDORINO
	call PlayCry
	ld de, LbOak2_T1
	call LbTop1
	ld de, LbOak2_T2
	call LbTop2
	ld de, LbOak2_B1
	call LbBot1
	ld de, LbOak2_B2
	call LbBot2Wait
	ld de, LbPets_T1
	call LbTop1
	ld de, LbPets_B1
	call LbBot1
	ld de, LbPets_B2
	call LbBot2Wait
	call LbThrowAndCatchAnim
	ld a, SFX_CAUGHT_MON
	call PlaySound
	call WaitForSoundToFinish
	ld c, 30
	call DelayFrames
	; Step 3: Nidorino vs. Gengar with flash + shake + move SFX
	call LbClearCenter
	ld a, GENGAR
	ld [wCurSpecies], a
	ld [wCurPartySpecies], a
	call GetMonHeader
	ld b, SET_PAL_POKEMON_WHOLE_SCREEN
	call RunPaletteCommand
	call LbSetupBars
	hlcoord 11, 4
	call LbDrawFrontAt8000
	ld a, NIDORINO
	ld [wCurSpecies], a
	ld [wCurPartySpecies], a
	ld [wBattleMonSpecies2], a
	call GetMonHeader
	predef LoadMonBackPic
	hlcoord 2, 6
	ld a, $31
	ldh [hStartTileID], a
	predef CopyUncompressedPicToTilemap
	ld a, GENGAR
	call PlayCry
	ld de, LbFights_T1
	call LbTop1
	ld de, LbFights_B1
	call LbBot1
	ld de, LbFights_B2
	call LbBot2Wait
	; Gengar attacks Nidorino
	ld a, SFX_DAMAGE
	call PlaySound
	call LbFlashLeft
	call LbShake
	call WaitForSoundToFinish
	ld c, 15
	call DelayFrames
	; Nidorino strikes back at Gengar
	ld a, NIDORINO
	call PlayCry
	call WaitForSoundToFinish
	ld a, SFX_DAMAGE
	call PlaySound
	call LbFlashRight
	call LbShake
	call WaitForSoundToFinish
	ld c, 25
	call DelayFrames
	; Step 4: Return to Oak with film bars still continuous
	call LbClearCenter
	ld de, ProfOakPic
	lb bc, BANK(ProfOakPic), $00
	call LbDisplayPic
	call LbSetupBars
	ld de, LbMyself_T1
	call LbTop1
	ld de, LbMyself_B1
	call LbBot1
	ld de, LbMyself_B2
	call LbBot2Wait
	ld de, LbAbout_T1
	call LbTop1
	ld de, LbAbout_B1
	call LbBot1Wait
	call GBFadeOutToWhite
	call LbResetCGB
	call ClearScreen
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	ld b, SET_PAL_GENERIC
	jp RunPaletteCommand

LbThrowAndCatchAnim:
	; Load 8x8 Poke Ball sprite tile into vSprites tile 0
	ld de, .ballGfx
	ld hl, vSprites
	lb bc, BANK(.ballGfx), 1
	call CopyVideoData
	ld a, SFX_BALL_TOSS
	call PlaySound
	ld hl, .arc
.arcLp
	ld a, [hli]
	cp $ff
	jr z, .landed
	ld b, a ; Y
	ld a, [hli]
	ld c, a ; X
	ld de, wShadowOAM
	ld a, b
	ld [de], a
	inc de
	ld a, c
	ld [de], a
	inc de
	xor a
	ld [de], a
	inc de
	ld [de], a
	ld c, 2
	call DelayFrames
	jr .arcLp
.landed
	call ClearSprites
	ld a, SFX_BALL_POOF
	call PlaySound
	hlcoord 11, 4
	lb bc, 7, 7
	call ClearScreenArea
	ld de, .ballGfx
	ld hl, vChars2 tile $68
	lb bc, BANK(.ballGfx), 1
	call CopyVideoData
	hlcoord 14, 9
	ld [hl], $68
	call WaitForSoundToFinish
	; 3 catch wiggle shakes on the Poke Ball
	ld b, 3
.shakeLp
	push bc
	ld c, 20
	call DelayFrames
	ld a, SFX_TINK
	call PlaySound
	hlcoord 14, 9
	ld [hl], $7f
	hlcoord 15, 9
	ld [hl], $68
	ld c, 4
	call DelayFrames
	hlcoord 15, 9
	ld [hl], $7f
	hlcoord 13, 9
	ld [hl], $68
	ld c, 4
	call DelayFrames
	hlcoord 13, 9
	ld [hl], $7f
	hlcoord 14, 9
	ld [hl], $68
	pop bc
	dec b
	jr nz, .shakeLp
	ret
.arc
	db 88, 52, 80, 60, 72, 68, 64, 76, 58, 84, 54, 92, 52, 100
	db 54, 108, 60, 114, 68, 118, 76, 120, 84, 120, $ff
.ballGfx
	db %00111100, %00111100
	db %01111110, %01000010
	db %11111111, %10000001
	db %11100111, %11111111
	db %11100111, %11111111
	db %11111111, %11111111
	db %01111110, %01111110
	db %00111100, %00111100

LbFlashLeft:
	ld b, 3
.lp
	push bc
	hlcoord 2, 6
	lb bc, 7, 7
	call ClearScreenArea
	ld c, 3
	call DelayFrames
	hlcoord 2, 6
	ld a, $31
	ldh [hStartTileID], a
	predef CopyUncompressedPicToTilemap
	ld c, 3
	call DelayFrames
	pop bc
	dec b
	jr nz, .lp
	ret

LbFlashRight:
	ld b, 3
.lp
	push bc
	hlcoord 11, 4
	lb bc, 7, 7
	call ClearScreenArea
	ld c, 3
	call DelayFrames
	hlcoord 11, 4
	xor a
	ldh [hStartTileID], a
	predef CopyUncompressedPicToTilemap
	ld c, 3
	call DelayFrames
	pop bc
	dec b
	jr nz, .lp
	ret

LbShake:
	ld b, 4
.lp
	ld a, 4
	ldh [hSCX], a
	ld c, 3
	call DelayFrames
	ld a, -4
	ldh [hSCX], a
	ld c, 3
	call DelayFrames
	dec b
	jr nz, .lp
	xor a
	ldh [hSCX], a
	ret

LbDrawFrontAt8000:
	call LoadFlippedFrontSpriteByMonIndex
	ld c, 8
	jp DelayFrames

LbDisplayPic:
	push bc
	xor a
	ld [wSpriteFlipped], a
	ld a, b
	call UncompressSpriteFromDE
	ld de, wOverworldMap
	ld a, $77
	ld c, a
	call LoadUncompressedSpriteData
	ld a, BANK("Sprite Buffers")
	call OpenSRAM
	ld de, sSpriteBuffer1
	ld hl, vFrontPic
	ld bc, 49 * 16
	call LbCopyVRAMSafe
	call CloseSRAM
	pop bc
	hlcoord 6, 5
	xor a
	ldh [hStartTileID], a
	predef_jump CopyUncompressedPicToTilemap

; Copies bc bytes from de to VRAM hl safely during HBlank/VBlank
LbCopyVRAMSafe:
.lp
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .lp
	ld a, [de]
	ld [hli], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .lp
	ret

LbDrawOakBack:
	ld de, ProfOakPicBack
	ld a, BANK(ProfOakPicBack)
	call UncompressSpriteFromDE
	predef ScaleSpriteByTwo
	ld de, vBackPic
	call InterlaceMergeSpriteBuffers
	hlcoord 2, 6
	ld a, $31
	ldh [hStartTileID], a
	predef_jump CopyUncompressedPicToTilemap

LbRefreshBars:
	call DelayFrame
LbApplyPal1:
	ldh a, [hOnCGB]
	and a
	ret z
	ld hl, .pal
	ld a, $88
	ldh [rBGPI], a
	ld b, 8
.lp
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .lp
	ld a, [hli]
	ldh [rBGPD], a
	dec b
	jr nz, .lp
	ret
.pal
	RGB 00, 00, 00
	RGB 10, 10, 10
	RGB 20, 20, 20
	RGB 31, 31, 31

LbSetupBars:
	hlcoord 0, 0
	ld bc, SCREEN_WIDTH * 4
	ld a, $7f
	call FillMemory
	hlcoord 0, 14
	ld bc, SCREEN_WIDTH * 4
	ld a, $7f
	call FillMemory
	ldh a, [hOnCGB]
	and a
	ret z
	call LbRefreshBars
	ld a, 1
	ldh [rVBK], a
	ld hl, vBGMap0
	ld bc, TILEMAP_WIDTH * 4
	call .fill1
	ld hl, vBGMap0 + TILEMAP_WIDTH * 14
	ld bc, TILEMAP_WIDTH * 4
	call .fill1
	xor a
	ldh [rVBK], a
	ret
.fill1
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .fill1
	ld a, 1
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, .fill1
	ret

LbResetCGB:
	ldh a, [hOnCGB]
	and a
	ret z
	ld a, 1
	ldh [rVBK], a
	ld hl, vBGMap0
	ld bc, TILEMAP_WIDTH * 18
.lp
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .lp
	xor a
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, .lp
	xor a
	ldh [rVBK], a
	ret

LbClearCenter:
	hlcoord 0, 4
	ld bc, SCREEN_WIDTH * 10
	ld a, $7f
	jp FillMemory

LbTop1:
	push de
	hlcoord 0, 1
	ld bc, SCREEN_WIDTH * 2
	ld a, $7f
	call FillMemory
	hlcoord 0, 15
	ld bc, SCREEN_WIDTH * 2
	ld a, $7f
	call FillMemory
	pop de
	hlcoord 1, 1
	jp PlaceString

LbTop2:
	hlcoord 1, 2
	jp PlaceString

LbBot1:
	hlcoord 1, 15
	jp PlaceString

LbBot1Wait:
	hlcoord 1, 15
	call PlaceString
	jr LbWait

LbBot2Wait:
	hlcoord 1, 16
	call PlaceString
LbWait:
	ld c, 135
.w
	call JoypadLowSensitivity
	ldh a, [hJoyPressed]
	and PAD_A | PAD_B
	ret nz
	call DelayFrame
	dec c
	jr nz, .w
	ret

LbOak1_T1:   db "   Hello there!@"
LbOak1_B1:   db "  Welcome to the@"
LbOak1_B2:   db "  world of #MON!@"
LbOak1_T3:   db " My name is OAK!@"
LbOak1_B3:   db "  People call me@"
LbOak1_B4:   db " the #MON PROF!@"
LbOak2_T1:   db "  This world is@"
LbOak2_T2:   db "  inhabited by@"
LbOak2_B1:   db "creatures called...@"
LbOak2_B2:   db "     #MON!@"
LbPets_T1:   db " For some people,@"
LbPets_B1:   db "   #MON are@"
LbPets_B2:   db "      pets.@"
LbFights_T1: db "   Others use@"
LbFights_B1: db "    them for@"
LbFights_B2: db "     fights.@"
LbMyself_T1: db "    Myself...@"
LbMyself_B1: db "  I study #MON@"
LbMyself_B2: db " as a profession.@"
LbAbout_T1:  db "   But... what@"
LbAbout_B1:  db "    about you?@"
LbKnow_T1:   db " But... you know@"
LbKnow_B1:   db "all that already!@"

SECTION "bank1 Cont", ROMX
