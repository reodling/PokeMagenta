	db DEX_KOTORA ; pokedex id

	db  55,  50,  45,  50,  50
	; hp  atk  def  spd  spc

	db ELECTRIC, NORMAL ; type
	db 190 ; catch rate
	db 82 ; base exp

	INCBIN "gfx/pokemon/front/kotora.pic", 0, 1 ; sprite dimensions
	dw KotoraPicFront, KotoraPicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm THUNDERBOLT, THUNDER, THUNDER_WAVE, SWIFT, FLASH, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
