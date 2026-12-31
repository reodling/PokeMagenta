PrepareTitleScreen::
	ld hl, DebugNewGamePlayerName
	ld de, wPlayerName
	call CopyDebugName
	ld hl, DebugNewGameRivalName
	ld de, wRivalName
	call CopyDebugName
	xor a
	ldh [hWY], a
	ld [wLetterPrintingDelayFlags], a
	ld hl, wStatusFlags6
	ld [hli], a
	ASSERT wStatusFlags6 + 1 == wStatusFlags7
	ld [hli], a
	ASSERT wStatusFlags7 + 1 == wElite4Flags
	ld [hl], a
	ld a, BANK(Music_TitleScreen)
	ld [wAudioROMBank], a
	ld [wAudioSavedROMBank], a

DisplayTitleScreen:
	call GBPalWhiteOut
	ld a, $1
	ldh [hAutoBGTransferEnabled], a
	xor a
	ldh [hTileAnimations], a
	ldh [hSCX], a
	ld a, $40
	ldh [hSCY], a
	ld a, $90
	ldh [hWY], a
	call ClearScreen
	callfar PrepareTitleTrainerGfx
	call DisableLCD
	call LoadFontTilePatterns
	callfar LoadYellowTitleScreenGFX
	ld hl, NintendoCopyrightLogoGraphics
	ld de, vChars2 tile $60
	ld bc, 5 tiles
	ld a, BANK(NintendoCopyrightLogoGraphics)
	call FarCopyData
	ld hl, NineTile
	ld de, vChars2 tile $6e
	ld bc, 1 tiles
	ld a, BANK(NineTile)
	call FarCopyData
	ld hl, GameFreakLogoGraphics
	ld de, vChars2 tile $65
	ld bc, 9 tiles
	ld a, BANK(GameFreakLogoGraphics)
	call FarCopyData
	ld hl, vBGMap0
	ld bc, (vBGMap1 tile $40) - vBGMap0
	ld a, ' '
	call FillMemory
	callfar TitleScreen_PlacePokemonLogo
	call FillSpriteBuffer0WithAA
	call .WriteCopyrightTiles
	call SaveScreenTilesToBuffer2
	call LoadScreenTilesFromBuffer2
	callfar TitleScreen_PlaceTrainer
	call EnableLCD

	ld a, [wTitleScreenNoSave]
	and a
	ld a, EEVEE
	jr nz, .loadTitleMon
	ld a, [wBackgroundPalette]
	cp NUM_BACKGROUND_PALETTES
	jr c, .validPalette
	xor a
.validPalette
	ld c, a
	ld b, 0
	ld hl, TitlePaletteMons
	add hl, bc
	ld a, [hl]
.loadTitleMon
	ld [wUnusedTitleMonSpecies], a
	call LoadTitleMonSprite
	call Delay3
	call SaveScreenTilesToBuffer1
	ld a, $90
	ldh [hWY], a
	ld a, HIGH(vBGMap0)
	call TitleScreenCopyTileMapToVRAM
	ld b, SET_PAL_TITLE_SCREEN
	call RunPaletteCommand
	call GBPalNormal
	call UpdateCGBPal_BGP
	call UpdateCGBPal_OBP0
	ld a, %11100100
	ldh [rOBP0], a
	call UpdateCGBPal_OBP0

; make pokemon logo bounce up and down
	ld bc, hSCY
	ld hl, .TitleScreenPokemonLogoYScrolls
.bouncePokemonLogoLoop
	ld a, [hli]
	and a
	jr z, .finishedBouncingPokemonLogo
	ld d, a
	cp -3
	jr nz, .skipPlayingSound
	ld a, SFX_INTRO_CRASH
	call PlaySound
.skipPlayingSound
	ld a, [hli]
	ld e, a
	call .ScrollTitleScreenPokemonLogo
	jr .bouncePokemonLogoLoop

.TitleScreenPokemonLogoYScrolls:
	db -4,16
	db 3,4
	db -3,4
	db 2,2
	db -2,2
	db 1,2
	db -1,2
	db 0

.ScrollTitleScreenPokemonLogo:
	call DelayFrame
	ld a, [bc]
	add d
	ld [bc], a
	dec e
	jr nz, .ScrollTitleScreenPokemonLogo
	ret

.WriteCopyrightTiles
	hlcoord 2, 17
	ld de, .tileScreenCopyrightTiles
.titleScreenCopyrightTilesLoop
	ld a, [de]
	inc de
	cp $ff
	ret z
	ld [hli], a
	jr .titleScreenCopyrightTilesLoop

.tileScreenCopyrightTiles
	db $60,$61,$62,$63,$61,$62,$6e,$65,$66,$67,$68,$69,$6a,$6b,$6c,$6d,$ff

.finishedBouncingPokemonLogo
	xor a
	ldh [hSCY], a
	call LoadScreenTilesFromBuffer1
	ld c, 36
	call DelayFrames
	ld a, SFX_INTRO_WHOOSH
	call PlaySound
	ld a, SCREEN_HEIGHT_PX
	ldh [hWY], a
	call Delay3
	ld a, [wUnusedTitleMonSpecies]
	call PlayCry
	call WaitForSoundToFinish
	call StopAllMusic
	ld a, MUSIC_TITLE_SCREEN
	ld [wNewSoundID], a
	call PlaySound
	xor a
	ld [wUnusedFlag], a

.awaitUserInterruptionLoop
	ld c, 200
	call CheckForUserInterruption
	jr c, .finishedWaiting
	xor a
	ldh [hAutoBGTransferEnabled], a
	call TitleScreenPickNewMon
	jr .awaitUserInterruptionLoop

