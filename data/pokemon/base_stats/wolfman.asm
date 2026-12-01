	db DEX_WOLFMAN ; pokedex id

	db  55,  65,  55,  60,  60
	;   hp  atk  def  spd  spc

	db FIGHTING, ICE ; type
	db 45 ; catch rate
	db 150 ; base exp

	INCBIN "gfx/pokemon/front/wolfman.pic", 0, 1 ; sprite dimensions
	dw WolfmanPicFront, WolfmanPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, MIMIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
