; Temporarily mark the starter as owned so its full Pokedex entry is displayed.
StarterDex:
	ld a, [wPokedexNum]
	push af
	callfar GetPartnerSpecies
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	dec a
	ld c, a
	ld b, FLAG_TEST
	ld hl, wPokedexOwned
	predef FlagActionPredef
	ld a, c
	push af
	ld a, [wPokedexNum]
	dec a
	ld c, a
	ld b, FLAG_SET
	ld hl, wPokedexOwned
	predef FlagActionPredef
	callfar GetPartnerSpecies
	ld [wPokedexNum], a
	predef ShowPokedexData
	pop af
	and a
	jr nz, .restorePokedexNum
	callfar GetPartnerSpecies
	ld [wPokedexNum], a
	predef IndexToPokedex
	ld a, [wPokedexNum]
	dec a
	ld c, a
	ld b, FLAG_RESET
	ld hl, wPokedexOwned
	predef FlagActionPredef
.restorePokedexNum
	pop af
	ld [wPokedexNum], a
	ret
