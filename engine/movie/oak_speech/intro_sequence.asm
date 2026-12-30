
PlayIntro::
	ret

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
	call DisableLCD
	ld hl, vChars2
	ld bc, $10
	xor a
	call FillMemory
	ld hl, vBGMap0
	ld bc, $800
	ld a, $7f
	call FillMemory
	call EnableLCD
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	xor a
	ldh [hAutoBGTransferDest], a
	ld a, HIGH(vBGMap0)
	ldh [hAutoBGTransferDest + 1], a
	call ClearScreen
	call LoadFontTilePatterns
	ld a, $90
	ldh [hWY], a
	ldh [rWY], a
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	call Delay3
	farcall BootCheckSave
	xor a
	ldh [hAutoBGTransferDest], a
	ld a, HIGH(vBGMap0)
	ldh [hAutoBGTransferDest + 1], a
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call LoadFontTilePatterns
	xor a
	ldh [hLCDCPointer], a
	ld [wLastBGP], a
	ld b, SET_PAL_BATTLE_BLACK
	call RunPaletteCommand
	ld a, %11111111
	ldh [rBGP], a
	call UpdateCGBPal_BGP
	ld a, 1
	ld [wUnusedFlag], a
	jp OakSpeech

PrepareOakSpeech:
	ld a, [wSaveFileStatus]
	push af
	ld a, [wLetterPrintingDelayFlags]
	push af
	ld a, [wOptions]
	push af
	ld a, [wBackgroundPalette]
	push af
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
	pop af
	ld [wSaveFileStatus], a
	ld a, [wOptionsInitialized]
	and a
	call z, InitOptions
	ld hl, DebugNewGamePlayerName
	ld de, wPlayerName
	ld bc, NAME_LENGTH
	call CopyData
	ld hl, DebugNewGameRivalName
	ld de, wRivalName
	ld bc, NAME_LENGTH
	call CopyData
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
	ld a, BG_PALETTE_BROWNMON
	ld [wBackgroundPalette], a
	predef InitPlayerData2
	xor a
	ldh [hTileAnimations], a
	ld a, [wStatusFlags6]
	bit BIT_DEBUG_MODE, a
	jr nz, .skipSpeech
	farcall OakIntroCutscene
	xor a
	ld [wUnusedFlag], a
	call ChoosePlayerGender
	call GBFadeOutToWhite
	call ClearScreen
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call GetPlayerFrontPic
	ld b, l
	ld c, 2
	call IntroDisplayPicCenteredOrUpperRight
	call GBFadeInFromWhite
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
	and a
	jr nz, .next
	ld hl, OakSpeechText3
	call PrintText
.next
	ldh a, [hLoadedROMBank]
	push af
	ld a, SFX_SHRINK
	call PlaySound
	pop af
	call BankswitchCommon
	ld c, 4
	call DelayFrames
	call GetPlayerOverworldSprite
	ld b, l
	ld hl, vSprites
	ld c, $0C
	call CopyVideoData
	ld a, $ff
	ld [wLastBGP], a
	call UpdateCGBPal_BGP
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
	call BankswitchCommon
	ld c, 20
	call DelayFrames
	hlcoord 6, 5
	lb bc, 7, 7
	call ClearScreenArea
	call LoadTextBoxTilePatterns
	ld c, 50
	call DelayFrames
	call GBFadeOutToWhite
	call ClearScreen
	call DelayFrame
	xor a
	ld [wMiscFlags], a
	ld [wFontLoaded], a
	call DelayFrame
	xor a
	ld [wMiscFlags], a
	ld [wFontLoaded], a
	ld a, REDS_HOUSE_2F
	ld [wDestinationMap], a
	call PrepareForSpecialWarp
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	farjp SpecialEnterMap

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
	ld de, Blue1Pic
	ld l, BANK(Blue1Pic)
	ret
.daisy
	ld de, Daisy1Pic
	ld l, BANK(Daisy1Pic)
	ret
.trace
	ld de, Trace1Pic
	ld l, BANK(Trace1Pic)
	ret

GetPlayerFrontPic::
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .green
	cp PLAYER_YELLOW
	jr z, .yellow
	cp PLAYER_CYAN
	jr z, .cyan
	ld de, RedPlayerPicFront
	ld l, BANK(RedPlayerPicFront)
	ret
.green
	ld de, GreenPlayerPicFront
	ld l, BANK(GreenPlayerPicFront)
	ret
.yellow
	ld de, YellowPlayerPicFront
	ld l, BANK(YellowPlayerPicFront)
	ret
.cyan
	ld de, CyanPlayerPicFront
	ld l, BANK(CyanPlayerPicFront)
	ret

