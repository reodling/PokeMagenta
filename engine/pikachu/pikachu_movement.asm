ApplyClefairyMovementData_::
	ld a, b
	ld [wClefairyMovementScriptBank], a
	ld a, l
	ld [wClefairyMovementScriptAddress], a
	ld a, h
	ld [wClefairyMovementScriptAddress + 1], a
	call .SwapSpriteStateData
.loop
	call LoadClefairyMovementCommandData
	jr nc, .done
	call ExecuteClefairyMovementCommand
	jr .loop

.done
	call .SwapSpriteStateData
	call DelayFrame
	ret

.SwapSpriteStateData:
	ld a, [wUpdateSpritesEnabled]
	push af
	ld a, $ff
	ld [wUpdateSpritesEnabled], a
	push hl
	push de
	push bc

	ld hl, wSpritePlayerStateData1
	ld de, wSpriteClefairyStateData1
	ld c, $10
	call .SwapBytes

	ld hl, wSpritePlayerStateData2
	ld de, wSpriteClefairyStateData2
	ld c, $10
	call .SwapBytes

	pop bc
	pop de
	pop hl
	pop af
	ld [wUpdateSpritesEnabled], a
	ret

.SwapBytes:
	ld b, [hl]
	ld a, [de]
	ld [hli], a
	ld a, b
	ld [de], a
	inc de
	dec c
	jr nz, .SwapBytes
	ret

LoadClefairyMovementCommandData:
	call GetClefairyMovementScriptByte
	cp $3f
	ret z
	ld c, a
	ld b, 0
	ld hl, ClefairyMovementDatabase
	add hl, bc
	add hl, bc
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld [wCurCLEFMovementFunc1], a
	ld a, [hli]
	cp $80
	jr nz, .no_param
	call GetClefairyMovementScriptByte
.no_param
	ld [wCurCLEFMovementParam1], a
	ld a, [hli]
	ld [wCurCLEFMovementFunc2], a
	ld a, [hli]
	cp $80
	jr nz, .no_param2
	call GetClefairyMovementScriptByte
.no_param2
	ld [wCurCLEFMovementParam2], a
	xor a
	ld [wCurCLEFMovementUnusedByte], a
	scf
	ret

ExecuteClefairyMovementCommand:
	xor a
	ld [wClefairyMovementFlags], a
	ld [wClefairyStepTimer], a
	ld [wClefairyStepSubtimer], a
	ld a, [wSpritePlayerStateData2GrassPriority]
	push af
.loop
	ld bc, wSpritePlayerStateData1 ; Currently holds Clefairy's sprite state data
	ld a, [wCurCLEFMovementFunc1]
	ld hl, CLEFMovementFunc1Jumptable
	call .JumpTable
	ld a, [wCurCLEFMovementFunc2]
	ld hl, CLEFMovementFunc2Jumptable
	call .JumpTable
	call GetCoordsForClefairyShadow
	call AnimateClefairyShadow
	call DelayFrame
	call DelayFrame
	ld hl, wClefairyMovementFlags
	bit 7, [hl]
	jr z, .loop
	pop af
	ld [wSpritePlayerStateData2GrassPriority], a
	scf
	ret

.JumpTable:
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

GetCoordsForClefairyShadow:
	ld hl, wSpritePlayerStateData1ImageIndex - wSpritePlayerStateData1
	add hl, bc
	ld a, [wCurCLEFMovementSpriteImageIdx]
	ld [hl], a
	ld a, [wPikaSpriteY]
	ld d, a
	ld a, [wClefairyMovementYOffset]
	add d
	ld hl, wSpritePlayerStateData1YPixels - wSpritePlayerStateData1
	add hl, bc
	ld [hl], a
	ld a, [wPikaSpriteX]
	ld d, a
	ld a, [wClefairyMovementXOffset]
	add d
	ld hl, wSpritePlayerStateData1XPixels - wSpritePlayerStateData1
	add hl, bc
	ld [hl], a
	ld hl, wClefairyMovementFlags
	bit 6, [hl]
	ret z
	ld hl, wSpritePlayerStateData2GrassPriority - wSpritePlayerStateData1
	add hl, bc
	ld [hl], 0
	ret

