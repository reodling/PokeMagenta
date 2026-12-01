	db DEX_BOMBSEEKER ; pokedex id

	db  65,  70,  75,  50,  75
	;   hp  atk  def  spd  spc

	db FIRE, WATER ; type
	db 45 ; catch rate
	db 150 ; base exp

	INCBIN "gfx/pokemon/front/bombseeker.pic", 0, 1 ; sprite dimensions
	dw BombseekerPicFront, BombseekerPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, MIMIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
