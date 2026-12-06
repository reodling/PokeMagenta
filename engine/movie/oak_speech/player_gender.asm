GetPlayerFrontPic::
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .green
	cp PLAYER_YELLOW
	jr z, .yellow
	cp PLAYER_CYAN
	jr z, .cyan
	ld de, YellowPlayerPicFront
	ld l, BANK(YellowPlayerPicFront)
	ret
.green
	ld de, GreenPlayerPicFront
	ld l, BANK(GreenPlayerPicFront)
	ret
.yellow
	ld de, YellowGirlPicFront
	ld l, BANK(YellowGirlPicFront)
	ret
.cyan
	ld de, CyanPlayerPicFront
	ld l, BANK(CyanPlayerPicFront)
	ret

GetPlayerBackPic::
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .green
	cp PLAYER_YELLOW
	jr z, .yellow
	ld de, YellowPlayerPicBack
	ld l, BANK(YellowPlayerPicBack)
	ret
.green
	ld de, GreenPlayerPicBack
	ld l, BANK(GreenPlayerPicBack)
	ret
.yellow
	ld de, YellowGirlPicBack
	ld l, BANK(YellowGirlPicBack)
	ret

GetPlayerOverworldSprite::
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .green
	cp PLAYER_YELLOW
	jr z, .yellow
	ld de, YellowPlayerSprite
	ld l, BANK(YellowPlayerSprite)
	ret
.green
	ld de, GreenSprite
	ld l, BANK(GreenSprite)
	ret
.yellow
	ld de, YellowGirlSprite
	ld l, BANK(YellowGirlSprite)
	ret

GetPlayerBikeSprite::
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .green
	cp PLAYER_YELLOW
	jr z, .yellow
	ld de, YellowPlayerBikeSprite
	ld l, BANK(YellowPlayerBikeSprite)
	ret
.green
	ld de, GreenBikeSprite
	ld l, BANK(GreenBikeSprite)
	ret
.yellow
	ld de, YellowGirlBikeSprite
	ld l, BANK(YellowGirlBikeSprite)
	ret
