RedsHouse1FPrintMomText::
	ld a, [wStatusFlags4]
	bit BIT_GOT_STARTER, a
	jp nz, RedsHouse1FMomHealScript
	ld a, [wPlayerGender]
	cp PLAYER_GREEN
	jr z, .wakeUpGirl
	cp PLAYER_YELLOW
	jr z, .wakeUpGirl
	ld hl, .WakeUpBoyText
	jr .printWakeUpText
.wakeUpGirl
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
	jr nz, .got_text
	ld a, [wPlayerGender]
	cp PLAYER_CYAN + 1
	jr c, .valid_player
	xor a
.valid_player
	add a
	ld e, a
	ld d, 0
	ld hl, .TVMovieTextTable
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
.got_text
	call PrintText
	ret

.TVMovieTextTable:
	dw .RedMovieText
	dw .GreenMovieText
	dw .YellowMovieText
	dw .CyanMovieText

.RedMovieText:
	text_far _RedsHouse1FTVRedMovieText
	text_end

.GreenMovieText:
	text_far _RedsHouse1FTVGreenMovieText
	text_end

.YellowMovieText:
	text_far _RedsHouse1FTVYellowMovieText
	text_end

.CyanMovieText:
	text_far _RedsHouse1FTVCyanMovieText
	text_end

.WrongSideText:
	text_far _RedsHouse1FTVWrongSideText
	text_end
