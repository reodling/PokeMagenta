ShouldClefairySpawn::
; possibly to test if pika should be out?
	ld a, [wClefairyOverworldStateFlags]
	bit 5, a
	jr nz, .hide
	ld a, [wClefairyOverworldStateFlags]
	bit 7, a
	jr nz, .hide
	call IsStarterClefairyAliveInOurParty
	jr nc, .hide
	ld a, [wWalkBikeSurfState]
	and a
	jr nz, .hide
	scf
	ret

.hide
	and a
	ret

ScheduleClefairySpawnForAfterText::
	ld hl, wClefairyOverworldStateFlags
	bit 4, [hl]
	res 4, [hl]
	jr nz, .normal_spawn_state
	call EnableClefairyFollowingPlayer
	call ClearClefairySpriteStateData
	ld a, $ff
	ld [wSpriteClefairyStateData1ImageIndex], a
	call ClearClefairyFollowCommandBuffer
	call CalculateClefairyFacingDirection
	ret

.normal_spawn_state
	call CalculateClefairyPlacementCoords
	xor a
	ld [wClefairySpawnState], a
	ld a, [wSpritePlayerStateData1FacingDirection]
	ld [wSpriteClefairyStateData1FacingDirection], a
	ret

ClearClefairySpriteStateData::
	ld hl, wSpriteClefairyStateData1PictureID
	call .clear
	ld hl, wSpriteClefairyStateData2
.clear
	ld bc, $10
	xor a
	call FillMemory
	ret

CalculateClefairySpawnCoordsAndFacing::
	call CalculateClefairyPlacementCoords
	call CalculateClefairyFacingDirection
	xor a
	ld [wClefairySpawnState], a
	ret

CalculateClefairyPlacementCoords::
	ld bc, wSpriteClefairyStateData1PictureID
	ld a, [wYCoord]
	add $4
	ld e, a
	ld a, [wXCoord]
	add $4
	ld d, a
	ld a, [wClefairySpawnState]
	and a
	jr z, .load_coords
	cp CLEFAIRY_SPAWN_RIGHT
	jr z, .right_of_player
	cp CLEFAIRY_SPAWN_OFFSET_FACING
	jr z, .check_player_facing2
	cp CLEFAIRY_SPAWN_DELAYED
	jr z, .load_coords
	cp CLEFAIRY_SPAWN_BELOW
	jr z, .below_player
	cp CLEFAIRY_SPAWN_ABOVE
	jr z, .above_player
	cp CLEFAIRY_SPAWN_LEFT
	jr z, .left_of_player
	cp CLEFAIRY_SPAWN_FACING_VARIANT
	jr z, .check_player_facing
	jr .right_of_player

.check_player_facing
	ld a, [wSpritePlayerStateData1FacingDirection]
	and a ; SPRITE_FACING_DOWN
	jr z, .below_player
	cp SPRITE_FACING_UP
	jr z, .above_player
	cp SPRITE_FACING_LEFT
	jr z, .left_of_player
	cp SPRITE_FACING_RIGHT
	jr z, .right_of_player
.check_player_facing2
	ld a, [wSpritePlayerStateData1FacingDirection]
	and a
	jr nz, .check_up
	dec e
	jr .load_coords

.check_up
	cp SPRITE_FACING_UP
	jr nz, .check_left
	inc e
	jr .load_coords

.check_left
	cp SPRITE_FACING_LEFT
	jr nz, .left_of_player_2
	inc d
	jr .load_coords

.left_of_player_2
	dec d
	jr .load_coords

.right_of_player
	inc d
	jr .load_coords

.left_of_player
	dec d
	jr .load_coords

.below_player
	inc e
	jr .load_coords

.above_player
	dec e
	jr .load_coords ; useless jr
.load_coords
	ld hl, wSpritePlayerStateData2MapY - wSpritePlayerStateData1
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	inc hl
	ld [hl], $fe
	push hl
	ld hl, wClefairySpawnStateFlags
	set BIT_CLEFAIRY_SPAWN_FOLLOWING, [hl]
	pop hl
	ret

CalculateClefairyFacingDirection::
	ld a, $49
	ld [wSpriteClefairyStateData1PictureID], a
	ld a, $ff
	ld [wSpriteClefairyStateData1ImageIndex], a
	ld a, [wClefairySpawnState]
	and a
	jr z, .copy_player_facing
	cp CLEFAIRY_SPAWN_RIGHT
	jr z, .copy_player_facing
	cp CLEFAIRY_SPAWN_DELAYED
	jr z, .force_facing_down
	cp CLEFAIRY_SPAWN_BELOW
	jr z, .copy_player_facing
	cp CLEFAIRY_SPAWN_LEFT
	jr z, .copy_player_facing
	cp CLEFAIRY_SPAWN_FACING_VARIANT
	jr z, .face_the_other_way
	call ComputeClefairyFacingDirection
	ret

