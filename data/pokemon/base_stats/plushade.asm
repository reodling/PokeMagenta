	db DEX_PLUSHADE ; pokedex id

	db  60,  50,  55,  55,  62
	; hp  atk  def  spd  spc

	db GHOST, NORMAL ; type
	db 75 ; catch rate
	db 168 ; base exp

	INCBIN "gfx/pokemon/front/plushade.pic", 0, 1 ; sprite dimensions
	dw PlushadePicFront, PlushadePicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOMBSTONER, PSYCHIC_M, DREAM_EATER, THUNDERBOLT, PSYWAVE, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
