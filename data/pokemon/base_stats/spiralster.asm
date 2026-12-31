	db DEX_SPIRALSTER ; pokedex id

	db  75,  85,  95,  65,  80
	; hp  atk  def  spd  spc

	db ICE, POISON ; type
	db 60 ; catch rate
	db 203 ; base exp

	INCBIN "gfx/pokemon/front/spiralster.pic", 0, 1 ; sprite dimensions
	dw SpiralsterPicFront, SpiralsterPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm AURORA_BEAM, ICE_BEAM, BLIZZARD, BUBBLEBEAM, TOXIC, MEGA_DRAIN, SELFDESTRUCT, EXPLOSION, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