.copy_player_facing
	ld a, [wSpritePlayerStateData1FacingDirection]
	ld [wSpriteClefairyStateData1FacingDirection], a
	ret

.force_facing_down
	ld a, SPRITE_FACING_DOWN
	ld [wSpriteClefairyStateData1FacingDirection], a
	ret

.face_the_other_way
	ld a, [wSpritePlayerStateData1FacingDirection]
	xor $4
	ld [wSpriteClefairyStateData1FacingDirection], a
	ret

SetClefairySpawnOutside::
	ld a, [wCurMap]
	cp OAKS_LAB
	jr z, .oaks_lab
	cp ROUTE_22_GATE
	jr z, .route_22_gate
	cp MT_MOON_B1F
	jr z, .mt_moon_2
	cp ROCK_TUNNEL_1F
	jr z, .rock_tunnel_1
	ld a, [wCurMap]
	ld hl, ClefairySpawnBelowPlayerMapList
	call Clefairy_IsInArray ; similar to IsInArray, but not the same
	jr c, .map_list_spawn_below
	ld a, [wCurMap]
	ld hl, ClefairySpawnDelayedMapList
	call Clefairy_IsInArray
	jr nc, .default
	ld a, [wSpritePlayerStateData1FacingDirection]
	and a
	jr nz, .default
	ld a, CLEFAIRY_SPAWN_DELAYED
	jr .load

.route_22_gate
	ld a, [wSpritePlayerStateData1FacingDirection]
	and a
	jr z, .rock_tunnel_1
	jr .default

.mt_moon_2
	ld a, CLEFAIRY_SPAWN_DELAYED
	jr .load

.map_list_spawn_below
	ld a, CLEFAIRY_SPAWN_BELOW
	jr .load

.oaks_lab
	ld a, CLEFAIRY_SPAWN_LEFT
	jr .load

.default
	ld a, CLEFAIRY_SPAWN_RIGHT
	jr .load

.rock_tunnel_1
	ld a, CLEFAIRY_SPAWN_DELAYED
.load
	ld [wClefairySpawnState], a
	ret

ClefairySpawnBelowPlayerMapList::
	db VICTORY_ROAD_2F
	db ROUTE_7_GATE
	db ROUTE_8_GATE
	db ROUTE_16_GATE_1F
	db ROUTE_18_GATE_1F
	db ROUTE_15_GATE_1F
	db ROUTE_11_GATE_1F
	db $ff

ClefairySpawnDelayedMapList::
	db VIRIDIAN_FOREST_NORTH_GATE
	db CERULEAN_BADGE_HOUSE
	db CERULEAN_TRASHED_HOUSE
	db VERMILION_DOCK
	db CELADON_MANSION_1F
	db ROUTE_2_GATE
	db FUCHSIA_GOOD_ROD_HOUSE
	db $ff

SetClefairySpawnWarpPad::
	ld a, [wCurMap]
	cp VIRIDIAN_FOREST_NORTH_GATE
	jr z, .viridian_forest_exit
	cp VIRIDIAN_FOREST_SOUTH_GATE
	jr z, .viridian_forest_entrance
	ld a, [wCurMap]
	ld hl, ClefairySpawnWarpPadMaps
	call Clefairy_IsInArray
	jr c, .in_array
	jr .not_in_array

.viridian_forest_exit
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_UP
	jr z, .in_array
	jr .not_in_array

.viridian_forest_entrance
	ld a, [wSpritePlayerStateData1FacingDirection]
	and a ; SPRITE_FACING_DOWN
	jr z, .not_in_array
	jr .in_array

.not_in_array
	ld a, CLEFAIRY_SPAWN_DEFAULT
	jr .load_spawn_state

.in_array
	ld a, CLEFAIRY_SPAWN_RIGHT
.load_spawn_state
	ld [wClefairySpawnState], a
	ret

ClefairySpawnWarpPadMaps::
	db VIRIDIAN_FOREST
	db SAFARI_ZONE_CENTER_REST_HOUSE
	db SAFARI_ZONE_WEST_REST_HOUSE
	db SAFARI_ZONE_EAST_REST_HOUSE
	db SAFARI_ZONE_NORTH_REST_HOUSE
	db SAFARI_ZONE_SECRET_HOUSE
	db SILPH_CO_ELEVATOR
	db CELADON_MART_ELEVATOR
	db CINNABAR_LAB_TRADE_ROOM
	db CINNABAR_LAB_METRONOME_ROOM
	db CINNABAR_LAB_FOSSIL_ROOM
	db $ff

SetClefairySpawnBackOutside::
	ld a, [wCurMap]
	cp ROUTE_22_GATE
	jr z, .route_22_gate
	cp ROUTE_2_GATE
	jr z, .route_2_gate
	jr .not_facing_up

.route_22_gate
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_UP
	jr z, .facing_up
	jr .not_facing_up

.route_2_gate
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_UP
	jr z, .facing_up
	jr .not_facing_up

