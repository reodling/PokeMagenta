LoadYellowTitleScreenGFX:
; Loads the custom POKeMON MAGENTA wordmark (gfx/title/pokemon_logo.2bpp)
; plus its corner accents and the 1bpp subtitle font.
	ld hl, PokemonLogoGraphics
	ld de, vTitleLogo
	ld bc, PokemonLogoGraphicsEnd - PokemonLogoGraphics
	ld a, BANK(PokemonLogoGraphics)
	call FarCopyData
	ld hl, PokemonLogoCornerGraphics
	ld de, vChars1 tile $7d
	ld bc, PokemonLogoCornerGraphicsEnd - PokemonLogoCornerGraphics
	ld a, BANK(PokemonLogoCornerGraphics)
	call FarCopyData
	; Expand 16 1bpp font letters (A,C,D,E,G,I,L,M,N,O,R,S,T,V,W,Y) into vChars2 tile $31-$40
	ld hl, TitleSubtitleFontLetters
	ld de, vChars2 tile $31
.copyFontLoop
	ld a, [hli]
	cp $ff
	ret z
	push hl
	push de
	sub $80
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, FontGraphics
	add hl, bc
	ld de, wTileMapBackup2
	ld bc, 8
	ld a, BANK(FontGraphics)
	call FarCopyData
	pop de
	ld hl, wTileMapBackup2
	ld c, 8
.expand1bpp
	ld a, [hli]
	ld [de], a
	inc de
	ld [de], a
	inc de
	dec c
	jr nz, .expand1bpp
	pop hl
	jr .copyFontLoop

TitleSubtitleFontLetters:
	db "A", "C", "D", "E", "G", "I", "L", "M", "N", "O", "R", "S", "T", "V", "W", "Y", $ff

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
	; No save yet: brand the title screen as Magenta Version.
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
	call Bank3D_CopyBoxLogo
	ld a, [wTitleScreenNoSave]
	and a
	jr nz, .magentaVer
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .greenVer
	cp PLAYER_YELLOW
	jr z, .yellowVer
	cp PLAYER_CYAN
	jr z, .cyanVer
	hlcoord 5, 8
	ld de, TitleRedVersionText
	jp PlaceString
.greenVer
	hlcoord 4, 8
	ld de, TitleGreenVersionText
	jp PlaceString
.yellowVer
	hlcoord 3, 8
	ld de, TitleYellowVersionText
	jp PlaceString
.cyanVer
	hlcoord 4, 8
	ld de, TitleCyanVersionText
	jp PlaceString
.magentaVer
	hlcoord 3, 8
	ld de, TitleMagentaVersionText
	jp PlaceString

DEF T_A EQU $31
DEF T_C EQU $32
DEF T_D EQU $33
DEF T_E EQU $34
DEF T_G EQU $35
DEF T_I EQU $36
DEF T_L EQU $37
DEF T_M EQU $38
DEF T_N EQU $39
DEF T_O EQU $3a
DEF T_R EQU $3b
DEF T_S EQU $3c
DEF T_T EQU $3d
DEF T_V EQU $3e
DEF T_W EQU $3f
DEF T_Y EQU $40

TitleRedVersionText:
	db T_R, T_E, T_D, ' ', T_V, T_E, T_R, T_S, T_I, T_O, T_N, "@"
TitleGreenVersionText:
	db T_G, T_R, T_E, T_E, T_N, ' ', T_V, T_E, T_R, T_S, T_I, T_O, T_N, "@"
TitleYellowVersionText:
	db T_Y, T_E, T_L, T_L, T_O, T_W, ' ', T_V, T_E, T_R, T_S, T_I, T_O, T_N, "@"
TitleCyanVersionText:
	db T_C, T_Y, T_A, T_N, ' ', T_V, T_E, T_R, T_S, T_I, T_O, T_N, "@"
TitleMagentaVersionText:
	db T_M, T_A, T_G, T_E, T_N, T_T, T_A, ' ', T_V, T_E, T_R, T_S, T_I, T_O, T_N, "@"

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

PokemonLogoGraphics: INCBIN "gfx/title/pokemon_logo.2bpp"
PokemonLogoGraphicsEnd:
PokemonLogoCornerGraphics: INCBIN "gfx/title/pokemon_logo_corner.2bpp"
PokemonLogoCornerGraphicsEnd:
