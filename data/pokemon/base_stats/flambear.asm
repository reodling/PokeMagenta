	db DEX_FLAMBEAR ; pokedex id

	db  50,  60,  40,  40,  50
	; hp  atk  def  spd  spc

	db FIRE, FIRE ; type
	db 45 ; catch rate
	db 65 ; base exp

	INCBIN "gfx/pokemon/front/flambear.pic", 0, 1 ; sprite dimensions
	dw FlambearPicFront, FlambearPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm FIRE_BLAST, BODY_SLAM, DOUBLE_EDGE, DIG, SWIFT, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
