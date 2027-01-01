; Orange Crew minigames (one per Orange Crewmember, Sevii-integrated)
;
; Cissy  - Surfing Pikachu score check (Summer Beach House, a house on Treasure Beach)
; Rudy   - Joyful Game Corner Spaceworld card-matching trial (Cape Brink house gate post-Lostelle)
; Danny  - Snowboarding/Sledding Run (Icefall Cave, replaces Lorelei/daycare)
; Luana  - Resort Gorgeous parlour Picross puzzle (5x5 Orange Circle)
; Drake  - Orange Tower gauntlet (4 escalating rounds, 4-Crew gate)
;
; Each trial writes BCD points to wMinigameScore, mirrors new best scores into
; wMinigameHighScore/wSurfingMinigameHiScore (persisted via sMinigameHighScore),
; plays sound effects, and sets its EVENT_ORANGE_MINIGAME_* flag on success.

OrangeCrewMinigame_Begin::
	xor a
	ldh [hAutoBGTransferEnabled], a
	call UpdateSprites ; hide overworld sprites during the trial
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call ClearScreen
	ld hl, wMinigameScore
	ld [hl], 0
	inc hl
	ld [hl], 0
	ret

OrangeCrewMinigame_End::
	xor a
	ldh [hAutoBGTransferEnabled], a
	call ReloadMapAfterPrinter
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	call UpdateSprites
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	ret

OrangeCrewMinigame_Tick::
	call Joypad
	call DelayFrame
	ret

OrangeCrewMinigame_ClearPlayfield::
; clear rows 4..15 of wTileMap
	hlcoord 0, 4
	ld bc, 12 * SCREEN_WIDTH
	ld a, CHARVAL(" ")
.loop
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr z, .done
	ld a, CHARVAL(" ")
	jr .loop
.done
	ret

OrangeCrewMinigame_MulScreenWidth::
; a * SCREEN_WIDTH -> hl
	ld e, a
	ld d, 0
	ld hl, 0
	ld a, SCREEN_WIDTH
.loop
	add hl, de
	dec a
	jp nz, .loop
	ret

OrangeCrewMinigame_TileAddr::
; b = y, c = x -> hl = wTileMap + y * SCREEN_WIDTH + x
	push af
	ld a, b
	call OrangeCrewMinigame_MulScreenWidth
	ld b, 0
	add hl, bc
	ld de, wTileMap
	add hl, de
	pop af
	ret

OrangeCrewMinigame_DrawTitle::
; de = title string (terminated by '@')
	hlcoord 0, 0
	lb bc, 3, SCREEN_WIDTH
	call TextBoxBorder
	hlcoord 2, 1
	jp PlaceString

OrangeCrewMinigame_DrawBCDByte::
; a = BCD byte; writes two digit tiles at hl
	push af
	swap a
	and $0f
	add $f6 ; "0"
	ld [hli], a
	pop af
	and $0f
	add $f6
	ld [hl], a
	ret

OrangeCrewMinigame_DrawDigit::
; a = single digit 0..9, or $ff for blank; writes one tile at hl
	cp $ff
	jr z, .blank
	add $f6 ; "0"
	jr .put
.blank
	ld a, CHARVAL(" ")
.put
	ld [hl], a
	inc hl
	ret

OrangeCrewMinigame_DrawHUD::
; b = BCD goal score
	hlcoord 0, 16
	ld de, .PtsText
	call PlaceString
	hlcoord 5, 16
	ld a, [wMinigameScore + 1]
	call OrangeCrewMinigame_DrawBCDByte
	hlcoord 8, 16
	ld a, [wMinigameScore]
	call OrangeCrewMinigame_DrawBCDByte
	hlcoord 10, 16
	ld de, .GoalText
	call PlaceString
	hlcoord 15, 16
	ld a, b
	call OrangeCrewMinigame_DrawBCDByte
	hlcoord 0, 17
	ld de, .ControlsText
	call PlaceString
	ret