.facing_up
	ld a, CLEFAIRY_SPAWN_RIGHT
	jr .load_spawn_state

.not_facing_up
	ld a, CLEFAIRY_SPAWN_DELAYED
	jr .load_spawn_state

.load_spawn_state
	ld [wClefairySpawnState], a
	ret

SetClefairyOverworldStateFlag2::
	push hl
	ld hl, wClefairyOverworldStateFlags
	set 2, [hl]
	pop hl
	ret

ResetClefairyOverworldStateFlag2::
	push hl
	ld hl, wClefairyOverworldStateFlags
	res 2, [hl]
	pop hl
	ret

SpawnClefairy_::
	call ResetClefairyOverworldStateFlag2
	call TrySpawnClefairy
	ret nc

	push bc
	call WillClefairySpawnOnTheScreen
	pop bc
	ret c

	ld bc, wSpriteClefairyStateData1
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	bit 7, [hl]
	jp nz, ClefairyFaceAwayFromPlayer
	ld a, [wFontLoaded]
	bit BIT_FONT_LOADED, a
	jp nz, ClefairyResumeFollowAfterPause
	call CheckClefairyFollowingPlayer
	jp nz, ClefairyResumeFollowAfterPause
	ld a, [hl]
	and $7f
	cp $a
	jr c, .valid
	xor a
.valid
	add a
	ld e, a
	ld d, 0
	ld hl, ClefairyMovementStateTable
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

ClefairyMovementStateTable:
	dw ClefairyMovementState_RefreshAndFollow
	dw ClefairyMovementState_ProcessCommand
	dw ClefairyMovementState_Idle
	dw ClefairyMovementState_NormalFollow
	dw ClefairyMovementState_DoubleStep
	dw ClefairyMovementState_FastFollow
	dw ClefairyMovementState_Hop
	dw ClefairyMovementState_Twitch
	dw ClefairyMovementState_LookSideToSide
	dw ClefairyMovementState_Spin
	dw .nop

.nop:
	ret

TrySpawnClefairy:
	call ShouldClefairySpawn
	jr nc, .dont_spawn
	ld a, [wSpriteClefairyStateData1MovementStatus]
	and a
	jr nz, .already_spawned
	push bc
	push hl
	call CalculateClefairySpawnCoordsAndFacing
	pop hl
	pop bc
.already_spawned
	scf
	ret

.dont_spawn
	ld hl, wSpriteClefairyStateData1ImageIndex
	ld [hl], $ff
	dec hl
	ld [hl], $0
	xor a
	ret

ClefairyFaceAwayFromPlayer:
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	res 7, [hl]
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld [hl], a
	call CheckClefairyFollowingPlayer
	jr nz, .okay
	; Have Clefairy face in the opposite direction of you
	ld a, [wSpritePlayerStateData1FacingDirection]
	xor $4
	ld hl, SPRITESTATEDATA1_FACINGDIRECTION
	add hl, bc
	ld [hl], a
.okay
	xor a
	ld hl, SPRITESTATEDATA1_INTRAANIMFRAMECOUNTER
	add hl, bc
	ld [hli], a
	ld [hl], a
	call UpdateClefairyWalkingSprite
	ret

ClefairyResumeFollowAfterPause:
	xor a
	ld hl, SPRITESTATEDATA1_INTRAANIMFRAMECOUNTER
	add hl, bc
	ld [hli], a
	ld [hl], a
	call UpdateClefairyWalkingSprite
	call CheckWalkAnimationDone
	jr c, .skip
	push bc
	callfar InitializeSpriteScreenPosition
	pop bc
.skip
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $1
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld [hl], $0
	call RefreshClefairyFollow
	ret

ClefairyMovementState_RefreshAndFollow:
	call RefreshClefairyFollow
	push bc
	callfar InitializeSpriteScreenPosition
	pop bc
	ld hl, SPRITESTATEDATA1_IMAGEINDEX
	add hl, bc
	ld [hl], $ff
	dec hl
	ld [hl], $1
	ret

ClefairyMovementState_ProcessCommand:
	call GetNextClefairyFollowCommand
	jp c, ClefairyMovementState_Idle
	dec a
	ld l, a
	ld h, $0
	add hl, hl
	add hl, hl
	ld de, ClefairyMovementCommandData
	add hl, de
	ld d, h
	ld e, l
	ld a, [de]
	inc de
	ld hl, SPRITESTATEDATA1_FACINGDIRECTION
	add hl, bc
	ld [hl], a
	ld a, [de]
	inc de
	ld hl, SPRITESTATEDATA1_XSTEPVECTOR
	add hl, bc
	ld [hl], a
	dec hl
	dec hl
	ld a, [de]
	ld [hl], a
	inc de
	ld a, [de]
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], a
	cp $4
	jp z, ClefairyDoubleStep
	call AreThereAtLeastTwoStepsInClefairyFollowCommandBuffer
	jp c, FastClefairyFollow
	jp NormalClefairyFollow