GetPlayerBackPic::
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .green
	cp PLAYER_YELLOW
	jr z, .yellow
	cp PLAYER_CYAN
	jr z, .cyan
	ld de, YellowPlayerPicBack
	ld l, BANK(YellowPlayerPicBack)
	ret
.green
	ld de, GreenPlayerPicBack
	ld l, BANK(GreenPlayerPicBack)
	ret
.yellow
	ld de, YellowPlayerPicBack
	ld l, BANK(YellowPlayerPicBack)
	ret
.cyan
	ld de, CyanPlayerPicBack
	ld l, BANK(CyanPlayerPicBack)
	ret

GetPlayerOverworldSprite::
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .green
	cp PLAYER_YELLOW
	jr z, .yellow
	cp PLAYER_CYAN
	jr z, .cyan
	ld de, YellowPlayerSprite
	ld l, BANK(YellowPlayerSprite)
	ret
.green
	ld de, GreenSprite
	ld l, BANK(GreenSprite)
	ret
.yellow
	ld de, YellowPlayerSprite
	ld l, BANK(YellowPlayerSprite)
	ret
.cyan
	ld de, CyanPlayerSprite
	ld l, BANK(CyanPlayerSprite)
	ret

GetPlayerBikeSprite::
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .green
	cp PLAYER_YELLOW
	jr z, .yellow
	cp PLAYER_CYAN
	jr z, .cyan
	ld de, YellowPlayerBikeSprite
	ld l, BANK(YellowPlayerBikeSprite)
	ret
.green
	ld de, GreenBikeSprite
	ld l, BANK(GreenBikeSprite)
	ret
.yellow
	ld de, YellowPlayerBikeSprite
	ld l, BANK(YellowPlayerBikeSprite)
	ret
.cyan
	ld de, CyanPlayerBikeSprite
	ld l, BANK(CyanPlayerBikeSprite)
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
	call ClearSprites
	ld a, [wPlayerGender]
	ld c, a
	ld b, 0
	ld hl, UpdateProtagonistHighlight.GenderBgPals
	add hl, bc
	ld a, [hl]
	ld [wBackgroundPalette], a
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call GBPalNormal
	ld a, SFX_PRESS_AB
	call PlaySound
	call ResetOakSpeechOnCGBAttributes
	jp ClearScreen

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
	ld bc, 7 * 16
	call CopyData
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
	ld b, a
	add a
	add a
	add a
	sub b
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
	dw vFrontPic + 0 * 28 * 16, vFrontPic + 1 * 28 * 16
	dw vFrontPic + 2 * 28 * 16, vFrontPic + 3 * 28 * 16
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
	ld b, 7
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
	ld b, 7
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
	ld a, [wPlayerGender]
	swap a
	add a
	add 36
	ld hl, wShadowOAMSprite00
	ld [hl], 40
	inc hl
	ld [hli], a
	ld a, '▼'
	ld [hli], a
	xor a
	ld [hl], a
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

.GenderBgPals:
	db BG_PALETTE_RED, BG_PALETTE_GREEN, BG_PALETTE_YELLOW, BG_PALETTE_CYAN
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
	ld de, Blue1Pic
	ld a, BANK(Blue1Pic)
	ld bc, vFrontPic + 0 * 35 * 16
	call Load5x7FrontPicToVRAM
	hlcoord 2, 3
	xor a
	ld [wNamedObjectIndex], a
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld de, Daisy1Pic
	ld a, BANK(Daisy1Pic)
	ld bc, vFrontPic + 1 * 35 * 16
	call Load5x7FrontPicToVRAM
	hlcoord 8, 3
	ld a, 35
	ld [wNamedObjectIndex], a
	ld a, 1
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld de, Trace1Pic
	ld a, BANK(Trace1Pic)
	ld bc, vFrontPic + 2 * 35 * 16
	call Load5x7FrontPicToVRAM
	hlcoord 14, 3
	ld a, 70
	ld [wNamedObjectIndex], a
	ld a, 2
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld a, [wBackgroundPalette]
	push af
	ld a, BG_PALETTE_BROWNMON
	ld [wBackgroundPalette], a
	call FadeInIntroPic
	call SetAllProtagonistsMonochrome
	call LightUpMatchingRival
	pop af
	ld [wBackgroundPalette], a
	ret

LightUpMatchingRival:
	ldh a, [hOnCGB]
	and a
	ret z
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .litDaisy
	cp PLAYER_YELLOW
	jr z, .litTrace
	cp PLAYER_CYAN
	jr z, .litTrace
	ld de, LightUpSingleRivalPal0.PalBlue
	xor a
	jp WriteCGBBGPalette8Bytes
