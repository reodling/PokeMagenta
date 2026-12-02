; Return the selected player's asset pointer in DE and its ROM bank in A.
GetPlayerFrontPic::
	ld a, [wPlayerGender]
	and a
	jr nz, .girl
	ld de, YellowPlayerPicFront
	ld a, BANK(YellowPlayerPicFront)
	ret
.girl
	ld de, RedPicFront
	ld a, BANK(RedPicFront)
	ret

GetPlayerBackPic::
	ld a, [wPlayerGender]
	and a
	jr nz, .girl
	ld de, YellowPlayerPicBack
	ld a, BANK(YellowPlayerPicBack)
	ret
.girl
	ld de, RedPicBack
	ld a, BANK(RedPicBack)
	ret

GetPlayerOverworldSprite::
	ld a, [wPlayerGender]
	and a
	jr nz, .girl
	ld de, YellowPlayerSprite
	ld a, BANK(YellowPlayerSprite)
	ret
.girl
	ld de, MagentaSprite
	ld a, BANK(MagentaSprite)
	ret

GetPlayerBikeSprite::
	ld a, [wPlayerGender]
	and a
	jr nz, .girl
	ld de, YellowPlayerBikeSprite
	ld a, BANK(YellowPlayerBikeSprite)
	ret
.girl
	ld de, MagentaBikeSprite
	ld a, BANK(MagentaBikeSprite)
	ret
