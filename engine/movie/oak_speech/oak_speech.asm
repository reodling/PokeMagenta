BootOakSpeech::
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
	jr OakSpeech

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
	; Normal new games show the full Oak introduction before gender selection.
	ld de, ProfOakPic
	lb bc, BANK(ProfOakPic), $00
	call IntroDisplayPicCenteredOrUpperRight
	call FadeInIntroPic
	ld hl, OakSpeechText1
	call PrintText
	call GBFadeOutToWhite
	call ClearScreen
	ld a, SFX_BALL_POOF
	call PlaySound
	ld a, NIDORAN_M
	ld [wCurSpecies], a
	ld [wCurPartySpecies], a
	call GetMonHeader
	ld b, SET_PAL_POKEMON_WHOLE_SCREEN
	call RunPaletteCommand
	hlcoord 6, 4
	call LoadFlippedFrontSpriteByMonIndex
	call MovePicLeft
	ld hl, OakSpeechText2
	call PrintText
	ld a, NIDORAN_M
	call PlayCry
	call OakDemoPetsAndFights
	call GBFadeOutToWhite
	call ClearScreen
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
	ld hl, ChoosePlayerGenderText
	call PrintText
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
	jr nc, .doneLoad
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
	ld de, sSpriteBuffer2
	call InterlaceMergeSpriteBuffers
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
	ld bc, 28 * 16
	call CopyData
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
	jr .loop
.doneLoad
	xor a
	ld [wPlayerGender], a
	ld [wNumHoFTeams], a
	call UpdateProtagonistHighlight
	jp GBPalNormal

.VramOffsets:
	dw vFrontPic + 0 * 28 * 16, vFrontPic + 1 * 28 * 16, vFrontPic + 2 * 28 * 16, vFrontPic + 3 * 28 * 16
.ScreenCoords:
	dwcoord 2, 4
	dwcoord 6, 4
	dwcoord 10, 4
	dwcoord 14, 4

FindFirstNonBlankColumn:
	ld hl, sSpriteBuffer2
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
.ActivePalPtrs:
	dw .PalRed, .PalGreen, .PalYellow, .PalCyan
.PalRed:
	RGB 31, 31, 31
	RGB 31, 18, 12
	RGB 27, 05, 05
	RGB 04, 04, 06
.PalGreen:
	RGB 31, 31, 31
	RGB 31, 22, 16
	RGB 06, 23, 09
	RGB 03, 07, 04
.PalYellow:
	RGB 31, 31, 31
	RGB 31, 24, 15
	RGB 31, 24, 03
	RGB 07, 05, 02
.PalCyan:
	RGB 31, 31, 31
	RGB 28, 22, 16
	RGB 04, 22, 29
	RGB 02, 05, 09
.SilhouettePal:
	RGB 31, 31, 31
	RGB 03, 03, 03
	RGB 01, 01, 01
	RGB 00, 00, 00

LoadSilhouetteCGBPalette:
	ld de, UpdateProtagonistHighlight.SilhouettePal
WriteCGBBGPalette8Bytes:
	add a
	add a
	add a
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
	ld bc, vFrontPic + 0 * 35 * 16
	call Load5x7FrontPicToVRAM
	hlcoord 2, 4
	xor a
	ld [wNamedObjectIndex], a
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld de, Rival1Pic
	ld a, BANK(Rival1Pic)
	ld bc, vFrontPic + 1 * 35 * 16
	call Load5x7FrontPicToVRAM
	hlcoord 8, 4
	ld a, 35
	ld [wNamedObjectIndex], a
	ld a, 1
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld de, TracePic
	ld a, BANK(TracePic)
	ld bc, vFrontPic + 2 * 35 * 16
	call Load5x7FrontPicToVRAM
	hlcoord 14, 4
	ld a, 70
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
	ld de, sSpriteBuffer2
	call InterlaceMergeSpriteBuffers
	pop de
	ld hl, sSpriteBuffer2 + 7 * 16
	ld bc, 35 * 16
	jp CopyData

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
	ld bc, vFrontPic + 0 * 35 * 16
	call LoadMon5x7ToVRAM
	hlcoord 2, 3
	xor a
	ld [wNamedObjectIndex], a
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld a, CHARMANDER
	ld bc, vFrontPic + 1 * 35 * 16
	call LoadMon5x7ToVRAM
	hlcoord 8, 3
	ld a, 35
	ld [wNamedObjectIndex], a
	ld a, 1
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld a, SQUIRTLE
	ld bc, vFrontPic + 2 * 35 * 16
	call LoadMon5x7ToVRAM
	hlcoord 14, 3
	ld a, 70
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
	ld bc, vFrontPic + 0 * 35 * 16
	call LoadMon5x7ToVRAM
	hlcoord 4, 3
	xor a
	ld [wNamedObjectIndex], a
	ld [wMiscFlags], a
	call Blit5x7Portrait
	ld a, CLEFAIRY
	ld bc, vFrontPic + 1 * 35 * 16
	call LoadMon5x7ToVRAM
	hlcoord 11, 3
	ld a, 35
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
	ld de, vFrontPic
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

OakDemoPetsAndFights:
	call GBFadeOutToWhite
	call ClearScreen
	xor a
	ld [wUpdateSpritesEnabled], a
	farcall PlayYellowPetsSegment
	ld a, BANK(Music_Routes2)
	ld c, a
	ld a, MUSIC_ROUTES2
	call PlayMusic
	call ClearScreen
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	ldh [hAutoBGTransferEnabled], a
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call GBPalNormal
	ld hl, OakSpeechTextPets
	call PrintText
	call GBFadeOutToWhite
	call ClearScreen
	xor a
	ld [wUpdateSpritesEnabled], a
	farcall PlayYellowIntroScene
	ld a, BANK(Music_Routes2)
	ld c, a
	ld a, MUSIC_ROUTES2
	call PlayMusic
	call ClearScreen
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	ldh [hAutoBGTransferEnabled], a
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call GBPalNormal
	ld hl, OakSpeechTextFights
	call PrintText
	call GBFadeOutToWhite
	call ClearScreen
	ld de, ProfOakPic
	lb bc, BANK(ProfOakPic), $00
	call IntroDisplayPicCenteredOrUpperRight
	call FadeInIntroPic
	ld hl, OakSpeechTextMyself
	jp PrintText

OakSpeechTextPets:
text_far _OakSpeechText2Pets
text_end

OakSpeechTextFights:
text_far _OakSpeechText2Fights
text_end

OakSpeechTextMyself:
text_far _OakSpeechText2Myself
text_end