.PtsText:      db "PTS:@"
.GoalText:     db "GOAL:@"
.ControlsText: db "ARROWS MOVE  A ACTION@"

OrangeCrewMinigame_AddPoints::
; add BCD b to wMinigameScore (little-endian BCD)
	ld hl, wMinigameScore
	ld a, [hl]
	add b
	daa
	ld [hli], a
	ld a, [hl]
	adc 0
	daa
	ld [hl], a
	ret

OrangeCrewMinigame_UpdateHighScore::
	ld hl, wMinigameHighScore + 1
	ld a, [wMinigameScore + 1]
	cp [hl]
	jr c, .done
	jr nz, .higher
	dec hl
	ld a, [wMinigameScore]
	cp [hl]
	jr c, .done
.higher
	ld a, [wMinigameScore]
	ld [wMinigameHighScore], a
	ld [wSurfingMinigameHiScore], a
	ld a, [wMinigameScore + 1]
	ld [wMinigameHighScore + 1], a
	ld [wSurfingMinigameHiScore + 1], a
.done
	ret

OrangeCrewMinigame_CheckGoal::
; b = BCD goal (< $100); a = 1 on success, 0 on failure
	ld hl, wMinigameScore
	ld a, [hl]
	cp b
	jr c, .fail
	jr nz, .pass
	inc hl
	ld a, [hl]
	and a
	jr nz, .pass
.fail
	xor a
	ret
.pass
	ld a, 1
	ret

OrangeCrewMinigame_ShowResult::
; a = 1 pass, 0 fail
	call OrangeCrewMinigame_UpdateHighScore
	and a
	ld hl, .FailScript
	jr z, .print
	ld hl, .PassScript
.print
	call PrintText
	call OrangeCrewMinigame_End
	ret

.PassScript:
	text_far _OrangeCrewMinigamePassText
	text_end

.FailScript:
	text_far _OrangeCrewMinigameFailText
	text_end


; ---------------------------------------------------------------------------
; CISSY - Surfing Pikachu score check (goal 077)
; Called after SurfingClefairyMinigame returns in SummerBeachHouse.
; ---------------------------------------------------------------------------
OrangeCrewMinigame_Cissy::
	ld a, [wSurfingMinigameTotalScore]
	ld [wMinigameScore], a
	ld a, [wSurfingMinigameTotalScore + 1]
	ld [wMinigameScore + 1], a
	ld b, $28 ; 40 points
	call OrangeCrewMinigame_CheckGoal
	and a
	jr z, .failed
	SetEvent EVENT_ORANGE_MINIGAME_CISSY
	ld a, SFX_SLOTS_REWARD
	call PlaySound
	ld a, 1
	call OrangeCrewMinigame_ShowResult
	ret
.failed
	xor a
	call OrangeCrewMinigame_ShowResult
	ret


; ---------------------------------------------------------------------------
; DANNY - Snowboarding/Sledding Run (Icefall Cave, goals 075, 076)
; ---------------------------------------------------------------------------
OrangeCrewMinigame_Danny::
	call OrangeCrewMinigame_Begin
	ld de, OrangeCrewMinigame_DannyTitle
	call OrangeCrewMinigame_DrawTitle
	ld a, 9
	ld [wOrangeCrewMinigameCoord], a ; player x
	ld a, 3
	ld [wOrangeCrewMinigameShots], a ; crashes allowed + 1
	ld a, 0
	ld [wOrangeCrewMinigameHits], a ; jump timer
	ld a, 240
	ld [wOrangeCrewMinigameFrame], a ; course length
	call OrangeCrewMinigame_SpawnObstacle
.loop
	call OrangeCrewMinigame_ClearPlayfield
	hlcoord 0, 15
	ld a, CHARVAL("-")
	ld c, SCREEN_WIDTH