AnimateClefairyShadow:
	ld hl, wClefairyMovementFlags
	bit 6, [hl]
	res 6, [hl]
	ld hl, wMovementFlags
	res BIT_LEDGE_OR_FISHING, [hl]
	ret z
	set BIT_LEDGE_OR_FISHING, [hl]
	call LoadClefairyShadowOAMData
	ret

ClefairyMovementDatabase:
	db $01, 1 - 1, $00, 1 - 1 ; $00 start

	db $03, $80, $01, 1 - 1 ; $01
	db $04, $80, $01, 1 - 1 ; $02
	db $05, $80, $01, 1 - 1 ; $03
	db $06, $80, $01, 1 - 1 ; $04
	db $07, $80, $01, 1 - 1 ; $05
	db $08, $80, $01, 1 - 1 ; $06
	db $09, $80, $01, 1 - 1 ; $07
	db $0a, $80, $01, 1 - 1 ; $08

	db $03, $80, $06, 1 - 1 ; $09
	db $04, $80, $06, 1 - 1 ; $0a
	db $05, $80, $06, 1 - 1 ; $0b
	db $06, $80, $06, 1 - 1 ; $0c
	db $07, $80, $06, 1 - 1 ; $0d
	db $08, $80, $06, 1 - 1 ; $0e
	db $09, $80, $06, 1 - 1 ; $0f
	db $0a, $80, $06, 1 - 1 ; $10

	db $03, $80, $03, $80 ; $11
	db $04, $80, $03, $80 ; $12
	db $05, $80, $03, $80 ; $13
	db $06, $80, $03, $80 ; $14
	db $07, $80, $03, $80 ; $15
	db $08, $80, $03, $80 ; $16
	db $09, $80, $03, $80 ; $17
	db $0a, $80, $03, $80 ; $18

	db $03, $80, $07, $80 ; $19
	db $04, $80, $07, $80 ; $1a
	db $05, $80, $07, $80 ; $1b
	db $06, $80, $07, $80 ; $1c

	db $0b, (1 << 5) | 8 - 1, $02, 1 - 1 ; $1d step down
	db $0c, (1 << 5) | 8 - 1, $02, 1 - 1 ; $1e step up
	db $0d, (1 << 5) | 8 - 1, $02, 1 - 1 ; $1f step left
	db $0e, (1 << 5) | 8 - 1, $02, 1 - 1 ; $20 step right
	db $0f, (1 << 5) | 8 - 1, $02, 1 - 1 ; $21 step down left
	db $10, (1 << 5) | 8 - 1, $02, 1 - 1 ; $22 step down right
	db $11, (1 << 5) | 8 - 1, $02, 1 - 1 ; $23 step up left
	db $12, (1 << 5) | 8 - 1, $02, 1 - 1 ; $24 step up right

	db $0b, 16 - 1, $02, 1 - 1 ; $25 slide down
	db $0c, 16 - 1, $02, 1 - 1 ; $26 slide up
	db $0d, 16 - 1, $02, 1 - 1 ; $27 slide left
	db $0e, 16 - 1, $02, 1 - 1 ; $28 slide right
	db $0f, 16 - 1, $02, 1 - 1 ; $29 slide down left
	db $10, 16 - 1, $02, 1 - 1 ; $2a slide down right
	db $11, 16 - 1, $02, 1 - 1 ; $2b slide up left
	db $12, 16 - 1, $02, 1 - 1 ; $2c slide up right

	db $0b, 16 - 1, $08, (1 << 4) | 8 - 1 ; $2d hop down
	db $0c, 16 - 1, $08, (1 << 4) | 8 - 1 ; $2e hop up
	db $0d, 16 - 1, $08, (1 << 4) | 8 - 1 ; $2f hop left
	db $0e, 16 - 1, $08, (1 << 4) | 8 - 1 ; $30 hop right
	db $0f, 16 - 1, $08, (1 << 4) | 8 - 1 ; $31 hop down left
	db $10, 16 - 1, $08, (1 << 4) | 8 - 1 ; $32 hop down right
	db $11, 16 - 1, $08, (1 << 4) | 8 - 1 ; $33 hop up left
	db $12, 16 - 1, $08, (1 << 4) | 8 - 1 ; $34 hop up right

	db $13, 16 - 1, $06, 1 - 1 ; $35 look down
	db $14, 16 - 1, $06, 1 - 1 ; $36 look up
	db $15, 16 - 1, $06, 1 - 1 ; $37 look left
	db $16, 16 - 1, $06, 1 - 1 ; $38 look right

	db $02, $80, $04, 1 - 1 ; $39
	db $02, $80, $05, 1 - 1 ; $3a
	db $02, $80, $03, $80 ; $3b
	db $02, $80, $07, $80 ; $3c
	db $02, $80, $09, $80 ; $3d
	db $02, $80, $06, 1 - 1 ; $3e