.litDaisy
	ld de, LightUpSingleRivalPal0.PalDaisy
	ld a, 1
	jp WriteCGBBGPalette8Bytes
.litTrace
	ld de, LightUpSingleRivalPal0.PalTrace
	ld a, 2
	jp WriteCGBBGPalette8Bytes

LightUpSingleRivalPal0:
	ldh a, [hOnCGB]
	and a
	ret z
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .litDaisy
	cp PLAYER_YELLOW
	jr z, .litTrace
	cp PLAYER_CYAN
	jr z, .litTrace
	ld de, LightUpSingleRivalPal0.PalBlue
	jr .apply
.litDaisy
	ld de, LightUpSingleRivalPal0.PalDaisy
	jr .apply
.litTrace
	ld de, LightUpSingleRivalPal0.PalTrace
.apply
	xor a
	jp WriteCGBBGPalette8Bytes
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
	ld hl, sSpriteBuffer1 + 7 * 16
	ld c, 5
.copyCol5
	push bc
	ld bc, 7 * 16
	call CopyData
	pop bc
	dec c
	jr nz, .copyCol5
	call CloseSRAM
	jp EnableLCD

ChooseStarterOrPartnerMode:
	call ClearScreen
	call ResetOakSpeechOnCGBAttributes
	hlcoord 1, 4
	ld b, 8
	ld c, 17
	call TextBoxBorder
	hlcoord 3, 6
	ld de, JourneyStyleOptionsText
	call PlaceString
	xor a
	ld [wCurrentMenuItem], a
	call DrawJourneyStyleCursor
	call GBFadeInFromWhite
	ld hl, ChooseJourneyStyleText
	call PrintText
.loop
	call JoypadLowSensitivity
	ldh a, [hJoyPressed]
	bit B_PAD_A, a
	jr nz, .done
	bit B_PAD_UP, a
	jr nz, .up
	bit B_PAD_DOWN, a
	jr nz, .down
	call DelayFrame
	jr .loop
.up
	ld a, [wCurrentMenuItem]
	and a
	jr z, .wrapDown
	dec a
	jr .moved
.wrapDown
	ld a, 1
	jr .moved
.down
	ld a, [wCurrentMenuItem]
	cp 1
	jr z, .wrapUp
	inc a
	jr .moved
.wrapUp
	xor a
.moved
	ld [wCurrentMenuItem], a
	ld a, SFX_PRESS_AB
	call PlaySound
	call DrawJourneyStyleCursor
	jr .loop
.done
	ld a, SFX_PRESS_AB
	call PlaySound
	ld a, [wCurrentMenuItem]
	and a
	jr z, .classicStarters
	; Partner mode chosen -> secondary step to choose specific partner
	call GBFadeOutToWhite
	call ChooseSpecificPartner
	ret

.classicStarters
	SetEvent EVENT_STANDARD_STARTER_MODE
	ld a, BULBASAUR
	ld [wPlayerStarter], a
	jp ClearScreen

ChooseSpecificPartner:
	call ClearScreen
	call ResetOakSpeechOnCGBAttributes
	hlcoord 1, 2
	ld b, 10
	ld c, 17
	call TextBoxBorder
	hlcoord 3, 4
	ld de, PartnerMenuOptionsText
	call PlaceString
	xor a
	ld [wCurrentMenuItem], a
	call DrawPartnerMenuCursor
	call GBFadeInFromWhite
	ld hl, ChoosePartnerTypeText
	call PrintText
.partnerLoop
	call JoypadLowSensitivity
	ldh a, [hJoyPressed]
	bit B_PAD_A, a
	jr nz, .partnerDone
	bit B_PAD_UP, a
	jr nz, .partnerUp
	bit B_PAD_DOWN, a
	jr nz, .partnerDown
	call DelayFrame
	jr .partnerLoop
.partnerUp
	ld a, [wCurrentMenuItem]
	and a
	jr z, .partnerWrapDown
	dec a
	jr .partnerMoved
.partnerWrapDown
	ld a, 3
	jr .partnerMoved
.partnerDown
	ld a, [wCurrentMenuItem]
	cp 3
	jr z, .partnerWrapUp
	inc a
	jr .partnerMoved
.partnerWrapUp
	xor a
.partnerMoved
	ld [wCurrentMenuItem], a
	ld a, SFX_PRESS_AB
	call PlaySound
	call DrawPartnerMenuCursor
	jr .partnerLoop
