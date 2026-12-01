	db DEX_CHAMPEON ; pokedex id

	db  130,  110,  60, 60, 65
	;   hp  atk  def  spd  spc

	db FIGHTING, FIGHTING ; type
	db 45 ; catch rate
	db 197 ; base exp

	INCBIN "gfx/pokemon/front/champeon.pic", 0, 1 ; sprite dimensions
	dw ChampeonPicFront, ChampeonPicBack

	db POUND, COUNTER, QUICK_ATTACK, DOUBLE_KICK ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC,        BODY_SLAM,    TAKE_DOWN,    DOUBLE_EDGE,  STRENGTH,   \
	     RAGE,         CUT,  MEGA_KICK,      SWORDS_DANCE,        DOUBLE_TEAM,  \
	     SUBMISSION,      BIDE,         SWIFT,        SKULL_BASH,   COUNTER,         \
	     REST, SUBSTITUTE,   REFLECT
	; end

	db 0 ; padding
