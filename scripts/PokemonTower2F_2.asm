PokemonTower2FClefairyMovementScript::
	ld hl, PokemonTower2FClefairyMovement
	ld b, SPRITE_FACING_RIGHT
	call TryApplyClefairyMovementData
	ret

PokemonTower2FClefairyMovement:
	db CLEFMOVEMENT_DELAY
	db CLEFMOVEMENT_STEP_DOWN
	db CLEFMOVEMENT_STEP_LEFT
	db CLEFMOVEMENT_LOOK_RIGHT
	db CLEFMOVEMENT_END