ClefairyMovementCommandData:
	db  0,  0
	db  1,  3
	db  4,  0
	db -1,  3
	db  8, -1
	db  0,  3
	db 12,  1
	db  0,  3
	db  0,  0
	db  1,  4
	db  4,  0
	db -1,  4
	db  8, -1
	db  0,  4
	db 12,  1
	db  0,  4

ClefairyMovementState_Idle:
	call HideClefairyIfOffScreen
	ret c
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	dec [hl]
	jr nz, .skip
	push hl
	call GetClefairyFollowCommand
	pop hl
	cp $5
	jr nc, SelectRandomClefairyIdleAction
	ld [hl], $20
	call Random
	and $c
	ld hl, SPRITESTATEDATA1_FACINGDIRECTION
	add hl, bc
	ld [hl], a
.skip
	xor a
	ld hl, SPRITESTATEDATA1_INTRAANIMFRAMECOUNTER
	add hl, bc
	ld [hli], a
	ld [hl], a
	call UpdateClefairyWalkingSprite
	ret

CheckWalkAnimationDone:
	ld a, [wWalkCounter]
	and a
	ret z
	scf
	ret

ResetClefairyToProcessCommandState:
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld [hl], $10
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $1
	ret

SelectRandomClefairyIdleAction:
	ld hl, $0
	push af
	call Random
	ldh a, [hRandomAdd]
	and %11
	ld e, a
	ld d, $0
	ld hl, ClefairyIdleActionTable
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop af
	jp hl

ClefairyIdleActionTable:
	dw ClefairyHop
	dw ClefairyTwitch
	dw ClefairyLookSideToSide
	dw ClefairySpin

ClefairyHop:
	dec a
	add a
	add a
	and $c
	ld hl, SPRITESTATEDATA1_FACINGDIRECTION
	add hl, bc
	ld [hl], a
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $6
	xor a
	ld [wClefairySpriteStateYPixelOffset], a
	ld [wClefairySpriteStateXPixelOffset], a
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld [hl], $11
ClefairyMovementState_Hop:
	ld a, [wClefairySpriteStateYPixelOffset]
	ld e, a
	ld a, [wClefairySpriteStateXPixelOffset]
	ld d, a
	call CheckWalkAnimationDone
	jr c, AdjustClefairySpriteStatePixelOffsets
	call SetClefairyOverworldStateFlag2
	ld hl, SPRITESTATEDATA1_YPIXELS
	add hl, bc
	ld a, [hl]
	sub e
	ld e, a
	inc hl
	inc hl
	ld a, [hl]
	sub d
	ld d, a
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld a, [hl]
	dec a
	add a
	add LOW(ClefairySpriteStatePixelOffsets)
	ld l, a
	ld a, HIGH(ClefairySpriteStatePixelOffsets)
	adc 0
	ld h, a
	ld a, [hli]
	ld [wClefairySpriteStateYPixelOffset], a
	add e
	ld e, a
	ld a, [hl]
	ld [wClefairySpriteStateXPixelOffset], a
	add d
	ld d, a
	ld hl, SPRITESTATEDATA1_YPIXELS
	add hl, bc
	ld [hl], e
	inc hl
	inc hl
	ld [hl], d
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	dec [hl]
	ret nz
	jp ResetClefairyToProcessCommandState

AdjustClefairySpriteStatePixelOffsets:
	ld hl, SPRITESTATEDATA1_YPIXELS
	add hl, bc
	ld a, [hl]
	sub e
	ld [hl], a
	ASSERT SPRITESTATEDATA1_YPIXELS + 2 == SPRITESTATEDATA1_XPIXELS
	inc hl
	inc hl
	ld a, [hl]
	sub d
	ld [hl], a
	jp ResetClefairyToProcessCommandState

ClefairySpriteStatePixelOffsets:
	;  dy, dx
	db  0,  0
	db -2,  1
	db -4,  2
	db -2,  3
	db  0,  4
	db -2,  3
	db -4,  2
	db -2,  1
	db  0,  0
	db -2, -1
	db -4, -2
	db -2, -3
	db  0, -4
	db -2, -3
	db -4, -2
	db -2, -1
	db  0,  0

ClefairyTwitch:
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $7
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld [hl], $30
ClefairyMovementState_Twitch:
	call CheckWalkAnimationDone
	jp c, ResetClefairyToProcessCommandState
	call SetClefairyOverworldStateFlag2
	ld hl, SPRITESTATEDATA1_INTRAANIMFRAMECOUNTER
	add hl, bc
	ld a, [hl]
	inc a
	cp $8
	ld [hl], a
	jr nz, .skip
	xor a
	ld [hli], a
	ld a, [hl]
	inc a
	and %11
	ld [hl], a
.skip
	call UpdateClefairyWalkingSprite
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	dec [hl]
	ret nz
	jp ResetClefairyToProcessCommandState