.partnerDone
	ld a, SFX_PRESS_AB
	call PlaySound
	ResetEvent EVENT_STANDARD_STARTER_MODE
	ld a, [wCurrentMenuItem]
	and a
	jr z, .storePikachu
	cp 1
	jr z, .storeClefairy
	cp 2
	jr z, .storeEevee
	; Random partner
.rerollPartner
	call Random
	and $3
	cp 3
	jr z, .rerollPartner
	ld hl, RandomPartnerPool
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]
	jr .storePartnerFinal
.storePikachu
	ld a, PIKACHU
	jr .storePartnerFinal
.storeClefairy
	ld a, CLEFAIRY
	jr .storePartnerFinal
.storeEevee
	ld a, EEVEE
.storePartnerFinal
	ld [wPlayerStarter], a
	jp ClearScreen

DrawJourneyStyleCursor:
	hlcoord 2, 6
	ld bc, SCREEN_WIDTH * 2
	ld d, 2
.clearLoop
	ld [hl], ' '
	add hl, bc
	dec d
	jr nz, .clearLoop
	hlcoord 2, 6
	ld a, [wCurrentMenuItem]
	and a
	jr z, .place
.step
	add hl, bc
	dec a
	jr nz, .step
.place
	ld [hl], '▶'
	ret

DrawPartnerMenuCursor:
	hlcoord 2, 4
	ld bc, SCREEN_WIDTH * 2
	ld d, 4
.clearLoop
	ld [hl], ' '
	add hl, bc
	dec d
	jr nz, .clearLoop
	hlcoord 2, 4
	ld a, [wCurrentMenuItem]
	and a
	jr z, .place
.step
	add hl, bc
	dec a
	jr nz, .step
.place
	ld [hl], '▶'
	ret

RandomPartnerPool:
	db PIKACHU, CLEFAIRY, EEVEE

JourneyStyleOptionsText:
	db   "CLASSIC STARTERS"
	next "PARTNER POKEMON@"

PartnerMenuOptionsText:
	db   "PIKACHU"
	next "CLEFAIRY"
	next "EEVEE"
	next "RANDOM PARTNER@"

ChooseJourneyStyleText:
	text "OAK: How do you"
	line "wish to begin your"
	cont "journey?"
	prompt

ChoosePartnerTypeText:
	text "OAK: Which partner"
	line "shall we search"
	cont "for?"
	prompt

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
	ld a, BANK("Sprite Buffers")
	call OpenSRAM
	ld de, sSpriteBuffer1
	ld hl, vChars2
	ld bc, 49 * 16
.copyPic
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .copyPic
	ld a, [de]
	ld [hli], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .copyPic
	call CloseSRAM
	pop bc
	ld a, c
	cp 2
	hlcoord 12, 4
	jr z, .next
	and a
	hlcoord 15, 1
	jr nz, .next
	hlcoord 6, 4
.next
	xor a
	ldh [hStartTileID], a
	predef_jump CopyUncompressedPicToTilemap

ChoosePlayerName:
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .greenNames
	cp PLAYER_YELLOW
	jr z, .yellowNames
	cp PLAYER_CYAN
	jr z, .cyanNames
	ld de, DefaultNamesRed
	ld hl, DefaultNamesRedList
	jr .displayNames
.greenNames
	ld de, DefaultNamesGreen
	ld hl, DefaultNamesGreenList
	jr .displayNames
.yellowNames
	ld de, DefaultNamesYellow
	ld hl, DefaultNamesYellowList
	jr .displayNames
.cyanNames
	ld de, DefaultNamesCyan
	ld hl, DefaultNamesCyanList
.displayNames
	push hl
	call DisplayIntroNameTextBox
	pop hl
	ld a, [wCurrentMenuItem]
	and a
	jr z, .customName
	call GetDefaultName
	ld de, wPlayerName
	call OakSpeechSlidePicLeft
	jr .done
.customName
	ld hl, wPlayerName
	xor a
	ld [wNamingScreenType], a
	call DisplayNamingScreen
	ld a, [wStringBuffer]
	cp '@'
	jr z, .customName
	call ClearScreen
	call Delay3
	call GetPlayerFrontPic
	ld b, l
	ld c, 0
	call IntroDisplayPicCenteredOrUpperRight
.done
	ld hl, YourNameIsText
	jp PrintText

YourNameIsText:
	text_far _YourNameIsText
	text_end

