	db DEX_PLUCKS ; pokedex id

	db  75,  95,  90,  75,  70
	; hp  atk  def  spd  spc

	db BUG, GROUND ; type
	db 25 ; catch rate
	db 210 ; base exp

	INCBIN "gfx/pokemon/front/plucks.pic", 0, 1 ; sprite dimensions
	dw PlucksPicFront, PlucksPicBack

	db VICEGRIP, HARDEN, SAND_ATTACK, NO_MOVE ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm MEGA_DRAIN, SWORDS_DANCE, CUT, EARTHQUAKE, FISSURE, DIG, ROCK_SLIDE, TOMBSTONER, HYPER_BEAM, STRENGTH, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