.slopeLoop
	ld [hli], a
	dec c
	jr nz, .slopeLoop
	ld a, [wOrangeCrewMinigameTimer]
	ld c, a
	ld a, [wOrangeCrewMinigamePos]
	ld b, a
	call OrangeCrewMinigame_TileAddr
	ld a, CHARVAL("X")
	ld [hl], a
	ld a, [wOrangeCrewMinigameCoord]
	ld c, a
	ld b, 14
	call OrangeCrewMinigame_TileAddr
	ld a, [wOrangeCrewMinigameHits]
	and a
	ld a, CHARVAL("V")
	jr z, .drawPlayer
	ld a, CHARVAL("A") ; jumping
.drawPlayer
	ld [hl], a
	ld b, $50
	call OrangeCrewMinigame_DrawHUD
	call OrangeCrewMinigame_Tick
	ld hl, wOrangeCrewMinigameFrame
	dec [hl]
	jr z, .finish
	ldh a, [hJoyHeld]
	ld hl, wOrangeCrewMinigameCoord
	bit B_PAD_LEFT, a
	jr z, .notLeft
	dec [hl]
	ld a, [hl]
	cp 1
	jr nc, .notLeft
	ld [hl], 1
.notLeft
	ldh a, [hJoyHeld]
	bit B_PAD_RIGHT, a
	jr z, .notRight
	inc [hl]
	ld a, [hl]
	cp 18
	jr c, .notRight
	ld [hl], 18
.notRight
	ldh a, [hJoyPressed]
	and PAD_A
	jr z, .noJump
	ld a, 6
	ld [wOrangeCrewMinigameHits], a
.noJump
	ld hl, wOrangeCrewMinigameHits
	ld a, [hl]
	and a
	jr z, .noJumpDec
	dec [hl]
.noJumpDec
	ld hl, wOrangeCrewMinigameFrame
	ld a, [hl]
	and 3
	jp nz, .loop
	ld hl, wOrangeCrewMinigamePos
	inc [hl]
	ld a, [hl]
	cp 16
	jr c, .checkCollision
	ld b, $05
	call OrangeCrewMinigame_AddPoints
	ld a, SFX_TINK
	call PlaySound
	call OrangeCrewMinigame_SpawnObstacle
	jp .loop
.checkCollision
	ld a, [wOrangeCrewMinigamePos]
	cp 14
	jp nz, .loop
	ld a, [wOrangeCrewMinigameTimer]
	ld b, a
	ld a, [wOrangeCrewMinigameCoord]
	cp b
	jp nz, .loop
	ld a, [wOrangeCrewMinigameHits]
	and a
	jp nz, .loop ; jumped over it
	ld a, SFX_DENIED
	call PlaySound
	ld hl, wOrangeCrewMinigameShots
	dec [hl]
	jr z, .finish
	call OrangeCrewMinigame_SpawnObstacle
	jp .loop
.finish
	ld b, $50
	call OrangeCrewMinigame_CheckGoal
	and a
	jr z, .failed
	SetEvent EVENT_ORANGE_MINIGAME_DANNY
	ld a, SFX_SLOTS_REWARD
	call PlaySound
	ld a, 1
	call OrangeCrewMinigame_ShowResult
	ret
.failed
	xor a
	call OrangeCrewMinigame_ShowResult
	ret

OrangeCrewMinigame_SpawnObstacle:
	call Random
	and $0f
	inc a ; x = 1..16
	ld [wOrangeCrewMinigameTimer], a
	ld a, 4
	ld [wOrangeCrewMinigamePos], a
	ret

OrangeCrewMinigame_DannyTitle: db "DANNY: SNOWBOARD RUN@"


; ---------------------------------------------------------------------------
; RUDY - Joyful Game Corner Spaceworld card-matching trial (goal 078)
; ---------------------------------------------------------------------------
OrangeCrewMinigame_Rudy::
	call OrangeCrewMinigame_Begin
	ld de, OrangeCrewMinigame_RudyTitle
	call OrangeCrewMinigame_DrawTitle
	xor a
	ld [wOrangeCrewMinigamePos], a
	ld [wOrangeCrewMinigameFrame], a
	ld [wOrangeCrewMinigameTimer], a
	ld a, $ff
	ld [wOrangeCrewMinigameCoord], a
	ld [wOrangeCrewMinigameDir], a
.loop
	call OrangeCrewMinigame_ClearPlayfield
	call OrangeCrewMinigame_RudyDrawCards
	ld b, $40
	call OrangeCrewMinigame_DrawHUD
	call OrangeCrewMinigame_Tick
	ld a, [wOrangeCrewMinigameTimer]
	and a
	jr z, .input
	dec a
	ld [wOrangeCrewMinigameTimer], a
	jr nz, .loop
	ld a, $ff
	ld [wOrangeCrewMinigameCoord], a
	ld [wOrangeCrewMinigameDir], a
	jp .loop
.input
	ldh a, [hJoyPressed]
	ld hl, wOrangeCrewMinigamePos
	bit B_PAD_LEFT, a
	jr z, .right
	ld a, [hl]
	and $03
	jr z, .leftWrap
	dec [hl]
	jr .right
.leftWrap
	add 3
	ld [hl], a
.right
	ldh a, [hJoyPressed]
	bit B_PAD_RIGHT, a
	jr z, .up
	ld a, [hl]
	and $03
	cp 3
	jr z, .rightWrap
	inc [hl]
	jr .up
.rightWrap
	ld a, [hl]
	and $fc
	ld [hl], a
.up
	ldh a, [hJoyPressed]
	bit B_PAD_UP, a
	jr z, .down
	ld a, [hl]
	cp 4
	jr c, .upWrap
	sub 4
	ld [hl], a
	jr .down
.upWrap
	add 4
	ld [hl], a
.down
	ldh a, [hJoyPressed]
	bit B_PAD_DOWN, a
	jr z, .action
	ld a, [hl]
	cp 4
	jr c, .downBottom
	sub 4
	ld [hl], a
	jr .action
.downBottom
	add 4
	ld [hl], a
.action
	ldh a, [hJoyPressed]
	and PAD_A
	jp z, .loop
	call OrangeCrewMinigame_RudyChooseCard
	jp .loop

OrangeCrewMinigame_RudyDrawCards::
	ld d, 0
.cardLoop
	ld a, d
	cp 8
	ret nc
	call OrangeCrewMinigame_RudyCardRevealed
	jr c, .face
	ld a, CHARVAL("#")
	jr .draw
.face
	ld a, d
	ld hl, OrangeCrewMinigame_RudyCardValues
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	ld d, e
.draw
	push af
	ld a, d
	and $03
	add a
	add a
	add 4
	ld c, a
	ld a, d
	cp 4
	ld b, 6
	jr c, .tile
	ld b, 10
.tile
	call OrangeCrewMinigame_TileAddr
	pop af
	ld [hl], a
	ld a, [wOrangeCrewMinigamePos]
	cp d
	jr nz, .next
	ld a, d
	and $03
	add a
	add a
	add 3
	ld c, a
	ld a, d
	cp 4
	ld b, 6
	jr c, .cursor
	ld b, 10
.cursor
	call OrangeCrewMinigame_TileAddr
	ld a, CHARVAL("X")
	ld [hl], a
.next
	inc d
	jr .cardLoop

OrangeCrewMinigame_RudyCardRevealed::
	ld a, [wOrangeCrewMinigameFrame]
	ld e, d
	ld c, d
	ld d, 1
.shift
	ld a, c
	and a
	jr z, .check
	rlc d
	dec c
	jr .shift
.check
	ld a, [wOrangeCrewMinigameFrame]
	and d
	jr nz, .yes
	ld d, e
	ld a, [wOrangeCrewMinigameCoord]
	cp d
	jr z, .yes
	ld a, [wOrangeCrewMinigameDir]
	cp d
	jr z, .yes
	and a
	ret
