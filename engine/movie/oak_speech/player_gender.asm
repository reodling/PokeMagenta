GetPlayerFrontPic::
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .green
	cp PLAYER_YELLOW
	jr z, .yellow
	cp PLAYER_ORANGE
	jr z, .orange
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
.orange
	ld de, OrangePlayerPicFront
	ld l, BANK(OrangePlayerPicFront)
	ret

GetPlayerBackPic::
	ld a, [wPlayerGender]
	cp PLAYER_YELLOW
	jr z, .yellow
	ld de, YellowPlayerPicBack
	ld l, BANK(YellowPlayerPicBack)
	ret
.yellow
	ld de, YellowGirlPicBack
	ld l, BANK(YellowGirlPicBack)
	ret

GetPlayerOverworldSprite::
	ld a, [wPlayerGender]
	cp PLAYER_YELLOW
	jr z, .yellow
	ld de, YellowPlayerSprite
	ld l, BANK(YellowPlayerSprite)
	ret
.yellow
	ld de, YellowGirlSprite
	ld l, BANK(YellowGirlSprite)
	ret

GetPlayerBikeSprite::
	ld a, [wPlayerGender]
	cp PLAYER_YELLOW
	jr z, .yellow
	ld de, YellowPlayerBikeSprite
	ld l, BANK(YellowPlayerBikeSprite)
	ret
.yellow
	ld de, YellowGirlBikeSprite
	ld l, BANK(YellowGirlBikeSprite)
	ret