ChooseRivalName:
	call GBFadeOutToWhite
	call ClearScreen
	call ResetOakSpeechOnCGBAttributes
	call GetRivalIntroPic
	ld b, l
	ld c, 2
	call IntroDisplayPicCenteredOrUpperRight
	call GBFadeInFromWhite
	call LightUpSingleRivalPal0
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .daisyRival
	cp PLAYER_YELLOW
	jr z, .traceCyanRival
	cp PLAYER_CYAN
	jr z, .traceYellowRival
	ld de, DefaultNamesRivalBlue
	ld hl, DefaultNamesRivalBlueList
	jr .showRivalNames
.daisyRival
	ld de, DefaultNamesRivalMagenta
	ld hl, DefaultNamesRivalMagentaList
	jr .showRivalNames
.traceCyanRival
	ld de, DefaultNamesRivalCyan
	ld hl, DefaultNamesRivalCyanList
	jr .showRivalNames
.traceYellowRival
	ld de, DefaultNamesRivalYellow
	ld hl, DefaultNamesRivalYellowList
.showRivalNames
	push hl
	call DisplayIntroNameTextBox
	pop hl
	ld a, [wCurrentMenuItem]
	and a
	jr z, .customName
	call GetDefaultName
	ld de, wRivalName
	call OakSpeechSlidePicLeft
	jr .done
.customName
	ld hl, wRivalName
	ld a, NAME_RIVAL_SCREEN
	ld [wNamingScreenType], a
	call DisplayNamingScreen
	ld a, [wStringBuffer]
	cp '@'
	jr z, .customName
	call ClearScreen
	call Delay3
	call GetRivalIntroPic
	ld b, l
	ld c, 0
	call IntroDisplayPicCenteredOrUpperRight
.done
	ld hl, HisNameIsText
	jp PrintText

HisNameIsText:
	text_far _HisNameIsText
	text_end

OakSpeechSlidePicLeft:
	push de
	hlcoord 0, 0
	lb bc, 12, 11
	call ClearScreenArea
	ld c, 10
	call DelayFrames
	pop de
	ld hl, wNameBuffer
	ld bc, NAME_LENGTH
	call CopyData
	call Delay3
	hlcoord 12, 4
	lb de, 6, 6 * SCREEN_WIDTH + 5
	ld a, $ff
	jr OakSpeechSlidePicCommon

OakSpeechSlidePicRight:
	hlcoord 5, 4
	lb de, 6, 6 * SCREEN_WIDTH + 5
	xor a

OakSpeechSlidePicCommon:
	push hl
	push de
	push bc
	ldh [hSlideDirection], a
	ld a, d
	ldh [hSlideAmount], a
	ld a, e
	ldh [hSlidingRegionSize], a
	ld c, a
	ldh a, [hSlideDirection]
	and a
	jr nz, .next
	ld d, 0
	add hl, de
.next
	ld d, h
	ld e, l
.loop
	xor a
	ldh [hAutoBGTransferEnabled], a
	ldh [hAutoBGTransferPortion], a
	ldh a, [hSlideDirection]
	and a
	jr nz, .slideLeft
	ld a, [hli]
	ld [hld], a
	dec hl
	jr .next2
.slideLeft
	ld a, [hld]
	ld [hli], a
	inc hl
.next2
	dec c
	jr nz, .loop
	ldh a, [hSlideDirection]
	and a
	jr z, .next3
	dec hl
	xor a
	ld [hl], a
.next3
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	ldh a, [hSlidingRegionSize]
	ld c, a
	ld h, d
	ld l, e
	ldh a, [hSlideDirection]
	and a
	jr nz, .slideLeft2
	inc hl
	jr .next4
.slideLeft2
	dec hl
.next4
	ld d, h
	ld e, l
	ldh a, [hSlideAmount]
	dec a
	ldh [hSlideAmount], a
	jr nz, .loop
	pop bc
	pop de
	pop hl
	ret

DisplayIntroNameTextBox:
	push de
	hlcoord 0, 0
	lb bc, 10, 9
	call TextBoxBorder
	hlcoord 3, 0
	ld de, .namestring
	call PlaceString
	pop de
	hlcoord 2, 2
	call PlaceString
	call UpdateSprites
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	inc a
	ld [wTopMenuItemX], a
	ld [wMenuWatchedKeys], a
	inc a
	ld [wTopMenuItemY], a
	inc a
	ld [wMaxMenuItem], a
	jp HandleMenuInput

.namestring
	db "NAME@"

INCLUDE "data/player/names.asm"

GetDefaultName:
	ld b, a
	ld c, 0
.loop
	ld d, h
	ld e, l
.innerLoop
	ld a, [hli]
	cp '@'
	jr nz, .innerLoop
	ld a, b
	cp c
	jr z, .foundName
	inc c
	jr .loop