.yes
	scf
	ret

OrangeCrewMinigame_RudyChooseCard::
	ld a, [wOrangeCrewMinigamePos]
	ld d, a
	ld a, [wOrangeCrewMinigameCoord]
	cp $ff
	jr nz, .second
	ld a, d
	ld [wOrangeCrewMinigameCoord], a
	ld a, SFX_TINK
	call PlaySound
	ret
.second
	cp d
	ret z
	ld a, d
	ld [wOrangeCrewMinigameDir], a
	call OrangeCrewMinigame_RudyCardsMatch
	jr c, .match
	ld a, 20
	ld [wOrangeCrewMinigameTimer], a
	ld a, SFX_DENIED
	call PlaySound
	ret
.match
	ld b, $10
	call OrangeCrewMinigame_AddPoints
	ld a, [wOrangeCrewMinigameCoord]
	call OrangeCrewMinigame_RudySetCardMatched
	ld a, [wOrangeCrewMinigameDir]
	call OrangeCrewMinigame_RudySetCardMatched
	ld a, $ff
	ld [wOrangeCrewMinigameCoord], a
	ld [wOrangeCrewMinigameDir], a
	ld a, [wOrangeCrewMinigameFrame]
	cp $ff
	jr nz, .done
	SetEvent EVENT_ORANGE_MINIGAME_RUDY
	ld a, SFX_SLOTS_REWARD
	call PlaySound
	ld a, 1
	call OrangeCrewMinigame_ShowResult
.done
	ret

OrangeCrewMinigame_RudyCardsMatch::
	ld a, [wOrangeCrewMinigameCoord]
	ld hl, OrangeCrewMinigame_RudyCardValues
	ld e, a
	ld d, 0
	add hl, de
	ld b, [hl]
	ld a, [wOrangeCrewMinigameDir]
	ld hl, OrangeCrewMinigame_RudyCardValues
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	cp b
	jr z, .yes
	and a
	ret
.yes
	scf
	ret

OrangeCrewMinigame_RudySetCardMatched::
	ld c, a
	ld d, 1
.shift
	ld a, c
	and a
	jr z, .put
	rlc d
	dec c
	jr .shift
.put
	ld a, [wOrangeCrewMinigameFrame]
	or d
	ld [wOrangeCrewMinigameFrame], a
	ret

OrangeCrewMinigame_RudyCardValues:
	db CHARVAL("A"), CHARVAL("A")
	db CHARVAL("B"), CHARVAL("B")
	db CHARVAL("C"), CHARVAL("C")
	db CHARVAL("D"), CHARVAL("D")
OrangeCrewMinigame_RudyTitle: db "JOYFUL: SPACEWORLD CARDS@"


; ---------------------------------------------------------------------------
; LUANA - Resort Gorgeous parlour Picross (goal 079)
; Fill the 5x5 grid to reveal the Orange Circle; row/column clues are shown.
; Bit n of each solution row (n = 0..4) corresponds to column n.
; ---------------------------------------------------------------------------
OrangeCrewMinigame_Luana::
	call OrangeCrewMinigame_Begin
	ld de, OrangeCrewMinigame_LuanaTitle
	call OrangeCrewMinigame_DrawTitle
	ld hl, wOrangeCrewMinigameGrid
	ld bc, 5
	xor a
	call FillMemory
	ld a, 3
	ld [wOrangeCrewMinigameCoord], a ; grid x (0..4)
	ld a, 0
	ld [wOrangeCrewMinigamePos], a ; grid y (0..4)
	ld a, 240
	ld [wOrangeCrewMinigameFrame], a ; timer
	call OrangeCrewMinigame_LuanaDrawClues
