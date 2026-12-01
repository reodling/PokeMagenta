	db DEX_MADAME ; pokedex id

	db  75,  85,  75,  75,  80
	;   hp  atk  def  spd  spc

	db FIGHTING, PSYCHIC_TYPE ; type
	db 45 ; catch rate
	db 150 ; base exp

	INCBIN "gfx/pokemon/front/madame.pic", 0, 1 ; sprite dimensions
	dw MadamePicFront, MadamePicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, MIMIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
