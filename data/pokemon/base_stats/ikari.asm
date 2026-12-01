	db DEX_IKARI ; pokedex id

	db  90, 110,  50, 110,  52
	;   hp  atk  def  spd  spc

	db ELECTRIC, ROCK ; type
	db 45 ; catch rate
	db 150 ; base exp

	INCBIN "gfx/pokemon/front/ikari.pic", 0, 1 ; sprite dimensions
	dw IkariPicFront, IkariPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, MIMIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
