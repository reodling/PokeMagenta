; Return the selected player's asset pointer in DE and its ROM bank in L.
GetPlayerFrontPic::
	ld a, [wPlayerGender]
	and a
	ld de, YellowPlayerPicFront
	ld l, BANK(YellowPlayerPicFront)
	ret z
	ld de, YellowGirlPicFront
	ld l, BANK(YellowGirlPicFront)
	ret

GetPlayerBackPic::
	ld a, [wPlayerGender]
	and a
	ld de, YellowPlayerPicBack
	ld l, BANK(YellowPlayerPicBack)
	ret z
	ld de, YellowGirlPicBack
	ld l, BANK(YellowGirlPicBack)
	ret

GetPlayerOverworldSprite::
	ld a, [wPlayerGender]
	and a
	ld de, YellowPlayerSprite
	ld l, BANK(YellowPlayerSprite)
	ret z
	ld de, YellowGirlSprite
	ld l, BANK(YellowGirlSprite)
	ret

GetPlayerBikeSprite::
	ld a, [wPlayerGender]
	and a
	ld de, YellowPlayerBikeSprite
	ld l, BANK(YellowPlayerBikeSprite)
	ret z
	ld de, YellowGirlBikeSprite
	ld l, BANK(YellowGirlBikeSprite)
	ret
