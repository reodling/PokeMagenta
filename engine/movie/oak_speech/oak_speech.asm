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
	call MovePicLeft
	ld hl, IntroducePlayerText
	call PrintText
	call ChoosePlayerName
	call GBFadeOutToWhite
	call ClearScreen
	call GetRivalIntroPic
	ld b, l
	ld c, $00
	call IntroDisplayPicCenteredOrUpperRight
	call FadeInIntroPic
	call PrintRivalIntroText
	call ChooseRivalName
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
	call PreviewSelectedCharacter
	ld hl, ChoosePlayerGenderText
	call PrintText
	hlcoord 1, 2
	lb bc, 8, 8
	call TextBoxBorder
	call UpdateSprites
	hlcoord 3, 4
	ld de, CharMenuText
	call PlaceString
	ld hl, wTopMenuItemY
	ld a, 4
	ld [hli], a
	ld a, 2
	ld [hli], a
	xor a
	ld [hli], a
	inc hl
	ld a, 3
	ld [hli], a
	ld a, PAD_A | PAD_UP | PAD_DOWN
	ld [hli], a
	xor a
	ld [hl], a
.menuLoop
	call HandleMenuInput
	and PAD_A
	jr nz, .confirmed
	ld a, [wCurrentMenuItem]
	ld hl, wPlayerGender
	cp [hl]
	jr z, .menuLoop
	ld [hl], a
	call PreviewSelectedCharacter
	jr .menuLoop
.confirmed
	call ClearScreen
	call Delay3
	call GetPlayerFrontPic
	ld b, l
	ld c, 0
	jp IntroDisplayPicCenteredOrUpperRight

PreviewSelectedCharacter:
	ld a, [wPlayerGender]
	ld c, a
	ld b, 0
	ld hl, .CharacterPalettes
	add hl, bc
	ld a, [hl]
	ld [wBackgroundPalette], a
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call GBPalNormal
	hlcoord 12, 4
	lb bc, 7, 7
	call ClearScreenArea
	call GetPlayerFrontPic
	ld b, l
	ld c, 0
	jp IntroDisplayPicCenteredOrUpperRight

.CharacterPalettes:
	db BG_PALETTE_RED, BG_PALETTE_GREEN, BG_PALETTE_YELLOW, BG_PALETTE_CYAN

CharMenuText:
	db "RED"
	next "GREEN"
	next "YELLOW"
	next "CYAN@"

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
