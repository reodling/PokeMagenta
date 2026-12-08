	db DEX_VOLBEAR ; pokedex id

	db  60,  70,  50,  50,  60
	; hp  atk  def  spd  spc

	db FIGHTING, FIRE ; type
	db 45 ; catch rate
	db 142 ; base exp

	INCBIN "gfx/pokemon/front/volbear.pic", 0, 1 ; sprite dimensions
	dw VolbearPicFront, VolbearPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm MEGA_PUNCH, MEGA_KICK, SUBMISSION, COUNTER, SEISMIC_TOSS, STRENGTH, FIRE_BLAST, BODY_SLAM, DOUBLE_EDGE, DIG, SWIFT, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