.loop
	call OrangeCrewMinigame_ClearPlayfield
	call OrangeCrewMinigame_LuanaDrawGrid
	ld b, $50
	call OrangeCrewMinigame_DrawHUD
	call OrangeCrewMinigame_ShowTimeBar
	call OrangeCrewMinigame_Tick
	; count down every 4 frames
	ld hl, wOrangeCrewMinigameFrame
	ld a, [hl]
	and 3
	jr nz, .checkInput
	dec [hl]
	jr z, .failed
.checkInput
	ldh a, [hJoyHeld]
	bit B_PAD_UP, a
	jr z, .notUp
	ld hl, wOrangeCrewMinigamePos
	ld a, [hl]
	and a
	jr z, .notUp
	dec [hl]
.notUp
	ldh a, [hJoyHeld]
	bit B_PAD_DOWN, a
	jr z, .notDown
	ld hl, wOrangeCrewMinigamePos
	ld a, [hl]
	cp 4
	jr nc, .notDown
	inc [hl]
.notDown
	ldh a, [hJoyHeld]
	bit B_PAD_LEFT, a
	jr z, .notLeft
	ld hl, wOrangeCrewMinigameCoord
	ld a, [hl]
	and a
	jr z, .notLeft
	dec [hl]
.notLeft
	ldh a, [hJoyHeld]
	bit B_PAD_RIGHT, a
	jr z, .notRight
	ld hl, wOrangeCrewMinigameCoord
	ld a, [hl]
	cp 4
	jr nc, .notRight
	inc [hl]
.notRight
	ldh a, [hJoyPressed]
	and PAD_A
	jr z, .loop
	call OrangeCrewMinigame_LuanaToggle
	call OrangeCrewMinigame_LuanaCheckSolved
	and a
	jr z, .loop
	ld b, $50
	call OrangeCrewMinigame_AddPoints
	ld a, SFX_GET_ITEM_1
	call PlaySound
	SetEvent EVENT_ORANGE_MINIGAME_LUANA
	ld a, SFX_SLOTS_REWARD
	call PlaySound
	ld a, 1
	call OrangeCrewMinigame_ShowResult
	ret
.failed
	xor a
	call OrangeCrewMinigame_ShowResult
	ret

OrangeCrewMinigame_LuanaToggle::
; toggle bit wOrangeCrewMinigameCoord of row wOrangeCrewMinigamePos
	ld a, [wOrangeCrewMinigamePos]
	ld e, a
	ld d, 0
	ld hl, wOrangeCrewMinigameGrid
	add hl, de
	ld b, 1
	ld a, [wOrangeCrewMinigameCoord]
	and a
	jr z, .gotBit
.shift
	sla b
	dec a
	jr nz, .shift
.gotBit
	ld a, [hl]
	xor b
	ld [hl], a
	ret

OrangeCrewMinigame_LuanaCheckSolved::
; a = 1 if the grid matches the Orange Circle solution
	ld hl, wOrangeCrewMinigameGrid
	ld de, OrangeCrewMinigame_LuanaSolution
	ld c, 5
.loop
	ld a, [de]
	ld b, a
	ld a, [hli]
	cp b
	jr nz, .no
	inc de
	dec c
	jr nz, .loop
	ld a, 1
	ret
.no
	xor a
	ret

OrangeCrewMinigame_LuanaDrawClues::
; row clues at x=2..4, y=6..10; column clues at x=6..10, y=3..5
	ld de, OrangeCrewMinigame_LuanaRowClues
	ld b, 5 ; rows remaining
.rowLoop
	push bc
	push de
	ld a, 5
	sub b
	add 6 ; y = 6..10
	ld b, a
	ld c, 2
	call OrangeCrewMinigame_TileAddr
	pop de
	ld a, [de]
	call OrangeCrewMinigame_DrawDigit
	inc de
	ld a, [de]
	call OrangeCrewMinigame_DrawDigit
	inc de
	ld a, [de]
	call OrangeCrewMinigame_DrawDigit
	inc de
	pop bc
	dec b
	jr nz, .rowLoop
	ld hl, OrangeCrewMinigame_LuanaColClues
	ld b, 0 ; column index
