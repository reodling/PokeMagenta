	db DEX_NOROWARA ; pokedex id

	db  55,  40,  50,  45,  62
	; hp  atk  def  spd  spc

	db GHOST, NORMAL ; type
	db 190 ; catch rate
	db 78 ; base exp

	INCBIN "gfx/pokemon/front/norowara.pic", 0, 1 ; sprite dimensions
	dw NorowaraPicFront, NorowaraPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOMBSTONER, PSYCHIC_M, DREAM_EATER, THUNDERBOLT, PSYWAVE, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