ClefairyLookSideToSide:
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld [hl], $20
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $8
ClefairyMovementState_LookSideToSide:
	call CheckWalkAnimationDone
	jp c, ResetClefairyToProcessCommandState
	call SetClefairyOverworldStateFlag2
	ld hl, SPRITESTATEDATA1_INTRAANIMFRAMECOUNTER
	add hl, bc
	ld a, [hl]
	inc a
	cp $8
	ld [hl], a
	jr nz, .skip
	xor a
	ld [hli], a
	ld a, [hl]
	xor $1
	ld [hl], a
.skip
	call UpdateClefairyWalkingSprite
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	dec [hl]
	ret nz
	jp ResetClefairyToProcessCommandState

ClefairySpin:
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld [hl], $20
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $9
ClefairyMovementState_Spin:
	call CheckWalkAnimationDone
	jp c, ResetClefairyToProcessCommandState
	call SetClefairyOverworldStateFlag2
	ld hl, SPRITESTATEDATA1_INTRAANIMFRAMECOUNTER
	add hl, bc
	ld a, [hl]
	inc a
	cp $8
	ld [hl], a
	jr nz, .skip
	xor a
	ld [hl], a
	ld hl, SPRITESTATEDATA1_FACINGDIRECTION
	add hl, bc
	ld a, [hl]
	call .TurnClockwise
	ld [hl], a
.skip
	call UpdateClefairyWalkingSprite
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	dec [hl]
	ret nz
	jp ResetClefairyToProcessCommandState

.TurnClockwise:
	push hl
	ld hl, .Facings
	ld d, a
.loop
	ld a, [hli]
	cp d
	jr nz, .loop
	ld a, [hl]
	pop hl
	ret

.TurnCounterclockwise:
	push hl
	ld hl, .Facings_End
	ld d, a
.loop_
	ld a, [hld]
	cp d
	jr nz, .loop_
	ld a, [hl]
	pop hl
	ret

.Facings:
	db SPRITE_FACING_DOWN, SPRITE_FACING_LEFT, SPRITE_FACING_UP, SPRITE_FACING_RIGHT
	db SPRITE_FACING_DOWN, SPRITE_FACING_LEFT, SPRITE_FACING_UP, SPRITE_FACING_RIGHT
.Facings_End:

NormalClefairyFollow:
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld [hl], $8
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $3
	call AddClefairyStepVector
ClefairyMovementState_NormalFollow:
	call TryDoubleAddClefairyStepVectorToScreenPixelCoords
	call GetClefairyWalkingAnimationSpeed
	call UpdateClefairyWalkingSprite
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	dec [hl]
	ret nz
	call ResetClefairyStepVector
	call ComputeClefairyFacingDirection
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $1
	ret

FastClefairyFollow:
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld [hl], $4
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $5
	call AddClefairyStepVector
ClefairyMovementState_FastFollow:
	call DoubleAddClefairyStepVectorToScreenPixelCoords
	call GetClefairyWalkingAnimationSpeed
	call UpdateClefairyWalkingSprite
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	dec [hl]
	ret nz
	call ResetClefairyStepVector
	call ComputeClefairyFacingDirection
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $1
	ret

ClefairyDoubleStep:
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld [hl], $8
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $4
	call AddClefairyStepVector
	call AddClefairyStepVector
ClefairyMovementState_DoubleStep:
	call DoubleAddClefairyStepVectorToScreenPixelCoords
	call GetClefairyWalkingAnimationSpeed
	call UpdateClefairyWalkingSprite
	ld hl, SPRITESTATEDATA2_WALKANIMATIONCOUNTER + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	dec [hl]
	ret nz
	call ResetClefairyStepVector
	call ComputeClefairyFacingDirection
	ld hl, SPRITESTATEDATA1_MOVEMENTSTATUS
	add hl, bc
	ld [hl], $1
	ret

AddClefairyStepVector:
	ld hl, SPRITESTATEDATA1_YSTEPVECTOR
	add hl, bc
	ld e, [hl]
	inc hl
	inc hl
	ld d, [hl]
	ld hl, SPRITESTATEDATA2_MAPY + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld a, [hl]
	add e
	ld [hli], a
	ld a, [hl]
	add d
	ld [hl], a
	ret

TryDoubleAddClefairyStepVectorToScreenPixelCoords:
	ld a, [wWalkBikeSurfState]
	cp $1 ; biking
	jr nz, AddClefairyStepVectorToScreenPixelCoords
	ld a, [wMovementFlags]
	bit BIT_LEDGE_OR_FISHING, a
	jr nz, AddClefairyStepVectorToScreenPixelCoords
DoubleAddClefairyStepVectorToScreenPixelCoords:
	ld hl, SPRITESTATEDATA1_YSTEPVECTOR
	add hl, bc
	ld a, [hli]
	add a
	add a
	add [hl]
	ld [hli], a
	ld a, [hli]
	add a
	add a
	add [hl]
	ld [hl], a
	ret

