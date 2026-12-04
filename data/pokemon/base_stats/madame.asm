	db DEX_MADAME ; pokedex id

	db  75,  85,  75,  75,  80
	; hp  atk  def  spd  spc

	db FIGHTING, PSYCHIC_TYPE ; type
	db 45 ; catch rate
	db 162 ; base exp

	INCBIN "gfx/pokemon/front/madame.pic", 0, 1 ; sprite dimensions
	dw MadamePicFront, MadamePicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm MEGA_PUNCH, MEGA_KICK, SUBMISSION, COUNTER, SEISMIC_TOSS, STRENGTH, PSYCHIC_M, TELEPORT, REFLECT, PSYWAVE, DREAM_EATER, FLASH, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
