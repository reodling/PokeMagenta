	db DEX_PLESSIE ; pokedex id

	db  55,  50,  45,  50,  55
	; hp  atk  def  spd  spc

	db WATER, WATER ; type
	db 45 ; catch rate
	db 66 ; base exp

	INCBIN "gfx/pokemon/front/plessie.pic", 0, 1 ; sprite dimensions
	dw PlessiePicFront, PlessiePicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm SURF, BUBBLEBEAM, WATER_GUN, ICE_BEAM, BLIZZARD, AURORA_BEAM, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
