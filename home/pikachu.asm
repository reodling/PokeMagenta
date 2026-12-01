EnableHideClefairyWhileLeavingMap::
	push hl
	ld hl, wClefairyOverworldStateFlags
	set 7, [hl]
	ld hl, wSpriteClefairyStateData1ImageIndex ; pikachu data?
	ld [hl], $ff
	pop hl
	ret

DisableHideClefairyWhileLeavingMap::
	push hl
	ld hl, wClefairyOverworldStateFlags
	res 7, [hl]
	pop hl
	ret

EnableClefairyOverworldSpriteDrawing::
	push hl
	ld hl, wClefairyOverworldStateFlags
	res 3, [hl]
	pop hl
	ret

DisableClefairyOverworldSpriteDrawing::
	push hl
	ld hl, wClefairyOverworldStateFlags
	set 3, [hl]
	ld hl, wSpriteClefairyStateData1ImageIndex ; pikachu data?
	ld [hl], $ff
	pop hl
	ret

DisableClefairyFollowingPlayer::
	push hl
	ld hl, wClefairyOverworldStateFlags
	set 1, [hl]
	pop hl
	ret

EnableClefairyFollowingPlayer::
	push hl
	ld hl, wClefairyOverworldStateFlags
	res 1, [hl]
	pop hl
	ret

CheckClefairyFollowingPlayer::
	push hl
	ld hl, wClefairyOverworldStateFlags
	bit 1, [hl]
	pop hl
	ret

SpawnClefairy::
	ld a, [hl]
	dec a
	swap a
	ldh [hTilePlayerStandingOn], a
	homecall SpawnClefairy_
	ret

Clefairy_IsInArray::
	ld b, $0
	ld c, a
.loop
	inc b
	ld a, [hli]
	cp $ff
	jr z, .not_in_array
	cp c
	jr nz, .loop
	dec b
	dec hl
	scf
	ret

.not_in_array
	dec b
	dec hl
	and a
	ret

GetClefairyMovementScriptByte::
	push hl
	push bc
	ldh a, [hLoadedROMBank]
	push af
	ld a, [wClefairyMovementScriptBank]
	call BankswitchCommon
	ld hl, wClefairyMovementScriptAddress
	ld c, [hl]
	inc hl
	ld b, [hl]
	ld a, [bc]
	inc bc
	ld [hl], b
	dec hl
	ld [hl], c
	ld c, a
	pop af
	call BankswitchCommon
	ld a, c
	pop bc
	pop hl
	ret

ApplyClefairyMovementData::
	ldh a, [hLoadedROMBank]
	ld b, a
	push af
	ld a, BANK(ApplyClefairyMovementData_)
	call BankswitchCommon
	call ApplyClefairyMovementData_
	pop af
	call BankswitchCommon
	ret