.colLoop
	push bc
	ld a, [hli]
	ld [wOrangeCrewMinigameDir], a
	ld a, [hli]
	ld [wOrangeCrewMinigameTimer], a
	ld a, [hli]
	ld [wOrangeCrewMinigameHits], a
	ld c, b
	inc c
	inc c
	inc c
	inc c
	inc c
	inc c ; x = 6 + b
	ld b, 3 ; y = 3
	call OrangeCrewMinigame_TileAddr
	ld a, [wOrangeCrewMinigameDir]
	call OrangeCrewMinigame_DrawDigit
	ld a, [wOrangeCrewMinigameTimer]
	call OrangeCrewMinigame_DrawDigit
	ld a, [wOrangeCrewMinigameHits]
	call OrangeCrewMinigame_DrawDigit
	pop bc
	inc b
	ld a, b
	cp 5
	jr nz, .colLoop
	ret

OrangeCrewMinigame_LuanaDrawGrid::
; draw the 5x5 grid with player marks and the cursor
	ld hl, wOrangeCrewMinigameGrid
	ld b, 5 ; row
.rowLoop
	push hl
	push bc
	ld a, 5
	sub b
	add 6 ; y = 6..10
	ld b, a
	ld c, 5 ; x start
	call OrangeCrewMinigame_TileAddr
	pop bc
	pop hl
	push hl
	push bc
	ld a, [hl]
	ld d, a
	ld e, 5 ; bit counter
.bitLoop
	push bc
	ld a, b
	sub 5
	add 6
	ld b, a
	ld a, 5
	sub e
	ld c, a ; col = 5 - e (bit 0 = leftmost)
	push hl
	push de
	call OrangeCrewMinigame_TileAddr
	ld a, CHARVAL(".")
	bit 0, d
	jr z, .empty
	ld a, CHARVAL("X")
.empty
	ld [hl], a
	pop de
	pop hl
	pop bc
	; next bit of d
	srl d
	dec e
	jr nz, .bitLoop
	pop bc
	pop hl
	inc hl
	dec b
	jr nz, .rowLoop
	; draw the cursor
	ld a, [wOrangeCrewMinigameCoord]
	add 5
	ld c, a
	ld a, [wOrangeCrewMinigamePos]
	add 6
	ld b, a
	call OrangeCrewMinigame_TileAddr
	ld a, CHARVAL("V")
	ld [hl], a
	ret

OrangeCrewMinigame_ShowTimeBar::
	ld hl, wOrangeCrewMinigameFrame
	ld a, [hl]
	ld b, 0
.barLoop
	cp 12
	jr c, .draw
	sub 12
	inc b
	jr .barLoop
.draw
	hlcoord 0, 15
.barDraw
	ld a, b
	and a
	ret z
	ld a, CHARVAL("-")
	ld [hli], a
	dec b
	jr .barDraw

OrangeCrewMinigame_LuanaTitle: db "LUANA: PICROSS PARLOUR@"

; bit n = column n (0 = leftmost)
OrangeCrewMinigame_LuanaSolution:
	db %01110 ; ###..
	db %10001 ; #...#
	db %10101 ; #.#.#
	db %10001 ; #...#
	db %01110 ; ###..

; three digit tiles per clue ($ff = blank)
OrangeCrewMinigame_LuanaRowClues:
	db $ff, $ff, 3 ; ###..
	db $ff, 1, 1   ; #...#
	db 1, 1, 1     ; #.#.#
	db $ff, 1, 1   ; #...#
	db $ff, $ff, 3 ; ###..

OrangeCrewMinigame_LuanaColClues:
	db $ff, $ff, 3 ; col 0
	db $ff, 1, 1   ; col 1
	db 1, 1, 1     ; col 2
	db $ff, 1, 1   ; col 3
	db $ff, $ff, 3 ; col 4


; ---------------------------------------------------------------------------
; DRAKE - Orange Tower gauntlet (4-Crew gate, goal 073)
; ---------------------------------------------------------------------------
OrangeCrewMinigame_Drake::
	CheckEvent EVENT_ORANGE_MINIGAME_CISSY
	jp z, .locked
	CheckEvent EVENT_ORANGE_MINIGAME_RUDY
	jp z, .locked
	CheckEvent EVENT_ORANGE_MINIGAME_DANNY
	jp z, .locked
	CheckEvent EVENT_ORANGE_MINIGAME_LUANA
	jp z, .locked
	call OrangeCrewMinigame_Begin
	ld de, OrangeCrewMinigame_DrakeTitle
	call OrangeCrewMinigame_DrawTitle
	ld a, 1
	ld [wOrangeCrewMinigamePos], a ; sweeping marker x
	ld a, 0
	ld [wOrangeCrewMinigameDir], a ; 0 = moving right
	ld a, 4
	ld [wOrangeCrewMinigameShots], a ; gauntlet rounds
	ld a, 8
	ld [wOrangeCrewMinigameFrame], a ; sweep speed
.loop
	call OrangeCrewMinigame_ClearPlayfield
	ld c, 9
	ld b, 8
	call OrangeCrewMinigame_TileAddr
	ld a, CHARVAL("O") ; Orange Circle badge
	ld [hl], a
	ld a, [wOrangeCrewMinigamePos]
	ld c, a
	ld b, 8
	call OrangeCrewMinigame_TileAddr
	ld a, CHARVAL("V") ; player marker
	ld [hl], a
	ld b, $40
	call OrangeCrewMinigame_DrawHUD
	call OrangeCrewMinigame_Tick
	ld hl, wOrangeCrewMinigameFrame
	dec [hl]
	jr nz, .checkFire
	ld a, [wOrangeCrewMinigameShots]
	add 2 ; each round gets faster
	ld [hl], a
	ld a, [wOrangeCrewMinigameDir]
	and a
	jr z, .moveRight
	ld hl, wOrangeCrewMinigamePos
	dec [hl]
	ld a, [hl]
	cp 1
	jr nz, .checkFire
	xor a
	ld [wOrangeCrewMinigameDir], a
	ld [hl], 1
	jr .checkFire
.moveRight
	ld hl, wOrangeCrewMinigamePos
	inc [hl]
	ld a, [hl]
	cp 17
	jr nz, .checkFire
	ld a, 1
	ld [wOrangeCrewMinigameDir], a
	ld [hl], 17
.checkFire
	ldh a, [hJoyPressed]
	and PAD_A
	jp z, .loop
	ld a, [wOrangeCrewMinigamePos]
	cp 9
	jr z, .hit
	ld a, SFX_DENIED
	call PlaySound
	jr .nextRound
.hit
	ld b, $10
	call OrangeCrewMinigame_AddPoints
	ld a, SFX_TINK
	call PlaySound
.nextRound
	ld hl, wOrangeCrewMinigameShots
	dec [hl]
	jp nz, .loop
	ld b, $40
	call OrangeCrewMinigame_CheckGoal
	and a
	jr z, .failed
	SetEvent EVENT_ORANGE_MINIGAME_DRAKE
	ld a, SFX_SLOTS_REWARD
	call PlaySound
	ld a, 1
	call OrangeCrewMinigame_ShowResult
	ret
.failed
	xor a
	call OrangeCrewMinigame_ShowResult
	ret

.locked
	ld hl, OrangeCrewMinigame_DrakeLockedText
	call PrintText
	ret

OrangeCrewMinigame_DrakeTitle: db "DRAKE: TOWER GAUNTLET@"

OrangeCrewMinigame_DrakeLockedText:
	text_far _OrangeCrewMinigameDrakeLockedText
	text_end
