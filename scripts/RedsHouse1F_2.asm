RedsHouse1FPrintMomText::
	ld a, [wStatusFlags4]
	bit BIT_GOT_STARTER, a
	jp nz, RedsHouse1FMomHealScript
	ld a, [wPlayerGender]
	and a
	ld hl, .WakeUpBoyText
	jr z, .printWakeUpText
	ld hl, .WakeUpGirlText
.printWakeUpText
	call PrintText
	ret

.WakeUpBoyText:
	text_far _RedsHouse1FMomWakeUpBoyText
	text_end

.WakeUpGirlText:
	text_far _RedsHouse1FMomWakeUpGirlText
	text_end

RedsHouse1FMomHealScript:
	ld hl, RedsHouse1FMomYouShouldRestText
	call PrintText
	call GBFadeOutToWhite
	call ReloadMapData
	predef HealParty
	ld a, MUSIC_PKMN_HEALED
	ld [wNewSoundID], a
	call PlaySound
.next
	ld a, [wChannelSoundIDs]
	cp MUSIC_PKMN_HEALED
	jr z, .next
	ld a, [wMapMusicSoundID]
	ld [wNewSoundID], a
	call PlaySound
	call GBFadeInFromWhite
	ld hl, RedsHouse1FMomLookingGreatText
	call PrintText
	ret

RedsHouse1FMomYouShouldRestText:
	text_far _RedsHouse1FMomYouShouldRestText
	text_end
RedsHouse1FMomLookingGreatText:
	text_far _RedsHouse1FMomLookingGreatText
	text_end

RedsHouse1FPrintTVText::
	ld hl, .WrongSideText
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_UP
	jp nz, .got_text
	ld a, [wPlayerGender]
	and a
	ld hl, .BoyMovieText
	jr z, .got_text
	ld hl, .GirlMovieText
.got_text
	call PrintText
	ret

.BoyMovieText:
	text_far _RedsHouse1FTVBoyMovieText
	text_end

.GirlMovieText:
	text_far _RedsHouse1FTVGirlMovieText
	text_end

.WrongSideText:
	text_far _RedsHouse1FTVWrongSideText
	text_end