AddClefairyStepVectorToScreenPixelCoords:
	ld hl, SPRITESTATEDATA1_YSTEPVECTOR
	add hl, bc
	ld a, [hli]
	add a
	add [hl]
	ld [hli], a
	ld a, [hli]
	add a
	add [hl]
	ld [hli], a
	ret

ResetClefairyStepVector:
	ld hl, SPRITESTATEDATA1_YSTEPVECTOR
	add hl, bc
	xor a
	ld [hli], a
	inc hl
	ld [hl], a
	ret

GetClefairyWalkingAnimationSpeed:
	call CompareClefairyHappinessTo80
	ld d, $2
	jr nc, .happy
	ld d, $5
.happy
	ld hl, SPRITESTATEDATA1_INTRAANIMFRAMECOUNTER
	add hl, bc
	ld a, [hl]
	inc a
	cp d
	jr nz, .dont_reset
	xor a
.dont_reset
	ld [hli], a
	ret nz
	ld a, [hl]
	inc a
	and $3
	ld [hl], a
	ret

UpdateClefairyWalkingSprite:
	ld a, [wClefairyOverworldStateFlags]
	bit 3, a
	jr nz, .uninitialized
	ld hl, SPRITESTATEDATA2_IMAGEBASEOFFSET + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld a, [hl]
	dec a
	swap a
	ld d, a
	ld a, [wMovementFlags]
	bit BIT_SPINNING, a
	jr nz, .copy_player
	ld hl, SPRITESTATEDATA1_FACINGDIRECTION
	add hl, bc
	ld a, [hl]
	or d
	ld d, a
	ld a, [wFontLoaded]
	bit BIT_FONT_LOADED, a
	jr z, .normal_get_sprite_index
	call HideClefairyIfOffScreen
	ret c
	jr .load_sprite_index

.normal_get_sprite_index
	ld hl, SPRITESTATEDATA1_ANIMFRAMECOUNTER
	add hl, bc
	ld a, d
	or [hl]
	ld d, a
.load_sprite_index
	ld hl, SPRITESTATEDATA1_IMAGEINDEX
	add hl, bc
	ld [hl], d
	ret

.uninitialized
	ld hl, SPRITESTATEDATA1_IMAGEINDEX
	add hl, bc
	ld [hl], $ff
	ret

.copy_player
	ld a, [wSpritePlayerStateData1ImageIndex]
	and $f
	or d
	ld [wSpriteClefairyStateData1ImageIndex], a
	ret

HideClefairyIfOffScreen:
	ld hl, SPRITESTATEDATA2_MAPY + wSpriteClefairyStateData2 - wSpriteClefairyStateData1
	add hl, bc
	ld a, [wYCoord]
	add $4
	cp [hl]
	jr nz, .on_screen
	inc hl
	ld a, [wXCoord]
	add $4
	cp [hl]
	jr nz, .on_screen
	ld hl, SPRITESTATEDATA1_IMAGEINDEX
	add hl, bc
	ld [hl], $ff
	scf
	ret

.on_screen
	and a
	ret

IsClefairyRightNextToPlayer:
	push bc
	push de
	push hl
	ld bc, wSpriteClefairyStateData1PictureID
	ld a, [wXCoord]
	add $4
	ld d, a
	ld a, [wYCoord]
	add $4
	ld e, a
	ld hl, wSpritePlayerStateData2MapY - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	sub e
	and a
	jr z, .equal
	cp $ff
	jr z, .one_away
	cp $1
	jr z, .one_away
	jr .bad

.one_away
	ld hl, wSpritePlayerStateData2MapX - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	sub d
	jr z, .good
	jr .bad

.equal
	ld hl, wSpritePlayerStateData2MapX - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	sub d
	cp $ff
	jr z, .good
	cp $1
	jr z, .good
	and a
	jr z, .good
	jr .bad

.good
	pop hl
	pop de
	pop bc
	scf
	ret

.bad
	pop hl
	pop de
	pop bc
	xor a
	ret

GetClefairyFacingDirectionAndReturnToE::
	call GetClefairyFacingDirection
	ld e, a
	ret

GetClefairyFacingDirection:
	ld bc, wSpriteClefairyStateData1PictureID
	ld a, [wXCoord]
	add $4
	ld d, a
	ld a, [wYCoord]
	add $4
	ld e, a
	ld hl, wSpritePlayerStateData2MapY - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	cp e
	jr z, .same_y
	jr nc, .facing_down
	ld a, SPRITE_FACING_UP
	ret

.facing_down
	ld a, SPRITE_FACING_DOWN
	ret

.same_y
	ld hl, wSpritePlayerStateData2MapX - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	cp d
	jr z, .standing
	jr nc, .facing_right
	ld a, SPRITE_FACING_LEFT
	ret

.facing_right
	ld a, SPRITE_FACING_RIGHT
	ret