CLEFMovementFunc1Jumptable:
	dw CLEFMovementFunc1_EndCommand_ ; 00
	dw CLEFMovementFunc1_LoadClefairyCurrentPosition ; 01
	dw CLEFMovementFunc1_DelayFrames ; 02
	dw CLEFMovementFunc1_WalkInCurrentFacingDirection ; 03
	dw CLEFMovementFunc1_WalkInOppositeFacingDirection ; 04
	dw CLEFMovementFunc1_StepTurningCounterclockwise ; 05
	dw CLEFMovementFunc1_StepTurningClockwise ; 06
	dw CLEFMovementFunc1_StepForwardLeft ; 07
	dw CLEFMovementFunc1_StepForwardRight ; 08
	dw CLEFMovementFunc1_StepBackwardLeft ; 09
	dw CLEFMovementFunc1_StepBackwardRight ; 0a
	dw CLEFMovementFunc1_MoveDown ; 0b
	dw CLEFMovementFunc1_MoveUp ; 0c
	dw CLEFMovementFunc1_MoveLeft ; 0d
	dw CLEFMovementFunc1_MoveRight ; 0e
	dw CLEFMovementFunc1_MoveDownLeft ; 0f
	dw CLEFMovementFunc1_MoveDownRight ; 10
	dw CLEFMovementFunc1_MoveUpLeft ; 11
	dw CLEFMovementFunc1_MoveUpRight ; 12
	dw CLEFMovementFunc1_LookDown ; 13
	dw CLEFMovementFunc1_LookUp ; 14
	dw CLEFMovementFunc1_LookLeft ; 15
	dw CLEFMovementFunc1_LookRight ; 16
	dw CLEFMovementFunc1_EndCommand_ ; 17

CLEFMovementFunc1_EndCommand:
	ld a, [wClefairyMovementFlags]
	set 7, a
	ld [wClefairyMovementFlags], a
	ret

CLEFMovementFunc1_EndCommand_:
	call CLEFMovementFunc1_EndCommand
	ret

CLEFMovementFunc1_LoadClefairyCurrentPosition:
	ld hl, wSpritePlayerStateData1YPixels - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	ld [wPikaSpriteY], a
	ld hl, wSpritePlayerStateData1XPixels - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	ld [wPikaSpriteX], a
	xor a
	ld [wClefairyMovementYOffset], a
	ld [wClefairyMovementXOffset], a
	call CLEFMovementFunc1_EndCommand
	ret

CLEFMovementFunc1_DelayFrames:
	call CheckClefairyStepTimer1
	ret nz
	call CLEFMovementFunc1_EndCommand
	ret

CLEFMovementFunc1_WalkInCurrentFacingDirection:
	call GetClefairyFacing
	jr CLEFMovementFunc1_ApplyStepVector

CLEFMovementFunc1_WalkInOppositeFacingDirection:
	call GetClefairyFacing
	xor %100
	jr CLEFMovementFunc1_ApplyStepVector

CLEFMovementFunc1_StepTurningCounterclockwise:
	call GetClefairyFacing
	ld hl, .Data
	call CLEFMovementFunc1_GetNextFacing
	jr CLEFMovementFunc1_ApplyStepVector

.Data:
	db SPRITE_FACING_DOWN,  CLEFSTEPDIR_RIGHT << 2
	db SPRITE_FACING_UP,    CLEFSTEPDIR_LEFT << 2
	db SPRITE_FACING_LEFT,  CLEFSTEPDIR_DOWN << 2
	db SPRITE_FACING_RIGHT, CLEFSTEPDIR_UP << 2
	db $ff

CLEFMovementFunc1_StepTurningClockwise:
	call GetClefairyFacing
	ld hl, .Data
	call CLEFMovementFunc1_GetNextFacing
	jr CLEFMovementFunc1_ApplyStepVector

