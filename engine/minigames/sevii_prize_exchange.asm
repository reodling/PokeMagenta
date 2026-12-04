SeviiMinigamePrizeExchange::
ld hl, .IntroText
call PrintText
.menuLoop
hlcoord 0, 0
lb bc, 11, 18
call TextBoxBorder
call .DrawMenu
call UpdateSprites
ld hl, wTopMenuItemY
ld a, 2
ld [hli], a ; wTopMenuItemY
ld a, 1
ld [hli], a ; wTopMenuItemX
xor a
ld [hli], a ; wCurrentMenuItem
inc hl
ld a, 4 ; 4 prizes + EXIT (0..4)
ld [hli], a ; wMaxMenuItem
ld a, PAD_A | PAD_B
ld [hli], a ; wMenuWatchedKeys
xor a
ld [hl], a ; wLastMenuItem
call HandleMenuInput
bit B_PAD_B, a
jr nz, .exit
ld a, [wCurrentMenuItem]
cp 4
jr z, .exit
ld c, a
ld b, 0
ld hl, .PrizeTable
add hl, bc
add hl, bc
add hl, bc
ld a, [hli]
ld d, a ; item ID
ld a, [hli]
ld e, a ; BCD low byte
ld a, [hl]
ld b, a ; BCD high byte (cost = B:E in BCD)
push de
push bc
; Compare wSurfingMinigameHiScore (little-endian BCD) >= B:E
ld hl, wSurfingMinigameHiScore + 1
ld a, [hld] ; high byte
cp b
jr c, .notEnough
jr nz, .canAfford
ld a, [hl] ; low byte
cp e
jr c, .notEnough
.canAfford
pop bc
pop de
push de
push bc
ld b, d
ld c, 1
call GiveItem
jr nc, .bagFull
pop bc
pop de
; Subtract BCD cost B:E from wSurfingMinigameHiScore
ld hl, wSurfingMinigameHiScore
ld a, [hl]
sub e
daa
ld [hli], a
ld a, [hl]
sbc b
daa
ld [hl], a
ld a, SFX_GET_ITEM_1
call PlaySound
ld hl, .RedeemedText
call PrintText
jp .menuLoop
.notEnough
pop bc
pop de
ld hl, .NotEnoughPointsText
call PrintText
jp .menuLoop
.bagFull
pop bc
pop de
ld hl, .BagFullText
call PrintText
jp .menuLoop
.exit
ld hl, .GoodbyeText
call PrintText
ret

.DrawMenu:
hlcoord 2, 2
ld de, .Prize0Text
call PlaceString
hlcoord 2, 4
ld de, .Prize1Text
call PlaceString
hlcoord 2, 6
ld de, .Prize2Text
call PlaceString
hlcoord 2, 8
ld de, .Prize3Text
call PlaceString
hlcoord 2, 10
ld de, .ExitText
call PlaceString
ret

.PrizeTable:
; item_id, bcd_low, bcd_high
db WATER_STONE, $00, $05 ;  500 PTS
db SUN_STONE,   $00, $08 ;  800 PTS
db RARE_CANDY,  $00, $10 ; 1000 PTS
db PP_UP,       $00, $12 ; 1200 PTS

.Prize0Text: db "WATER STONE 500P@"
.Prize1Text: db "SUN STONE   800P@"
.Prize2Text: db "RARE CANDY 1000P@"
.Prize3Text: db "PP UP      1200P@"
.ExitText:   db "EXIT@"

.IntroText:
text "Welcome to the"
line "BEACH PRIZE DESK!"

para "Your SURFING PTS:"
line "@"
text_bcd wSurfingMinigameHiScore, 2 | LEADING_ZEROES | LEFT_ALIGN
text " PTS!"
prompt

.RedeemedText:
text "Here's your prize!"
line "Hang ten, buddy!"
prompt

.NotEnoughPointsText:
text "You don't have"
line "enough SURF PTS!"
prompt

.BagFullText:
text "Your BAG is full!"
line "Make some room!"
prompt

.GoodbyeText:
text "Come back after"
line "riding big waves!"
done