.standing
	ld a, $ff ; standing
	ret

ClearClefairyFollowCommandBuffer:
	push bc
	ld hl, wClefairyFollowCommandBufferSize
	ld [hl], $ff
	inc hl
	ld bc, $10
	xor a
	call FillMemory
	pop bc
	ret

AppendClefairyFollowCommandToBuffer:
	ld hl, wClefairyFollowCommandBufferSize
	inc [hl]
	ld e, [hl]
	ld d, 0
	ld hl, wClefairyFollowCommandBuffer
	add hl, de
	ld [hl], a
	ret

RefreshClefairyFollow:
	call ClearClefairyFollowCommandBuffer
	call ComputeClefairyFollowCommand
	ret c
	call AppendClefairyFollowCommandToBuffer
	ret

ComputeClefairyFollowCommand:
	ld bc, wSpriteClefairyStateData1PictureID
	ld hl, wSpritePlayerStateData2MapY - wSpritePlayerStateData1
	add hl, bc
	ld a, [wYCoord]
	add $4
	sub [hl]
	jr z, .checkXCoord
	jr c, .pikaAbovePlayer
	call CheckAbsoluteValueLessThan2
	jr c, .return1
	ld a, $5
	and a
	ret

.return1
	ld a, $1
	and a
	ret

.pikaAbovePlayer
	call CheckAbsoluteValueLessThan2
	jr c, .return2
	ld a, $6
	and a
	ret

.return2
	ld a, $2
	and a
	ret

.checkXCoord
	ld hl, wSpritePlayerStateData2MapX - wSpritePlayerStateData1
	add hl, bc
	ld a, [wXCoord]
	add $4
	sub [hl]
	jr z, .ClefairyOnTopOfPlayer
	jr c, .pikaToLeftOfPlayer
	call CheckAbsoluteValueLessThan2
	jr c, .return4
	ld a, $8
	and a
	ret

.return4
	ld a, $4
	and a
	ret

.pikaToLeftOfPlayer
	call CheckAbsoluteValueLessThan2
	jr c, .return3
	ld a, $7
	and a
	ret

.return3
	ld a, $3
	and a
	ret

.ClefairyOnTopOfPlayer
	scf
	ret

CheckAbsoluteValueLessThan2:
	jr nc, .positive
	cpl
	inc a
.positive
	cp $2
	ret

QueueClefairyFollowCommand::
	call CheckIfClefairyCanFollow
	ret nc
	ld a, [wMovementFlags]
	bit BIT_LEDGE_OR_FISHING, a
	jr nz, .ledge_or_fishing
	call GetPlayerDirection
	ret c
	call AppendClefairyFollowCommandToBuffer
	ret

.ledge_or_fishing
	call ClefairyLedgeOrFishingDirection
	ret c
	call AppendClefairyFollowCommandToBuffer
	ret

CheckIfClefairyCanFollow:
	ld a, [wClefairyOverworldStateFlags]
	bit 5, a
	jr nz, .cannot_follow
	ld a, [wClefairyOverworldStateFlags]
	bit 7, a
	jr nz, .cannot_follow
	ld a, [wClefairySpawnStateFlags]
	bit BIT_CLEFAIRY_SPAWN_STARTER, a
	jr z, .cannot_follow
	ld a, [wWalkBikeSurfState]
	and a
	jr nz, .cannot_follow
	scf
	ret

.cannot_follow
	and a
	ret

GetPlayerDirection:
	xor a
	ld a, [wPlayerDirection]
	bit PLAYER_DIR_BIT_UP, a
	jr nz, .up
	bit PLAYER_DIR_BIT_DOWN, a
	jr nz, .down
	bit PLAYER_DIR_BIT_LEFT, a
	jr nz, .left
	bit PLAYER_DIR_BIT_RIGHT, a
	jr nz, .right
	scf
	ret

.up
	ld a, $2
	ret

.down
	ld a, $1
	ret

.left
	ld a, $3
	ret

.right
	ld a, $4
	ret

ClefairyLedgeOrFishingDirection:
	ld hl, wClefairyOverworldStateFlags
	bit 6, [hl]
	jr z, .check_direction
	res 6, [hl]
	ret

.check_direction
	set 6, [hl]
	xor a
	ld a, [wPlayerDirection]
	bit PLAYER_DIR_BIT_UP, a
	jr nz, .up
	bit PLAYER_DIR_BIT_DOWN, a
	jr nz, .down
	bit PLAYER_DIR_BIT_LEFT, a
	jr nz, .left
	bit PLAYER_DIR_BIT_RIGHT, a
	jr nz, .right
	scf
	ret

.up
	ld a, $6
	ret

.down
	ld a, $5
	ret

.left
	ld a, $7
	ret

.right
	ld a, $8
	ret