.Data:
	db SPRITE_FACING_DOWN,  CLEFSTEPDIR_LEFT << 2
	db SPRITE_FACING_UP,    CLEFSTEPDIR_RIGHT << 2
	db SPRITE_FACING_LEFT,  CLEFSTEPDIR_UP << 2
	db SPRITE_FACING_RIGHT, CLEFSTEPDIR_DOWN << 2
	db $ff

CLEFMovementFunc1_StepForwardLeft:
	call GetClefairyFacing
	ld hl, .Data
	call CLEFMovementFunc1_GetNextFacing
	jr CLEFMovementFunc1_ApplyStepVector

.Data:
	db SPRITE_FACING_DOWN,  CLEFSTEPDIR_DOWN_RIGHT << 2
	db SPRITE_FACING_UP,    CLEFSTEPDIR_UP_LEFT << 2
	db SPRITE_FACING_LEFT,  CLEFSTEPDIR_DOWN_LEFT << 2
	db SPRITE_FACING_RIGHT, CLEFSTEPDIR_UP_RIGHT << 2

CLEFMovementFunc1_StepForwardRight:
	call GetClefairyFacing
	ld hl, .Data
	call CLEFMovementFunc1_GetNextFacing
	jr CLEFMovementFunc1_ApplyStepVector

.Data:
	db SPRITE_FACING_DOWN,  CLEFSTEPDIR_DOWN_LEFT << 2
	db SPRITE_FACING_UP,    CLEFSTEPDIR_UP_RIGHT << 2
	db SPRITE_FACING_LEFT,  CLEFSTEPDIR_UP_LEFT << 2
	db SPRITE_FACING_RIGHT, CLEFSTEPDIR_DOWN_RIGHT << 2

CLEFMovementFunc1_StepBackwardLeft:
	call GetClefairyFacing
	ld hl, .Data
	call CLEFMovementFunc1_GetNextFacing
	jr CLEFMovementFunc1_ApplyStepVector

.Data:
	db SPRITE_FACING_DOWN,  CLEFSTEPDIR_UP_RIGHT << 2
	db SPRITE_FACING_UP,    CLEFSTEPDIR_DOWN_LEFT << 2
	db SPRITE_FACING_LEFT,  CLEFSTEPDIR_DOWN_RIGHT << 2
	db SPRITE_FACING_RIGHT, CLEFSTEPDIR_UP_LEFT << 2

CLEFMovementFunc1_StepBackwardRight:
	call GetClefairyFacing
	ld hl, .Data
	call CLEFMovementFunc1_GetNextFacing
	jr CLEFMovementFunc1_ApplyStepVector

.Data:
	db SPRITE_FACING_DOWN,  CLEFSTEPDIR_UP_LEFT << 2
	db SPRITE_FACING_UP,    CLEFSTEPDIR_DOWN_RIGHT << 2
	db SPRITE_FACING_LEFT,  CLEFSTEPDIR_UP_RIGHT << 2
	db SPRITE_FACING_RIGHT, CLEFSTEPDIR_DOWN_LEFT << 2

CLEFMovementFunc1_ApplyStepVector:
	rrca
	rrca
	and $7
	ld e, a
	call GetClefairyStepVectorMagnitude
	ld d, a
	call UpdateClefairyPosition
	call CheckClefairyStepTimer1
	ret nz
	call CLEFMovementFunc1_EndCommand
	ret

CLEFMovementFunc1_GetNextFacing:
	push de
	ld d, a
.loop
	ld a, [hli]
	cp d
	jr z, .found
	inc hl
	cp $ff
	jr nz, .loop
	pop de
	ret

.found
	ld a, [hl]
	pop de
	scf
	ret

CLEFMovementFunc1_MoveDown:
	ld a, CLEFSTEPDIR_DOWN
	jr CLEFMovementFunc1_ApplyFacingAndMove

CLEFMovementFunc1_MoveUp:
	ld a, CLEFSTEPDIR_UP
	jr CLEFMovementFunc1_ApplyFacingAndMove

CLEFMovementFunc1_MoveLeft:
	ld a, CLEFSTEPDIR_LEFT
	jr CLEFMovementFunc1_ApplyFacingAndMove

