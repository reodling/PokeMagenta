; Return the selected player's asset pointer in DE and its ROM bank in L.
GetPlayerFrontPic::
	ld a, [wPlayerGender]
	and a
	ld de, YellowPlayerPicFront
	ld l, BANK(YellowPlayerPicFront)
	ret z
	ld de, RedPicFront
	ld l, BANK(RedPicFront)
	ret

GetPlayerBackPic::
	ld a, [wPlayerGender]
	and a
	ld de, YellowPlayerPicBack
	ld l, BANK(YellowPlayerPicBack)
	ret z
	ld de, RedPicBack
	ld l, BANK(RedPicBack)
	ret

GetPlayerOverworldSprite::
	ld a, [wPlayerGender]
	and a
	ld de, YellowPlayerSprite
	ld l, BANK(YellowPlayerSprite)
	ret z
	ld de, MagentaSprite
	ld l, BANK(MagentaSprite)
	ret

GetPlayerBikeSprite::
	ld a, [wPlayerGender]
	and a
	ld de, YellowPlayerBikeSprite
	ld l, BANK(YellowPlayerBikeSprite)
	ret z
	ld de, MagentaBikeSprite
	ld l, BANK(MagentaBikeSprite)
	ret