GetNextClefairyFollowCommand:
	ld hl, wClefairyFollowCommandBufferSize
	ld a, [hl]
	cp $ff
	jr z, .exit
	and a
	jr z, .exit
	dec [hl]
	ld e, a
	ld d, 0
	ld hl, wClefairyFollowCommandBuffer
	add hl, de
	inc e
	ld a, $ff
.loop
	ld d, [hl]
	ld [hld], a
	ld a, d
	dec e
	jr nz, .loop
	and a
	ret

.exit
	scf
	ret

ComputeClefairyFacingDirection::
	call GetClefairyFollowCommandIfBufferSizeNonzero
	and a
	jr z, .check_y
	dec a
	and $3
	add a
	add a
	jr .load

.check_y
	ld a, [wYCoord]
	add $4
	ld d, a
	ld a, [wXCoord]
	add $4
	ld e, a
	ld a, [wSpriteClefairyStateData2MapY]
	cp d
	jr z, .check_x
	ld a, SPRITE_FACING_DOWN
	jr c, .load
	ld a, SPRITE_FACING_UP
	jr .load

.check_x
	ld a, [wSpriteClefairyStateData2MapX]
	cp e
	jr z, .copy_from_player
	ld a, SPRITE_FACING_RIGHT
	jr c, .load
	ld a, SPRITE_FACING_LEFT
	jr .load

.copy_from_player
	ld a, [wSpritePlayerStateData1FacingDirection]
.load
	ld [wSpriteClefairyStateData1FacingDirection], a
	ret

GetClefairyFollowCommand:
	ld hl, wClefairyFollowCommandBufferSize
	ld a, [hl]
	cp -1
	jr z, .done
	ld e, a
	ld d, 0
	ld hl, wClefairyFollowCommandBuffer
	add hl, de
	ld a, [hl]
	ret

.done
	xor a
	ret

GetClefairyFollowCommandIfBufferSizeNonzero:
	ld hl, wClefairyFollowCommandBufferSize
	ld a, [hl]
	cp $ff
	jr z, .default
	and a
	jr z, .default
	ld e, a
	ld d, 0
	ld hl, wClefairyFollowCommandBuffer
	add hl, de
	ld a, [hl]
	ret

.default
	xor a
	ret

AreThereAtLeastTwoStepsInClefairyFollowCommandBuffer:
	ld a, [wClefairyFollowCommandBufferSize]
	cp $ff
	ret z
	cp $2
	jr nc, .set_carry
	and a
	ret

.set_carry
	scf
	ret

WillClefairySpawnOnTheScreen:
	ld h, HIGH(wSpriteStateData2)
	ldh a, [hCurrentSpriteOffset] ; If we're here, this can only be $f0
	add SPRITESTATEDATA2_MAPY
	ld l, a
	ld b, [hl]
	ld a, [wYCoord]
	cp b
	jr z, .same_y
	jr nc, .not_on_screen
	add (SCREEN_HEIGHT / 2) - 1
	cp b
	jr c, .not_on_screen
.same_y
	inc l
	ld b, [hl]
	ld a, [wXCoord]
	cp b
	jr z, .same_x
	jr nc, .not_on_screen
	add (SCREEN_WIDTH / 2) - 1
	cp b
	jr c, .not_on_screen
.same_x
	call .GetNPCCurrentTile
	ld d, $60
	ld a, [hli]
	ld e, a
	cp d
	jr nc, .not_on_screen
	ld a, [hld]
	cp d
	jr nc, .not_on_screen
	ld bc, -20
	add hl, bc
	ld a, [hli]
	cp d
	jr nc, .not_on_screen
	ld a, [hl]
	cp d
	jr c, .on_screen
.not_on_screen
	ld h, HIGH(wSpriteStateData1)
	ldh a, [hCurrentSpriteOffset]
	add SPRITESTATEDATA1_IMAGEINDEX
	ld l, a
	ld [hl], $ff
	scf
	jr .return

.on_screen
	ld h, HIGH(wSpriteStateData2)
	ldh a, [hCurrentSpriteOffset]
	add SPRITESTATEDATA2_GRASSPRIORITY
	ld l, a
	ld a, [wGrassTile]
	cp e
	ld a, $0
	jr nz, .priority
	ld a, $80
.priority
	ld [hl], a
	and a
.return
	ret

.GetNPCCurrentTile:
	ld h, HIGH(wSpriteStateData1)
	ldh a, [hCurrentSpriteOffset]
	add SPRITESTATEDATA1_YPIXELS
	ld l, a
	ld a, [hli]
	add $4
	and $f0
	srl a
	ld c, a
	ld b, $0
	inc l
	ld a, [hl]
	add $2
	srl a
	srl a
	srl a
	add SCREEN_WIDTH
	ld d, 0
	ld e, a
	ld hl, wTileMap
REPT 5
	add hl, bc
ENDR
	add hl, de
	ret

CompareClefairyHappinessTo80:
; preserves a and bc
	push bc
	push af
	ld a, [wClefairyHappiness]
	cp 80
	pop bc
	ld a, b
	pop bc
	ret