CLEFMovementFunc1_MoveRight:
	ld a, CLEFSTEPDIR_RIGHT
	jr CLEFMovementFunc1_ApplyFacingAndMove

CLEFMovementFunc1_MoveDownLeft:
	ld e, CLEFSTEPDIR_DOWN_LEFT
	jr CLEFMovementFunc1_MoveDiagonally

CLEFMovementFunc1_MoveDownRight:
	ld e, CLEFSTEPDIR_DOWN_RIGHT
	jr CLEFMovementFunc1_MoveDiagonally

CLEFMovementFunc1_MoveUpLeft:
	ld e, CLEFSTEPDIR_UP_LEFT
	jr CLEFMovementFunc1_MoveDiagonally

CLEFMovementFunc1_MoveUpRight:
	ld e, CLEFSTEPDIR_UP_RIGHT
	jr CLEFMovementFunc1_MoveDiagonally

CLEFMovementFunc1_ApplyFacingAndMove:
	ld e, a
	call SetClefairyFacing
CLEFMovementFunc1_MoveDiagonally:
	call GetClefairyStepVectorMagnitude
	ld d, a
	push de
	call UpdateClefairyPosition
	pop de
	call CheckClefairyStepTimer1
	ret nz
	ld a, e
	call ApplyClefairyStepVector
	call CLEFMovementFunc1_EndCommand
	ret

CLEFMovementFunc1_LookDown:
	ld a, CLEFSTEPDIR_DOWN
	jr CLEFMovementFunc1_ApplyFacing

CLEFMovementFunc1_LookUp:
	ld a, CLEFSTEPDIR_UP
	jr CLEFMovementFunc1_ApplyFacing

CLEFMovementFunc1_LookLeft:
	ld a, CLEFSTEPDIR_LEFT
	jr CLEFMovementFunc1_ApplyFacing

CLEFMovementFunc1_LookRight:
	ld a, CLEFSTEPDIR_RIGHT
	jr CLEFMovementFunc1_ApplyFacing

CLEFMovementFunc1_ApplyFacing:
	call SetClefairyFacing
	call CLEFMovementFunc1_EndCommand
	ret

UpdateClefairyPosition:
	push de
	ld d, 0
	ld hl, .Jumptable
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop de
	ld a, d
	jp hl

.Jumptable:
	dw .Down
	dw .Up
	dw .Left
	dw .Right
	dw .DownLeft
	dw .DownRight
	dw .UpLeft
	dw .UpRight

.Down:
	ld d, 0
	ld e, a
	jr .ApplyVector

.Up:
	ld d, 0
	cpl
	inc a
	ld e, a
	jr .ApplyVector

.Left:
	cpl
	inc a
	ld d, a
	ld e, 0
	jr .ApplyVector

.Right:
	ld d, a
	ld e, 0
	jr .ApplyVector

.DownLeft:
	ld e, a
	cpl
	inc a
	ld d, a
	jr .ApplyVector

.DownRight:
	ld e, a
	ld d, a
	jr .ApplyVector

.UpLeft:
	cpl
	inc a
	ld e, a
	ld d, a
	jr .ApplyVector

.UpRight:
	ld d, a
	cpl
	inc a
	ld e, a
	jr .ApplyVector

.ApplyVector:
	ld a, [wPikaSpriteX]
	add d
	ld [wPikaSpriteX], a
	ld a, [wPikaSpriteY]
	add e
	ld [wPikaSpriteY], a
	ret

CLEFMovementFunc2Jumptable:
	dw CLEFMovementFunc2_ResetFrameCounterAndFaceCurrent ; 0
	dw CLEFMovementFunc2_UpdateSpriteImageIdxWithPreviousImageIdxDirection ; 1
	dw CLEFMovementFunc2_UpdateSpriteImageIdxWithFacing ; 2
	dw CLEFMovementFunc2_TurnParameter ; 3
	dw CLEFMovementFunc2_TurnClockwise ; 4
	dw CLEFMovementFunc2_TurnCounterClockwise ; 5
	dw CLEFMovementFunc2_CopySpriteImageIdxDirectionToSpriteImageIdx ; 6
	dw CLEFMovementFunc2_UpdateJumpWithPreviousImageIdxDirection ; 7
	dw CLEFMovementFunc2_UpdateJumpWithFacing ; 8
	dw CLEFMovementFunc2_CopyFacingToJump ; 9
	dw CLEFMovementFunc2_nop ; 10

