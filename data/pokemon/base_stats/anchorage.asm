	db DEX_ANCHORAGE ; pokedex id

	db  90, 110,  50, 110,  52
	; hp  atk  def  spd  spc

	db ELECTRIC, ROCK ; type
	db 90 ; catch rate
	db 135 ; base exp

	INCBIN "gfx/pokemon/front/anchorage.pic", 0, 1 ; sprite dimensions
	dw AnchoragePicFront, AnchoragePicBack

	db TACKLE, GROWL, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm THUNDERBOLT, THUNDER, THUNDER_WAVE, SWIFT, FLASH, ROCK_SLIDE, EARTHQUAKE, DIG, SELFDESTRUCT, EXPLOSION, TOXIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE
	; end

	db 0 ; padding
