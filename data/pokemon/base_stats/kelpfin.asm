	db DEX_KELPFIN ; pokedex id

	db  65,  55,  60,  55,  60
	; hp  atk  def  spd  spc

	db GRASS, WATER ; type
	db 45 ; catch rate
	db 143 ; base exp

	INCBIN "gfx/pokemon/front/kelpfin.pic", 0, 1 ; sprite dimensions
	dw KelpfinPicFront, KelpfinPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm MEGA_DRAIN, SOLARBEAM, CUT, SURF, BUBBLEBEAM, WATER_GUN, ICE_BEAM, BLIZZARD, AURORA_BEAM, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