CLEFMovement_SetSpawnShadow:
	ld hl, wClefairyMovementFlags
	set 6, [hl]
	ret

CLEFMovementFunc2_ResetFrameCounterAndFaceCurrent:
	ld hl, wSpritePlayerStateData1IntraAnimFrameCounter - wSpritePlayerStateData1
	add hl, bc
	xor a
	ld [hli], a
	ld [hl], a
	call CLEFMovementFunc2_GetImageBaseOffset
	ld d, a
	call GetClefairyFacing
	or d
	ld [wCurCLEFMovementSpriteImageIdx], a
	ret

CLEFMovementFunc2_nop:
	ret

CLEFMovementFunc2_CopySpriteImageIdxDirectionToSpriteImageIdx:
	call CLEFMovementFunc2_GetImageBaseOffset
	ld d, a
	call CLEFMovementFunc2_GetSpriteImageIdxDirection
	or d
	ld [wCurCLEFMovementSpriteImageIdx], a
	ret

CLEFMovementFunc2_UpdateSpriteImageIdxWithFacing:
	call CLEFMovementFunc2_GetImageBaseOffset
	ld d, a
	call GetClefairyFacing
	or d
	ld d, a
	jr CLEFMovementFunc2_UpdateSpriteImageIdx

CLEFMovementFunc2_UpdateSpriteImageIdxWithPreviousImageIdxDirection:
	call CLEFMovementFunc2_GetImageBaseOffset
	ld d, a
	call CLEFMovementFunc2_GetSpriteImageIdxDirection
	or d
	ld d, a
CLEFMovementFunc2_UpdateSpriteImageIdx:
	ld hl, wSpritePlayerStateData1AnimFrameCounter - wSpritePlayerStateData1
	add hl, bc
	call CheckClefairyStepTimer2 ; does not preserve hl
	jr nz, .skip
	inc [hl]
.skip
	ld a, [hl]
	rrca
	rrca
	and 3
	or d
	ld [wCurCLEFMovementSpriteImageIdx], a
	ret

CLEFMovementFunc2_UpdateJumpWithFacing:
	call GetClefairyFacing
	ld d, a
	jr CLEFMovementFunc2_UpdateJump

CLEFMovementFunc2_UpdateJumpWithPreviousImageIdxDirection:
	call CLEFMovementFunc2_GetSpriteImageIdxDirection
	ld d, a
CLEFMovementFunc2_UpdateJump:
	call CLEFMovementFunc2_GetImageBaseOffset
	or d
	ld d, a
	call CLEFMovementFunc2_Timer
	or d
	ld [wCurCLEFMovementSpriteImageIdx], a
	call CLEFMovementFunc_Sine
	ld [wClefairyMovementYOffset], a
	and a
	ret z
	call CLEFMovement_SetSpawnShadow
	ret

CLEFMovementFunc2_CopyFacingToJump:
	call GetClefairyFacing
	ld d, a
	call CLEFMovementFunc2_GetImageBaseOffset
	or d
	ld [wCurCLEFMovementSpriteImageIdx], a
	call CLEFMovementFunc_Sine
	ld [wClefairyMovementYOffset], a
	ret

CLEFMovementFunc2_TurnParameter:
	ld a, [wCurCLEFMovementParam2]
	and $40
	cp $40
	jr z, CLEFMovementFunc2_TurnClockwise
	jr CLEFMovementFunc2_TurnCounterClockwise

CLEFMovementFunc2_TurnClockwise:
	call CLEFMovementFunc2_GetSpriteImageIdxDirection
	ld d, a
	call CheckClefairyStepTimer2
	jr nz, .skip
	ld hl, CLEFMovement_FacingDirections
.loop
	ld a, [hli]
	cp d
	jr nz, .loop
	ld d, [hl]
.skip
	call CLEFMovementFunc2_GetImageBaseOffset
	or d
	ld [wCurCLEFMovementSpriteImageIdx], a
	ret

CLEFMovementFunc2_TurnCounterClockwise:
	call CLEFMovementFunc2_GetSpriteImageIdxDirection
	ld d, a
	call CheckClefairyStepTimer2
	jr nz, .skip
	ld hl, CLEFMovement_FacingDirectionsEnd
