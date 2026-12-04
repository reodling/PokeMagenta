	db DEX_BOMBSEEKER ; pokedex id

	db  65,  70,  75,  50,  75
	; hp  atk  def  spd  spc

	db FIRE, WATER ; type
	db 75 ; catch rate
	db 156 ; base exp

	INCBIN "gfx/pokemon/front/bombseeker.pic", 0, 1 ; sprite dimensions
	dw BombseekerPicFront, BombseekerPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm FIRE_BLAST, BODY_SLAM, DOUBLE_EDGE, DIG, SWIFT, SURF, BUBBLEBEAM, WATER_GUN, ICE_BEAM, BLIZZARD, AURORA_BEAM, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
