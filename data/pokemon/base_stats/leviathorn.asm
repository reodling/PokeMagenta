	db DEX_LEVIATHORN ; pokedex id

	db  75,  60,  70,  65,  60
	; hp  atk  def  spd  spc

	db GRASS, WATER ; type
	db 45 ; catch rate
	db 210 ; base exp

	INCBIN "gfx/pokemon/front/leviathorn.pic", 0, 1 ; sprite dimensions
	dw LeviathornPicFront, LeviathornPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm MEGA_DRAIN, SOLARBEAM, CUT, SURF, BUBBLEBEAM, WATER_GUN, ICE_BEAM, BLIZZARD, AURORA_BEAM, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
