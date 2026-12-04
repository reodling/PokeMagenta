	db DEX_HONOGUMA ; pokedex id

	db  50,  60,  40,  40,  50
	; hp  atk  def  spd  spc

	db FIRE, FIRE ; type
	db 45 ; catch rate
	db 65 ; base exp

	INCBIN "gfx/pokemon/front/honoguma.pic", 0, 1 ; sprite dimensions
	dw HonogumaPicFront, HonogumaPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm FIRE_BLAST, BODY_SLAM, DOUBLE_EDGE, DIG, SWIFT, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
