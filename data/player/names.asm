; see constants/player_constants.asm

DefaultNamesBoy:
	db "NEW NAME"
FOR n, 1, NUM_PLAYER_NAMES + 1
	next #BOYNAME{d:n}
ENDR
	db "@"

DefaultNamesGirl:
	db "NEW NAME"
FOR n, 1, NUM_PLAYER_NAMES + 1
	next #GIRLNAME{d:n}
ENDR
	db "@"

DefaultNamesRival:
	db "NEW NAME"
FOR n, 1, NUM_PLAYER_NAMES + 1
	next #RIVALNAME{d:n}
ENDR
	db "@"