.finishedWaiting
	ld a, [wUnusedTitleMonSpecies]
	call PlayCry
	call WaitForSoundToFinish
	call GBPalWhiteOutWithDelay3
	call ClearSprites
	ld hl, rLCDC
	res B_LCDC_OBJ_SIZE, [hl]
	xor a
	ldh [hWY], a
	inc a
	ldh [hAutoBGTransferEnabled], a
	call ClearScreen
	ld a, HIGH(vBGMap0)
	call TitleScreenCopyTileMapToVRAM
	ld a, HIGH(vBGMap1)
	call TitleScreenCopyTileMapToVRAM
	call Delay3
	call LoadGBPal
	ldh a, [hJoyHeld]
	ld b, a
	and PAD_UP | PAD_SELECT | PAD_B
	cp PAD_UP | PAD_SELECT | PAD_B
	jp z, .doClearSaveDialogue
IF DEF(_DEBUG)
	ld a, b
	bit B_PAD_SELECT, a
	jp z, MainMenu
	callfar DebugMenu
	jp hl
ELSE
	farjp MainMenu
ENDC

.doClearSaveDialogue
	farjp DoClearSaveDialogue

TitleScreenPickNewMon:
	ld d, 0
	call TitleScroll
	hlcoord 3, 9
	lb bc, 7, 7
	call ClearScreenArea
.loop
	call Random
	and $f
	ld c, a
	ld b, 0
	ld hl, TitleMons
	add hl, bc
	ld a, [hl]
	ld hl, wUnusedTitleMonSpecies
	cp [hl]
	jr z, .loop
	ld [hl], a
	call LoadTitleMonSprite
	ld b, SET_PAL_TITLE_SCREEN
	call RunPaletteCommand
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	ld a, HIGH(vBGMap0)
	call TitleScreenCopyTileMapToVRAM
	xor a
	ldh [hAutoBGTransferEnabled], a
	ld d, 1
	call TitleScroll
	ret

TitleScreenScrollInMon:
	ld d, 0
	call TitleScroll
	ld a, $90
	ldh [hWY], a
	ret

TitleScroll_In:
	db $f8, $f8, $f8, $f8, $f8, $f8, $fc, $fc, $fe, $fe, 0

TitleScroll_Out:
	db $02, $02, $04, $04, $08, $08, $08, $08, $08, $08, 0

TitleScroll:
	ld a, d
	ld bc, TitleScroll_In
	ld d, $50
	and a
	jr nz, _TitleScroll
	ld bc, TitleScroll_Out
	ld d, $00
_TitleScroll:
	ld a, [bc]
	and a
	ret z
	inc bc
	push bc
	ld b, a
	and $f
	ld c, a
	ld a, b
	and $f0
	swap a
	ld b, a
.loop
	ld h, d
	ld l, $47
	call .ScrollBetween
	ld h, $00
	ld l, $87
	call .ScrollBetween
	ld a, d
	add b
	ld d, a
	dec c
	jr nz, .loop
	pop bc
	jr _TitleScroll

.ScrollBetween:
.wait
	ldh a, [rLY]
	cp l
	jr nz, .wait
.hblank
	ldh a, [rSTAT]
	and %11
	jr nz, .hblank
	ld a, h
	ldh [rSCX], a
	ret

LoadTitleMonSprite:
	ld [wCurPartySpecies], a
	ld [wCurSpecies], a
	hlcoord 3, 9
	call GetMonHeader
	jp LoadFrontSpriteByMonIndex

TitleScreenCopyTileMapToVRAM:
	ldh [hAutoBGTransferDest + 1], a
	jp Delay3

LoadCopyrightAndTextBoxTiles:
	xor a
	ldh [hWY], a
	call ClearScreen
	call LoadTextBoxTilePatterns

LoadCopyrightTiles:
	ld de, NintendoCopyrightLogoGraphics
	ld hl, vChars2 tile $60
	lb bc, BANK(NintendoCopyrightLogoGraphics), (TextBoxGraphics + $10 - NintendoCopyrightLogoGraphics) / TILE_SIZE
	call CopyVideoData
	hlcoord 2, 7
	ld de, CopyrightTextString
	jp PlaceString

CopyrightTextString:
	db   $60,$61,$62,$63,$61,$62,$7c,$7f,$65,$66,$67,$68,$69,$6a
	next $60,$61,$62,$63,$61,$62,$7c,$7f,$6b,$6c,$6d,$6e,$6f,$70,$71,$72
	next $60,$61,$62,$63,$61,$62,$7c,$7f,$73,$74,$75,$76,$77,$78,$79,$7a,$7b
	db   "@"

INCLUDE "data/pokemon/title_mons.asm"

; Indexed by BG_PALETTE_* (R/G/B/Y/M/C + brown fallback).
TitlePaletteMons:
	db CHARMANDER ; BG_PALETTE_RED
	db SQUIRTLE   ; BG_PALETTE_BLUE
	db BULBASAUR  ; BG_PALETTE_GREEN
	db PIKACHU    ; BG_PALETTE_YELLOW
	db EEVEE      ; BG_PALETTE_MAGENTA
	db CLEFAIRY   ; BG_PALETTE_CYAN
	db CUBONE     ; BG_PALETTE_BROWNMON
TitlePaletteMonsEnd:
	ASSERT TitlePaletteMonsEnd - TitlePaletteMons == NUM_BACKGROUND_PALETTES

CopyDebugName:
	ld bc, NAME_LENGTH
	jp CopyData

DebugNewGamePlayerName:
	db "NINTEN@"

DebugNewGameRivalName:
	db "SONY@"

FillSpriteBuffer0WithAA:
	xor a
	call OpenSRAM
	ld hl, sSpriteBuffer0
	ld bc, $20
	ld a, $aa
	call FillMemory
	call CloseSRAM
	ret
