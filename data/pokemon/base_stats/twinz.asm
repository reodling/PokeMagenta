	db DEX_TWINZ ; pokedex id

	db  60,  75,  55,  85,  85
	; hp  atk  def  spd  spc

	db GHOST, GHOST ; type
	db 120 ; catch rate
	db 115 ; base exp

	INCBIN "gfx/pokemon/front/twinz.pic", 0, 1 ; sprite dimensions
	dw TwinzPicFront, TwinzPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOMBSTONER, PSYCHIC_M, DREAM_EATER, THUNDERBOLT, PSYWAVE, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
