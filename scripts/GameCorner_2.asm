GameCornerClefairyMovementScript::
	ld hl, GameCornerClefairyMovementData
	ld b, SPRITE_FACING_DOWN
	call TryApplyClefairyMovementData
	ret

GameCornerClefairyMovementData:
	db CLEFMOVEMENT_DELAY
	db CLEFMOVEMENT_STEP_RIGHT
	db CLEFMOVEMENT_STEP_UP
	db CLEFMOVEMENT_LOOK_DOWN
	db CLEFMOVEMENT_END
