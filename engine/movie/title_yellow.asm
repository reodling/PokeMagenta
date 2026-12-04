LoadYellowTitleScreenGFX:
	ld hl, PokemonLogoGraphics
	ld de, vChars2
	ld bc, PokemonLogoGraphicsEnd - PokemonLogoGraphics
	ld a, BANK(PokemonLogoGraphics)
	call FarCopyData
	ld hl, PokemonLogoCornerGraphics
	ld de, vChars1 tile $7d
	ld bc, PokemonLogoCornerGraphicsEnd - PokemonLogoCornerGraphics
	ld a, BANK(PokemonLogoCornerGraphics)
	call FarCopyData
	call LoadTitleTrainerGraphics
	ld hl, TitleClefairyBGGraphics
	ld de, vChars1
	ld bc, TitleClefairyBGGraphicsEnd - TitleClefairyBGGraphics
	ld a, BANK(TitleClefairyBGGraphics)
	call FarCopyData
	ld hl, TitleClefairyOBGraphics
	ld de, vChars1 tile $70
	ld bc, TitleClefairyOBGraphicsEnd - TitleClefairyOBGraphics
	ld a, BANK(TitleClefairyOBGraphics)
	call FarCopyData
	ret

LoadTitleTrainerGraphics:
	ld a, [wTitleScreenNoSave]
	and a
	jr nz, .noSaveOak
	ld a, [wBackgroundPalette]
	cp NUM_BACKGROUND_PALETTES
	jr c, .validPalette
	xor a
.validPalette
	ld c, a
	ld b, 0
	ld hl, .TrainerGraphics
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jr .copyGfx
.noSaveOak
	ld hl, TitleTrainerOakGraphics
.copyGfx
	ld de, vChars1 tile $30
	ld bc, 784
	ld a, BANK(TitleTrainerRedGraphics)
	call FarCopyData
	ret

.TrainerGraphics:
	dw TitleTrainerRedGraphics
	dw TitleTrainerBlueGraphics
	dw TitleTrainerGreenGraphics
	dw TitleTrainerYellowGraphics
	dw TitleTrainerMagentaGraphics
	dw TitleTrainerCyanGraphics
	dw TitleTrainerOrangeGraphics

TitleScreen_PlacePokemonLogo:
	hlcoord 2, 1
	ld de, TitleScreenPokemonLogoTilemap
	lb bc, 7, 16
	call Bank3D_CopyBox
	ret

TitleScreen_PlacePikaSpeechBubble:
	hlcoord 6, 4
	ld de, TitleScreenPikaBubbleTilemap
	lb bc, 4, 7
	call Bank3D_CopyBox
	hlcoord 9, 8
	ld [hl], $64
	inc hl
	ld [hl], $65
	ret

TitleScreen_PlaceClefairy:
	hlcoord 4, 8
	ld de, TitleScreenClefairyTilemap
	lb bc, 9, 12
	call Bank3D_CopyBox
	hlcoord 16, 10
	ld [hl], $80
	hlcoord 16, 11
	ld [hl], $80
	hlcoord 16, 12
	ld [hl], $80
	hlcoord 16, 13
	ld [hl], $80
	ld hl, TitleScreenClefairyEyesOAMData
	ld de, wShadowOAM
	ld bc, $20
	call CopyData
	ret

TitleScreenClefairyEyesOAMData:
	db $60, $40, $f1, $22
	db $60, $48, $f0, $22
	db $68, $40, $f3, $22
	db $68, $48, $f2, $22
	db $60, $60, $f0, $02
	db $60, $68, $f1, $02
	db $68, $60, $f2, $02
	db $68, $68, $f3, $02

TitleScreen_PlaceTrainer:
	hlcoord 5, 8
	ld a, $30
	ld c, 7
.row
	push bc
	push hl
	ld b, 7
.column
	ld [hl], a
	inc hl
	inc a
	dec b
	jr nz, .column
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec c
	jr nz, .row

	hlcoord 5, 16
	ld a, [wBackgroundPalette]
	cp NUM_BACKGROUND_PALETTES
	jr c, .validPalette
	xor a
.validPalette
	ld c, a
	ld b, 0
	ld hl, .Strings
	add hl, bc
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld h, d
	ld l, e
	jp PlaceString

.Strings:
	dw .Red
	dw .Blue
	dw .Green
	dw .Yellow
	dw .Magenta
	dw .Cyan

.Red:     db "RED VERSION@"
.Blue:    db "BLUE VERSION@"
.Green:   db "GREEN VERSION@"
.Yellow:  db "YELLOW VERSION@"
.Magenta: db "MAGENTA VERSION@"
.Cyan:    db "CYAN VERSION@"
.Orange:  db "ORANGE VERSION@"

Bank3D_CopyBox:
; copy cxb (xy) screen area from de to hl
.row
	push bc
	push hl
.col
	ld a, [de]
	inc de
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

TitleScreenPokemonLogoTilemap: ; 16x7
	INCBIN "gfx/title/pokemon_logo.tilemap"

TitleScreenUnusedTilemap: ; unreferenced
	db $47, $48, $49, $4a, $4b, $4c, $4d, $4e, $4f, $5f

TitleScreenPikaBubbleTilemap: ; 7x4
	INCBIN "gfx/title/pika_bubble.tilemap"

TitleScreenClefairyTilemap: ; 12x9
	INCBIN "gfx/title/pikachu.tilemap"

PokemonLogoGraphics: INCBIN "gfx/title/pokemon_logo.2bpp"
PokemonLogoGraphicsEnd:
PokemonLogoCornerGraphics: INCBIN "gfx/title/pokemon_logo_corner.2bpp"
PokemonLogoCornerGraphicsEnd:
TitleClefairyBGGraphics: INCBIN "gfx/title/pikachu_bg.2bpp"
TitleClefairyBGGraphicsEnd:
TitleClefairyOBGraphics: INCBIN "gfx/title/pikachu_ob.2bpp"
TitleClefairyOBGraphicsEnd:

TitleTrainerRedGraphics: INCBIN "gfx/trainers/red.2bpp"
TitleTrainerBlueGraphics: INCBIN "gfx/trainers/blue.2bpp"
TitleTrainerGreenGraphics: INCBIN "gfx/trainers/green.2bpp"
TitleTrainerYellowGraphics: INCBIN "gfx/player/magenta.2bpp"
TitleTrainerCyanGraphics: INCBIN "gfx/trainers/rival1.2bpp"

TitleTrainerMagentaGraphics: INCBIN "gfx/trainers/trace.2bpp"
TitleTrainerOrangeGraphics:  INCBIN "gfx/trainers/chase.2bpp"