.foundName
	ld h, d
	ld l, e
	ld de, wNameBuffer
	ld bc, NAME_BUFFER_LENGTH
	jp CopyData

INCLUDE "data/player/names_list.asm"
SECTION "Oak Speech Cutscene", ROMX

OakKnowAlreadyCutscene::
	ld hl, rLCDC
	res B_LCDC_BG_MAP, [hl]
	call ClearScreen
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call StopAllMusic
	ld a, BANK(Music_Routes2)
	ld c, a
	ld a, MUSIC_ROUTES2
	call PlayMusic
	call LbSetupBars
	ld de, ProfOakPic
	lb bc, BANK(ProfOakPic), $00
	call LbDisplayPic
	call GBFadeInFromBlack
	call LbRefreshBars
	ld de, LbKnow_T1
	call LbTop1
	ld de, LbKnow_B1
	call LbBot1Wait
OakIntroSkipToTitle::
	call GBFadeOutToWhite
	call LbResetCGB
	call ClearScreen
	farjp PrepareTitleScreen

OakIntroCutscene::
	call ClearScreen
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call LbSetupBars
	ld de, ProfOakPic
	lb bc, BANK(ProfOakPic), $00
	call LbDisplayPic
	call GBFadeInFromBlack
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
	ld a, SFX_DAMAGE_3
	call PlaySound
	call LbFlashLeft
	call WaitForSoundToFinish
	ld c, 15
	call DelayFrames
	ld a, NIDORINO
	call PlayCry
	call WaitForSoundToFinish
	ld a, SFX_DAMAGE_3
	call PlaySound
	call LbFlashRight
	call WaitForSoundToFinish
	ld c, 25
	call DelayFrames
	call LbClearCenter
	xor a
	ld [wCurPartySpecies], a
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
	ld a, [wSaveFileStatus]
	cp 2
	jr z, .knowAllThatAlready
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
.knowAllThatAlready
	ld de, LbKnow_T1
	call LbTop1
	ld de, LbKnow_B1
	call LbBot1Wait
	call GBFadeOutToWhite
	call LbResetCGB
	call ClearScreen
	ld hl, rLCDC
	res B_LCDC_BG_MAP, [hl]
	farjp PrepareTitleScreen

LbThrowAndCatchAnim:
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
	ld b, a
	ld a, [hli]
	ld c, a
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
	hlcoord 11, 4
	ld de, wOverworldMap
	lb bc, 7, 7
.saveRow
	push bc
	push hl
.saveCol
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .saveCol
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .saveRow
	ld b, 3
.lp
	push bc
	hlcoord 11, 4
	lb bc, 7, 7
	call ClearScreenArea
	ld c, 3
	call DelayFrames
	hlcoord 11, 4
	ld de, wOverworldMap
	lb bc, 7, 7
.restRow
	push bc
	push hl
.restCol
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .restCol
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .restRow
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
	call LbApplyPal1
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
	and PAD_A | PAD_B | PAD_START
	jr nz, .pressed
	call DelayFrame
	dec c
	jr nz, .w
	ret
.pressed
	ld a, [wSaveFileStatus]
	cp 2
	ret nz
	pop af
	jp OakIntroSkipToTitle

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

SECTION "Intro Shooting Star", ROMX, BANK[$10]

PlayShootingStar::
	ld b, SET_PAL_BATTLE_BLACK
	call RunPaletteCommand
	farcall LoadCopyrightAndTextBoxTiles
	ldpal a, SHADE_BLACK, SHADE_DARK, SHADE_LIGHT, SHADE_WHITE
	ldh [rBGP], a
	call UpdateCGBPal_BGP
	ld c, 180
	call DelayFrames
	call ClearScreen
	ld b, SET_PAL_GAME_FREAK_INTRO
	call RunPaletteCommand
	call DisableLCD
	xor a
	ld [wCurOpponent], a
	call IntroDrawBlackBars
	call LoadIntroGraphics
	call EnableLCD
	ld hl, rLCDC
	res B_LCDC_WINDOW, [hl]
	set B_LCDC_BG_MAP, [hl]
	ld c, 64
	call DelayFrames
	farcall AnimateShootingStar
	push af
	pop af
	jr c, .next
	ld c, 40
	call DelayFrames
.next
	ld a, BANK(Music_WildBattle)
	ld [wAudioROMBank], a
	ld [wAudioSavedROMBank], a
	ld a, MUSIC_WILD_BATTLE
	ld [wNewSoundID], a
	call PlaySound
	call IntroClearMiddleOfScreen
	call ClearSprites
	jp Delay3

LoadIntroGraphics:
	ld hl, GameFreakIntro
	ld de, vChars2
	ld bc, GameFreakIntroEnd - GameFreakIntro
	ld a, BANK(GameFreakIntro)
	call FarCopyData
	ld hl, GameFreakIntro
	ld de, vChars1
	ld bc, GameFreakIntroEnd - GameFreakIntro
	ld a, BANK(GameFreakIntro)
	call FarCopyData
	ld hl, vChars2 + $7f0
	ld bc, $10
	ld a, $ff
	jp FillMemory

IntroDrawBlackBars:
	call IntroClearScreen
	hlcoord 0, 0
	ld c, SCREEN_WIDTH * 4
	call IntroPlaceBlackTiles
	hlcoord 0, 14
	ld c, SCREEN_WIDTH * 4
	call IntroPlaceBlackTiles
	ld hl, vBGMap1
	ld c, TILEMAP_WIDTH * 4
	call IntroPlaceBlackTiles
	hlbgcoord 0, 14, vBGMap1
	ld c, TILEMAP_WIDTH * 4
	jp IntroPlaceBlackTiles

IntroClearScreen:
	ld hl, vBGMap1
	ld bc, TILEMAP_WIDTH * SCREEN_HEIGHT
	jr IntroClearCommon

IntroClearMiddleOfScreen:
	hlcoord 0, 4
	ld bc, SCREEN_WIDTH * 10

IntroClearCommon:
	ld [hl], $7f
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, IntroClearCommon
	ret

IntroPlaceBlackTiles:
	ld a, $7f
.loop
	ld [hli], a
	dec c
	jr nz, .loop
	ret

GameFreakIntro:
	INCBIN "gfx/splash/gamefreak_presents.2bpp"
	INCBIN "gfx/splash/gamefreak_logo.2bpp"
	ds TILE_SIZE, $00
GameFreakIntroEnd:

LoadShootingStarGraphics:
	ld a, $f9
	ldh [rOBP0], a
	ld a, $a4
	ldh [rOBP1], a
	call UpdateCGBPal_OBP0
	call UpdateCGBPal_OBP1
	ld de, MoveAnimationTiles1 tile 3
	ld hl, vChars1 tile $20
	lb bc, BANK(MoveAnimationTiles1), 1
	call CopyVideoData
	ld de, MoveAnimationTiles1 tile 19
	ld hl, vChars1 tile $21
	lb bc, BANK(MoveAnimationTiles1), 1
	call CopyVideoData
	ld de, FallingStar
	ld hl, vChars1 tile $22
	lb bc, BANK(FallingStar), (FallingStarEnd - FallingStar) / TILE_SIZE
	call CopyVideoData
	ld hl, GameFreakLogoOAMData
	ld de, wShadowOAMSprite24
	ld bc, GameFreakLogoOAMDataEnd - GameFreakLogoOAMData
	call CopyData
	ld hl, GameFreakShootingStarOAMData
	ld de, wShadowOAM
	ld bc, GameFreakShootingStarOAMDataEnd - GameFreakShootingStarOAMData
	jp CopyData

AnimateShootingStar:
	call LoadShootingStarGraphics
	ld a, SFX_SHOOTING_STAR
	call PlaySound
	ld hl, wShadowOAM
	lb bc, $a0, $4
.bigStarLoop
	push hl
	push bc
.bigStarInnerLoop
	ld a, [hl]
	add 4
	ld [hli], a
	ld a, [hl]
	add -4
	ld [hli], a
	inc hl
	inc hl
	dec c
	jr nz, .bigStarInnerLoop
	ld c, 1
	call CheckForUserInterruption
	pop bc
	pop hl
	ret c
	ld a, [hl]
	cp 80
	jr nz, .next
	jr .bigStarLoop
.next
	cp b
	jr nz, .bigStarLoop
	ld hl, wShadowOAMSprite00YCoord
	ld c, 4
	ld de, OBJ_SIZE
.clearOAMLoop
	ld [hl], SCREEN_HEIGHT_PX + OAM_Y_OFS
	add hl, de
	dec c
	jr nz, .clearOAMLoop
	ld b, 11
.flashLogoLoop
	ld hl, rOBP0
	rrc [hl]
	rrc [hl]
	call UpdateCGBPal_OBP0
	ld c, 6
	call CheckForUserInterruption
	ret c
	dec b
	jr nz, .flashLogoLoop
	ld de, wShadowOAM
	ld a, 24
.initSmallStarsOAMLoop
	push af
	ld hl, SmallStarsOAM
	ld bc, SmallStarsOAMEnd - SmallStarsOAM
	call CopyData
	pop af
	dec a
	jr nz, .initSmallStarsOAMLoop
	xor a
	ld [wMoveDownSmallStarsOAMCount], a
	ld hl, SmallStarsWaveCoordsPointerTable
	ld c, 6
.smallStarsLoop
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	push bc
	push hl
	ld hl, wShadowOAMSprite20
	ld c, 4
.smallStarsInnerLoop
	ld a, [de]
	cp -1
	jr z, .next2
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	inc de
	inc hl
	push bc
	ld a, [de]
	ld b, a
	ld a, [hl]
	and $f0
	or b
	ld [hl], a
	inc de
	pop bc
	inc hl
	dec c
	jr nz, .smallStarsInnerLoop
	ld a, [wMoveDownSmallStarsOAMCount]
	cp 24
	jr z, .next2
	add 6
	ld [wMoveDownSmallStarsOAMCount], a
.next2
	call MoveDownSmallStars
	push af
	ld hl, wShadowOAMSprite04
	ld de, wShadowOAM
	ld bc, OBJ_SIZE * 20
	call CopyData
	pop af
	pop hl
	pop bc
	ret c
	dec c
	jr nz, .smallStarsLoop
	and a
	ret

SmallStarsOAM:
	dbsprite  0,  0,  0,  0, $A2, OAM_PRIO | OAM_PAL1
SmallStarsOAMEnd:

SmallStarsWaveCoordsPointerTable:
	dw SmallStarsWave1Coords
	dw SmallStarsWave2Coords
	dw SmallStarsWave3Coords
	dw SmallStarsWave4Coords
	dw SmallStarsEmptyWave
	dw SmallStarsEmptyWave

SmallStarsWave1Coords:
	db $68, $30
	db $05, $68
	db $40, $05
	db $68, $58
	db $04, $68
	db $78, $07
SmallStarsWave2Coords:
	db $68, $38
	db $05, $68
	db $48, $06
	db $68, $60
	db $04, $68
	db $70, $07
SmallStarsWave3Coords:
	db $68, $34
	db $05, $68
	db $4c, $06
	db $68, $54
	db $06, $68
	db $64, $07
SmallStarsWave4Coords:
	db $68, $3c
	db $05, $68
	db $5c, $04
	db $68, $6c
	db $07, $68
	db $74, $07
SmallStarsEmptyWave:
	db -1

MoveDownSmallStars:
	ld b, 8
.loop
	ld hl, wShadowOAMSprite23
	ld a, [wMoveDownSmallStarsOAMCount]
	ld de, -4
	ld c, a
.innerLoop
	inc [hl]
	add hl, de
	dec c
	jr nz, .innerLoop
	ldh a, [rOBP1]
	xor %10100000
	ldh [rOBP1], a
	call UpdateCGBPal_OBP1
	ld c, 3
	call CheckForUserInterruption
	ret c
	dec b
	jr nz, .loop
	ret

GameFreakLogoOAMData:
	dbsprite 10,  9,  0,  0, $8d, 0
	dbsprite 11,  9,  0,  0, $8e, 0
	dbsprite 10, 10,  0,  0, $8f, 0
	dbsprite 11, 10,  0,  0, $90, 0
	dbsprite 10, 11,  0,  0, $91, 0
	dbsprite 11, 11,  0,  0, $92, 0
	dbsprite  6, 12,  0,  0, $80, 0
	dbsprite  7, 12,  0,  0, $81, 0
	dbsprite  8, 12,  0,  0, $82, 0
	dbsprite  9, 12,  0,  0, $83, 0
	dbsprite 10, 12,  0,  0, $93, 0
	dbsprite 11, 12,  0,  0, $84, 0
	dbsprite 12, 12,  0,  0, $85, 0
	dbsprite 13, 12,  0,  0, $83, 0
	dbsprite 14, 12,  0,  0, $81, 0
	dbsprite 15, 12,  0,  0, $86, 0
GameFreakLogoOAMDataEnd:

GameFreakShootingStarOAMData:
	dbsprite 20,  0,  0,  0, $a0, OAM_PAL1 | OAM_HIGH_PALS
	dbsprite 21,  0,  0,  0, $a0, OAM_PAL1 | OAM_HIGH_PALS | OAM_XFLIP
	dbsprite 20,  1,  0,  0, $a1, OAM_PAL1 | OAM_HIGH_PALS
	dbsprite 21,  1,  0,  0, $a1, OAM_PAL1 | OAM_HIGH_PALS | OAM_XFLIP
GameFreakShootingStarOAMDataEnd:

FallingStar:
	INCBIN "gfx/splash/falling_star.2bpp"
FallingStarEnd:
