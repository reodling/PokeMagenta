	db DEX_TSUBOMITTO ; pokedex id

	db  75,  85,  70,  70,  85
	; hp  atk  def  spd  spc

	db FIRE, GRASS ; type
	db 45 ; catch rate
	db 191 ; base exp

	INCBIN "gfx/pokemon/front/tsubomitto.pic", 0, 1 ; sprite dimensions
	dw TsubomittoPicFront, TsubomittoPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm FIRE_BLAST, BODY_SLAM, DOUBLE_EDGE, DIG, SWIFT, MEGA_DRAIN, SOLARBEAM, CUT, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