.loop
	ld a, [hld]
	cp d
	jr nz, .loop
	ld d, [hl]
.skip
	call CLEFMovementFunc2_GetImageBaseOffset
	or d
	ld [wCurCLEFMovementSpriteImageIdx], a
	ret

CLEFMovement_FacingDirections:
	db SPRITE_FACING_DOWN
	db SPRITE_FACING_LEFT
	db SPRITE_FACING_UP
	db SPRITE_FACING_RIGHT
	db SPRITE_FACING_DOWN
CLEFMovement_FacingDirectionsEnd:

CLEFMovementFunc2_Timer:
	push hl
	ld hl, wSpritePlayerStateData1IntraAnimFrameCounter - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	inc a
	and $3
	ld [hli], a
	jr nz, .load_pop
	ld a, [hl]
	inc a
	and $3
	ld [hl], a
.load_pop
	ld a, [hl]
	pop hl
	ret

CLEFMovementFunc2_GetImageBaseOffset:
	push hl
	ld hl, wSpritePlayerStateData2ImageBaseOffset - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	dec a
	swap a
	pop hl
	ret

CLEFMovementFunc2_GetSpriteImageIdxDirection:
	push hl
	ld hl, wSpritePlayerStateData1ImageIndex - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	and $c
	pop hl
	ret

GetClefairyFacing:
	push hl
	ld hl, wSpritePlayerStateData1FacingDirection - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	and $c
	pop hl
	ret

SetClefairyFacing:
	push hl
	ld hl, wSpritePlayerStateData1FacingDirection - wSpritePlayerStateData1
	add hl, bc
	add a
	add a
	and $c
	ld [hl], a
	pop hl
	ret

CheckClefairyStepTimer1:
	ld hl, wClefairyStepTimer
	inc [hl]
	ld a, [wCurCLEFMovementParam1]
	and $1f
	inc a
	cp [hl]
	ret nz
	ld [hl], 0
	ret

GetClefairyStepVectorMagnitude:
	; *XX*****
	ld a, [wCurCLEFMovementParam1]
	swap a
	rrca
	and $3
	inc a
	ret

CheckClefairyStepTimer2:
	ld hl, wClefairyStepSubtimer
	inc [hl]
	ld a, [wCurCLEFMovementParam2]
	and $f
	inc a
	cp [hl]
	ret nz
	ld [hl], 0
	ret

CLEFMovementFunc_Sine:
	call .GetArgument
	ld a, [wClefairyStepSubtimer]
	add e
	ld [wClefairyStepSubtimer], a
	add $20
	ld e, a
	push hl
	push bc
	call Sine_e
	pop bc
	pop hl
	ret

.GetArgument:
	ld a, [wCurCLEFMovementParam2]
	and $f
	inc a
	ld d, a
	ld a, [wCurCLEFMovementParam2]
	swap a
	and $7
	ld e, a
	ld a, 1
	jr z, .okay
.loop
	add a
	dec e
	jr nz, .loop
.okay
	ld e, a
	ret

ApplyClefairyStepVector:
	push bc
	ld c, a
	ld b, 0
	ld hl, .StepVectors
	add hl, bc
	add hl, bc
	ld d, [hl]
	inc hl
	ld e, [hl]
	pop bc
	ld hl, wSpritePlayerStateData2MapY - wSpritePlayerStateData1
	add hl, bc
	ld a, [hl]
	add e
	ld [hli], a
	ld a, [hl]
	add d
	ld [hl], a
	ret

.StepVectors:
	db  0,  1
	db  0, -1
	db -1,  0
	db  1,  0
	db -1,  1
	db  1,  1
	db -1, -1
	db  1, -1

LoadClefairyShadowOAMData:
	push bc
	push de
	push hl

	ld bc, wShadowOAMSprite36
	ld a, [wPikaSpriteY]
	ld e, a
	ld a, [wPikaSpriteX]
	ld d, a
	ld hl, .OAMData
	call .LoadOAMData

	pop hl
	pop de
	pop bc
	ret

.OAMData:
	db 2
	db $0c, $00, $ff, 0
	db $0c, $08, $ff, OAM_XFLIP

