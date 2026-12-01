DEF DATA_SIZE EQU (NUM_POKEMON + 7) / 8

; this function temporarily makes all Pokemon owned
; so that the full Pokedex information gets displayed in Oak's lab
StarterDex:
	ld hl, wPokedexOwned
	ld b, DATA_SIZE
	ld a, $ff
.markAsOwned
	ld [hli], a
	dec b
	jr nz, .markAsOwned
	predef ShowPokedexData
	ld hl, wPokedexOwned
	ld b, DATA_SIZE
	xor a
.clearOwned
	ld [hli], a
	dec b
	jr nz, .clearOwned
	ret

PURGE DATA_SIZE
