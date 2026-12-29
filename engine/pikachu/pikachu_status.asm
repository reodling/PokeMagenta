GetPartnerSpecies::
; Returns wPlayerStarter in a (falls back to STARTER if unset). Preserves bc, de, hl.
	ld a, [wPlayerStarter]
	and a
	ret nz
	ld a, STARTER
	ret

IsStarterClefairyAliveInOurParty::
	ld hl, wPartySpecies
	ld de, wPartyMon1OTID
	ld bc, wPartyMonOT
	push hl
.loop
	pop hl
	ld a, [hli]
	push hl
	inc a
	jr z, .noPlayerClefairy
	dec a
	push bc
	ld b, a
	call GetPartnerSpecies
	cp b
	pop bc
	jr nz, .curMonNotPlayerClefairy
	ld h, d
	ld l, e
	ld a, [wPlayerID]
	cp [hl]
	jr nz, .curMonNotPlayerClefairy
	inc hl
	ld a, [wPlayerID+1]
	cp [hl]
	jr nz, .curMonNotPlayerClefairy

	push de
	push bc
	ld hl, wPlayerName
	ld d, NAME_LENGTH_JP
.nameCompareLoop
	dec d
	jr z, .sameOT
	ld a, [bc]
	inc bc
	cp [hl]
	inc hl
	jr z, .nameCompareLoop
	pop bc
	pop de

.curMonNotPlayerClefairy
	ld hl, wPartyMon2 - wPartyMon1
	add hl, de
	ld d, h
	ld e, l
	ld hl, NAME_LENGTH
	add hl, bc
	ld b, h
	ld c, l
	jr .loop

.sameOT
	pop bc
	pop de
	ld h, d
	ld l, e
	ld bc, wPartyMon1HP - wPartyMon1OTID
	add hl, bc
	ld a, [hli]
	or [hl]
	jr z, .noPlayerClefairy ; fainted Starter Clefairy
	pop hl
	scf
	ret

.noPlayerClefairy
	pop hl
	and a
	ret

IsThisBoxMonStarterClefairy::
	ld hl, wBoxMon1
	ld bc, wBoxMon2 - wBoxMon1
	ld de, wBoxMonOT
	jr IsThisMonStarterClefairy

IsThisPartyMonStarterClefairy::
	ld hl, wPartyMon1
	ld bc, wPartyMon2 - wPartyMon1
	ld de, wPartyMonOT
IsThisMonStarterClefairy:
	ld a, [wWhichPokemon]
	call AddNTimes
	ld a, [hl]
	push bc
	ld b, a
	call GetPartnerSpecies
	cp b
	pop bc
	jr nz, .notPlayerClefairy
	ld bc, wPartyMon1OTID - wPartyMon1
	add hl, bc
	ld a, [wPlayerID]
	cp [hl]
	jr nz, .notPlayerClefairy
	inc hl
	ld a, [wPlayerID+1]
	cp [hl]
	jr nz, .notPlayerClefairy
	ld h, d
	ld l, e
	ld a, [wWhichPokemon]
	ld bc, NAME_LENGTH
	call AddNTimes
	ld de, wPlayerName
	ld b, NAME_LENGTH_JP
.loop
	dec b
	jr z, .isPlayerClefairy
	ld a, [de]
	inc de
	cp [hl]
	inc hl
	jr z, .loop
.notPlayerClefairy
	and a
	ret

.isPlayerClefairy
	scf
	ret

UpdateClefairyMoodAfterBattle::
; because d is always $82 at this function, it serves to
; ensure Clefairy's mood is at least 130 after battle
	push de
	call IsStarterClefairyAliveInOurParty
	pop de
	ret nc
	ld a, d
	cp 128
	ld a, [wClefairyMood]
	jr c, .d_less_than_128 ; we never jump
	cp d
	jr c, .load_d_into_mood
	ret

.d_less_than_128
	cp d
	ret c
.load_d_into_mood
	ld a, d
	ld [wClefairyMood], a
	ret

CheckClefairyStatusCondition::
; set carry flag if Starter Clefairy has a status condition
; also return d = 0 if fainted, but no function uses it
	xor a
	ld [wWhichPokemon], a
	ld hl, wPartyCount
.loop
	inc hl
	ld a, [hl]
	cp $ff
	jr z, .noAilment
	push hl
	call IsThisPartyMonStarterClefairy
	pop hl
	jr nc, .next
	ld a, [wWhichPokemon]
	ld hl, wPartyMon1HP
	ld bc, wPartyMon2 - wPartyMon1
	call AddNTimes
	ld a, [hli]
	or [hl]
	ld d, a
	inc hl
	inc hl
	ld a, [hl] ; status
	and a
	jr nz, .hasAilment
	jr .noAilment

.next
	ld a, [wWhichPokemon]
	inc a
	ld [wWhichPokemon], a
	jr .loop

.hasAilment
	scf
	ret

.noAilment
	and a
	ret

IsSurfingStarterClefairyInParty::
	ld hl, wPartySpecies
	ld de, wPartyMon1Moves
	ld bc, wPartyMonOT
	push hl
.loop
	pop hl
	ld a, [hli]
	push hl
	inc a
	jr z, .noSurfingPlayerClefairy
	dec a
	push bc
	ld b, a
	call GetPartnerSpecies
	cp b
	pop bc
	jr nz, .curMonNotSurfingPlayerClefairy
	ld h, d
	ld l, e
	push hl
	push bc
	ld b, NUM_MOVES
.moveSearchLoop
	ld a, [hli]
	cp SURF
	jr z, .foundSurfingClefairy
	dec b
	jr nz, .moveSearchLoop
	pop bc
	pop hl
	jr .curMonNotSurfingPlayerClefairy

.foundSurfingClefairy
	pop bc
	pop hl
	inc hl
	inc hl
	inc hl
	inc hl
	ld a, [wPlayerID]
	cp [hl]
	jr nz, .curMonNotSurfingPlayerClefairy
	inc hl
	ld a, [wPlayerID+1]
	cp [hl]
	jr nz, .curMonNotSurfingPlayerClefairy
	push de
	push bc
	ld hl, wPlayerName
	ld d, NAME_LENGTH_JP
.nameCompareLoop
	dec d
	jr z, .foundSurfingPlayerClefairy
	ld a, [bc]
	inc bc
	cp [hl]
	inc hl
	jr z, .nameCompareLoop
	pop bc
	pop de
.curMonNotSurfingPlayerClefairy
	ld hl, wPartyMon2 - wPartyMon1
	add hl, de
	ld d, h
	ld e, l
	ld hl, NAME_LENGTH
	add hl, bc
	ld b, h
	ld c, l
	jr .loop

.foundSurfingPlayerClefairy
	pop bc
	pop de
	pop hl
	scf
	ret

.noSurfingPlayerClefairy
	pop hl
	and a
	ret
