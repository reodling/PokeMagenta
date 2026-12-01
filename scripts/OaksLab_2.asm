OaksLabClefairyMovementScript::
	ld a, [wYCoord]
	cp 3
	jr z, .movement2
	ld b, SPRITE_FACING_DOWN
	ld hl, OaksLabClefairyMovementData1
	call TryApplyClefairyMovementData
	ret

.movement2
	ld b, SPRITE_FACING_LEFT
	ld hl, OaksLabClefairyMovementData2
	call TryApplyClefairyMovementData
	ret

OaksLabClefairyMovementData1:
	db CLEFMOVEMENT_DELAY
	db CLEFMOVEMENT_STEP_LEFT
	db CLEFMOVEMENT_STEP_UP
	db CLEFMOVEMENT_LOOK_RIGHT
	db CLEFMOVEMENT_END

OaksLabClefairyMovementData2:
	db CLEFMOVEMENT_DELAY
	db CLEFMOVEMENT_STEP_DOWN
	db CLEFMOVEMENT_STEP_RIGHT
	db CLEFMOVEMENT_LOOK_UP
	db CLEFMOVEMENT_END