.LoadOAMData:
	ld a, e
	add $10
	ld e, a
	ld a, d
	add $8
	ld d, a
	ld a, [hli]
.loop
	push af
	ld a, [hli]
	add e
	ld [bc], a
	inc bc
	ld a, [hli]
	add d
	ld [bc], a
	inc bc
	ld a, [hli]
	ld [bc], a
	inc bc
	ld a, [hli]
	ld [bc], a
	inc bc
	pop af
	dec a
	jr nz, .loop
	ret

LoadPikachuShadowIntoVRAM::
	ld hl, vNPCSprites2 + $7f * $10
	ld de, LedgeHoppingShadowGFX_3F
	lb bc, BANK(LedgeHoppingShadowGFX_3F), (LedgeHoppingShadowGFX_3FEnd - LedgeHoppingShadowGFX_3F) / 8
	jp CopyVideoDataDoubleAlternate

LedgeHoppingShadowGFX_3F:
INCBIN "gfx/overworld/shadow.1bpp"
LedgeHoppingShadowGFX_3FEnd:

LoadClefairyBallIconIntoVRAM:
	ld hl, vNPCSprites2 + $7e * $10
	ld de, OverworldClefairyBallGFX
	lb bc, BANK(OverworldClefairyBallGFX), 1
	jp CopyVideoDataDoubleAlternate

LoadOverworldClefairyBallGFX: ; unreferenced
	ld hl, vNPCSprites + $c * $10
	ld a, 3
.loop
	push af
	push hl
	ld de, OverworldClefairyBallGFX
	lb bc, BANK(OverworldClefairyBallGFX), 4
	call CopyVideoDataAlternate
	pop hl
	ld de, 4 * $10
	add hl, de
	pop af
	dec a
	jr nz, .loop
	ret

OverworldClefairyBallGFX:
INCBIN "gfx/overworld/pikachu_ball.2bpp"

LoadClefairySpriteIntoVRAM:
	ld de, ClefairySprite
	lb bc, BANK(ClefairySprite), 6 ; ClefairySprite is 12 tiles (6 double-tiles)
	ld hl, vNPCSprites + $c * $10
	push bc
	call CopyVideoDataAlternate
	ld de, ClefairySprite + $c * $10
	ld hl, vNPCSprites2 + $c * $10
	ldh a, [hClefairySpriteVRAMOffset]
	and a
	jr z, .load
	ld de, ClefairySprite + $c * $10
	ld hl, vNPCSprites2 + $4c * $10
.load
	pop bc
	call CopyVideoDataAlternate
	call LoadPikachuShadowIntoVRAM
	call LoadClefairyBallIconIntoVRAM
	ret

ClefairyPewterPokecenterCheck:
	ld a, [wCurMap]
	cp PEWTER_POKECENTER
	ret nz
	call EnableClefairyFollowingPlayer
	call StarterClefairyEmotionCommand_turnawayfromplayer
	ret

ClefairyFanClubCheck:
	ld a, [wCurMap]
	cp POKEMON_FAN_CLUB
	ret nz
	call EnableClefairyFollowingPlayer
	call StarterClefairyEmotionCommand_turnawayfromplayer
	ret

ClefairyBillsHouseCheck:
	ld a, [wCurMap]
	cp BILLS_HOUSE
	ret nz
	call EnableClefairyFollowingPlayer
	ret

Clefairy_LoadCurrentMapViewUpdateSpritesAndDelay3:
	call LoadCurrentMapView
	call UpdateSprites
	call Delay3
	ret

Cosine_e: 
	ld a, e
	add $10
	jr Wave_e

Sine_e:
	ld a, e
Wave_e:
	and $3f ; wrap the 64-step full sine cycle
	cp $20 ; the second half-cycle is negative
	jr nc, .positive
	call .GetSine
	ld a, h
	ret

.positive
	and $1f ; index the 32-entry half-wave table
	call .GetSine
	ld a, h
	cpl
	inc a
	ret

.GetSine:
	ld e, a
	ld a, d
	ld d, 0
	ld hl, .SineWave
	add hl, de
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, 0
.loop
	srl a
	jr nc, .noAdd
	add hl, de
.noAdd
	sla e
	rl d
	and a
	jr nz, .loop
	ret

.SineWave:
	sine_table 32
