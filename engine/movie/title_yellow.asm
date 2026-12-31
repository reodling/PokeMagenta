LoadYellowTitleScreenGFX:
; Loads the protagonist-specific POKeMON wordmark plus its corner accents.
; No save shows the COLOURS working-title logo; a save selects RED/GREEN/YELLOW/CYAN.
	ld a, [wTitleScreenNoSave]
	and a
	jr nz, .coloursLogo
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .greenLogo
	cp PLAYER_YELLOW
	jr z, .yellowLogo
	cp PLAYER_CYAN
	jr z, .cyanLogo
	ld hl, PokemonLogoRedGraphics
	jr .copyLogo
.greenLogo
	ld hl, PokemonLogoGreenGraphics
	jr .copyLogo
.yellowLogo
	ld hl, PokemonLogoYellowGraphics
	jr .copyLogo
.cyanLogo
	ld hl, PokemonLogoCyanGraphics
	jr .copyLogo
.coloursLogo
	ld hl, PokemonLogoColoursGraphics
.copyLogo
	ld de, vTitleLogo
	ld bc, PokemonLogoColoursGraphicsEnd - PokemonLogoColoursGraphics
	ld a, BANK(PokemonLogoColoursGraphics)
	call FarCopyData
	ld hl, PokemonLogoCornerGraphics
	ld de, vChars1 tile $7d
	ld bc, PokemonLogoCornerGraphicsEnd - PokemonLogoCornerGraphics
	ld a, BANK(PokemonLogoCornerGraphics)
	call FarCopyData
	ret

TitleLoadSaveFromSRAM:
	ld a, 1
	ld [wTitleScreenNoSave], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BANK("Save Data")
	ld [rRAMB], a
	ld b, NAME_LENGTH
	ld hl, sPlayerName
.loop
	ld a, [hli]
	cp '@'
	jr z, .found
	dec b
	jr nz, .loop
	xor a
	ld [rRAMG], a
	; No save yet: show the COLOURS working-title logo with the Magenta palette.
	ld a, BG_PALETTE_MAGENTA
	ld [wBackgroundPalette], a
	ret
.found
	xor a
	ld [wTitleScreenNoSave], a
	ld a, [sMainData + (wBackgroundPalette - wMainDataStart)]
	ld [wBackgroundPalette], a
	ld a, [sMainData + (wPlayerGender - wMainDataStart)]
	ld [wPlayerGender], a
	xor a
	ld [rRAMG], a
	ret

PrepareTitleTrainerGfx::
	call TitleLoadSaveFromSRAM
	ld a, [wTitleScreenNoSave]
	and a
	jr nz, .noSaveOak
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .green
	cp PLAYER_YELLOW
	jr z, .yellow
	cp PLAYER_CYAN
	jr z, .cyan
	ld de, RedPlayerPicFront
	ld a, BANK(RedPlayerPicFront)
	jr .decompress
.green
	ld de, GreenPlayerPicFront
	ld a, BANK(GreenPlayerPicFront)
	jr .decompress
.yellow
	ld de, YellowPlayerPicFront
	ld a, BANK(YellowPlayerPicFront)
	jr .decompress
.cyan
	ld de, CyanPlayerPicFront
	ld a, BANK(CyanPlayerPicFront)
	jr .decompress
.noSaveOak
	ld de, ProfOakPic
	ld a, BANK(ProfOakPic)
.decompress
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
	ret

TitleScreen_PlacePokemonLogo:
	hlcoord 2, 1
	ld de, TitleScreenPokemonLogoTilemap
	lb bc, 7, 16
	jp Bank3D_CopyBoxLogo

TitleScreen_PlaceTrainer::
	; Copy 6 columns x 8 tiles (7 pic rows + 1 transparent bottom tile) into vSprites (48 tiles)
	ld a, BANK("Sprite Buffers")
	call OpenSRAM
	ld hl, sSpriteBuffer1 + 7 * 16
	ld de, vSprites
	ld b, 6
.copyCol
	push bc
	ld bc, 7 * 16
	call CopyData
	push hl
	ld h, d
	ld l, e
	ld bc, 16
	xor a
	call FillMemory
	ld d, h
	ld e, l
	pop hl
	pop bc
	dec b
	jr nz, .copyCol
	call CloseSRAM
	call ClearSprites
	; Enable 8x16 OAM sprite mode so 6x4 = 24 sprites draw all 6x7 = 42 tiles (hat + feet!)
	ld hl, rLCDC
	set B_LCDC_OBJ_SIZE, [hl]
	xor a
	ld [wPlayerCharacterOAMTile], a
	ld hl, wShadowOAM
	ld e, $60
	ld b, 6
.colLoop
	push bc
	ld d, $58
	ld c, 4
.rowLoop
	ld a, d
	ld [hli], a ; Y
	add 16
	ld d, a
	ld a, e
	ld [hli], a ; X
	ld a, [wPlayerCharacterOAMTile]
	ld [hli], a ; even tile index (8x16 pair)
	add 2
	ld [wPlayerCharacterOAMTile], a
	xor a
	ld [hli], a ; attributes (OBP0)
	dec c
	jr nz, .rowLoop
	ld a, e
	add 8
	ld e, a
	pop bc
	dec b
	jr nz, .colLoop
	ret

Bank3D_CopyBoxLogo:
.row
	push bc
	push hl
.col
	ld a, [de]
	inc de
	cp $f4
	jr z, .blank
	add $80
	jr .put
.blank
	ld a, ' '
.put
	ld [hli], a
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ret

TitleScreenPokemonLogoTilemap:
	INCBIN "gfx/title/pokemon_logo.tilemap"

SECTION "Title Logo Graphics", ROMX

PokemonLogoColoursGraphics: INCBIN "gfx/title/pokemon_logo_colours.2bpp"
PokemonLogoColoursGraphicsEnd:
PokemonLogoRedGraphics:    INCBIN "gfx/title/pokemon_logo_red.2bpp"
PokemonLogoGreenGraphics:  INCBIN "gfx/title/pokemon_logo_green.2bpp"
PokemonLogoYellowGraphics: INCBIN "gfx/title/pokemon_logo_yellow.2bpp"
PokemonLogoCyanGraphics:   INCBIN "gfx/title/pokemon_logo_cyan.2bpp"
	ASSERT BANK(PokemonLogoColoursGraphics) == BANK(PokemonLogoRedGraphics)
	ASSERT BANK(PokemonLogoColoursGraphics) == BANK(PokemonLogoGreenGraphics)
	ASSERT BANK(PokemonLogoColoursGraphics) == BANK(PokemonLogoYellowGraphics)
	ASSERT BANK(PokemonLogoColoursGraphics) == BANK(PokemonLogoCyanGraphics)
PokemonLogoCornerGraphics: INCBIN "gfx/title/pokemon_logo_corner.2bpp"
PokemonLogoCornerGraphicsEnd:
