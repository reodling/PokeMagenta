PikaPicAnimThunderboltPals:
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db -1 ; end

PikaPicAnimScript_Unused1: ; unreferenced
	pikapic_loadgfx ClefairyBlink1Pic
	pikapic_loadgfx ClefairySmile1Pic
	pikapic_loadgfx ClefairySprite
	pikapic_animation PikaPicAnimBGFrames_1, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_2, $b2, $5, $5
	pikapic_animation PikaPicAnimBGFrames_3, $b6, $5, $5
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Blink1:
PikaPicAnimScript_Blink2:
PikaPicAnimScript_Blink3:
	pikapic_setduration 40
	pikapic_loadgfx ClefairyBlink1Pic
	pikapic_loadgfx ClefairyBlink2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_6, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry PikachuCry3
	pikapic_looptofinish

PikaPicAnimScript_Excited:
	pikapic_setduration 44
	pikapic_loadgfx ClefairyExcited1Pic
	pikapic_loadgfx ClefairyExcited2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_7, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_EarTwitch:
	pikapic_setduration 80
	pikapic_loadgfx ClefairyEarTwitch1Pic
	pikapic_loadgfx ClefairyEarTwitch2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_8, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Happy:
	pikapic_setduration 70
	pikapic_loadgfx ClefairyHappy1Pic
	pikapic_loadgfx ClefairyHappy2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_9, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Sad:
	pikapic_setduration 32
	pikapic_loadgfx ClefairySad1Pic
	pikapic_loadgfx ClefairySad2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_10, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_SideBlink:
	pikapic_setduration 50
	pikapic_loadgfx ClefairySideBlink1Pic
	pikapic_loadgfx ClefairySideBlink2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_11, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry PikachuCry38
	pikapic_looptofinish

PikaPicAnimScript_Jump:
	pikapic_setduration 58
	pikapic_loadgfx ClefairyJump1Pic
	pikapic_loadgfx ClefairyJump2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_12, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Smile:
	pikapic_setduration 44
	pikapic_loadgfx ClefairySmile1Pic
	pikapic_loadgfx ClefairySmile2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_13, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_BackTurn:
	pikapic_setduration 56
	pikapic_loadgfx ClefairyBackTurn1Pic
	pikapic_loadgfx ClefairyBackTurn2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_14, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Joy:
	pikapic_setduration 56
	pikapic_loadgfx ClefairyJoy1Pic
	pikapic_loadgfx ClefairyJoy2GFX
	pikapic_loadgfx ClefairyJoy3GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_16, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Sleep:
	pikapic_setduration 100
	pikapic_loadgfx ClefairySleep1Pic
	pikapic_loadgfx ClefairySleep2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_17, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Bored:
	pikapic_setduration 50
	pikapic_loadgfx ClefairyBored1Pic
	pikapic_loadgfx ClefairyBored2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_18, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry PikachuCry25
	pikapic_looptofinish

PikaPicAnimScript_Side:
	pikapic_setduration 50
	pikapic_loadgfx ClefairySide1Pic
	pikapic_loadgfx ClefairySide2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_19, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_AngryBolt:
	pikapic_setduration 40
	pikapic_loadgfx ClefairyAngryBolt1Pic
	pikapic_loadgfx ClefairyAngryBolt2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_20, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_FistPump:
	pikapic_setduration 50
	pikapic_loadgfx ClefairyFistPump1Pic
	pikapic_loadgfx ClefairyFistPump2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_21, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Heart:
	pikapic_setduration 32
	pikapic_loadgfx ClefairyHeart1Pic
	pikapic_loadgfx ClefairyHeart2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_22, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Mad:
	pikapic_setduration 100
	pikapic_loadgfx ClefairyMad1Pic
	pikapic_loadgfx ClefairyMad2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_23, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Wink:
	pikapic_setduration 32
	pikapic_loadgfx ClefairyWink1GFX
	pikapic_loadgfx ClefairyWink2GFX
	pikapic_animation PikaPicAnimBGFrames_5, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_24, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry PikachuCry18
	pikapic_looptofinish

PikaPicAnimScript_2Hearts:
	pikapic_setduration 44
	pikapic_loadgfx Clefairy2Hearts1Pic
	pikapic_loadgfx Clefairy2Hearts2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_25, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Love:
	pikapic_setduration 50
	pikapic_loadgfx ClefairyLove1Pic
	pikapic_loadgfx ClefairyLove2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_26, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Bucket:
	pikapic_setduration 40
	pikapic_loadgfx ClefairyBucket1Pic
	pikapic_loadgfx ClefairyBucket2GFX
	pikapic_loadgfx ClefairyBucket3GFX
	pikapic_loadgfx ClefairyBucket4GFX
	pikapic_loadgfx ClefairyBucket5GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_27, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry PikachuCry20
	pikapic_looptofinish

PikaPicAnimScript_Scared:
	pikapic_setduration 40
	pikapic_loadgfx ClefairyScared1GFX
	pikapic_loadgfx ClefairyScared2GFX
	pikapic_animation PikaPicAnimBGFrames_5, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_28, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Confused:
	pikapic_setduration 70
	pikapic_loadgfx ClefairyConfused1GFX
	pikapic_loadgfx ClefairyConfused2GFX
	pikapic_animation PikaPicAnimBGFrames_5, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_29, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_HeadShake:
	pikapic_setduration 60
	pikapic_loadgfx ClefairyHeadShake1GFX
	pikapic_loadgfx ClefairyHeadShake2GFX
	pikapic_animation PikaPicAnimBGFrames_5, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_30, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Lightning:
	pikapic_setduration 50
	pikapic_loadgfx ClefairyLightning1Pic
	pikapic_loadgfx ClefairyLightning2GFX
	pikapic_loadgfx ClefairyLightning3GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_31, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_writebyte 13
	pikapic_waitbgmap
	pikapic_thunderbolt
	pikapic_ret

PikaPicAnimScript_Unused2: ; unreferenced
	pikapic_waitbgmap
PikaPicAnimScript_WakeUp:
	pikapic_setduration 100
	pikapic_loadgfx ClefairySleep1Pic
	pikapic_loadgfx ClefairySleep2GFX
	pikapic_loadgfx ClefairyWakeUp1GFX
	pikapic_loadgfx ClefairyWakeUp2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_32, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Surprised:
	pikapic_setduration 30
	pikapic_loadgfx ClefairySurprised1Pic
	pikapic_loadgfx ClefairySurprised2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_33, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Cry:
	pikapic_setduration 64
	pikapic_loadgfx PikachuCry1Pic
	pikapic_loadgfx PikachuCry2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_34, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

MACRO pikapicanimgfx
	IF _NARG == 2
	\2_id::
		db \1  ; size (-1 if compressed)
		dba \2 ; pointer
	ELSE
		db \1 ; size
		dbw \2, \3 ; bank, address
	ENDC
ENDM

PikaPicAnimGFXHeaders:
	pikapicanimgfx  1, $39, NULL            ; 00
	pikapicanimgfx -1, ClefairyBlink1Pic     ; 01
	pikapicanimgfx  5, ClefairyBlink2GFX     ; 02
	pikapicanimgfx -1, ClefairyExcited1Pic   ; 03
	pikapicanimgfx 10, ClefairyExcited2GFX   ; 04
	pikapicanimgfx -1, ClefairyEarTwitch1Pic ; 05
	pikapicanimgfx  6, ClefairyEarTwitch2GFX ; 06
	pikapicanimgfx -1, ClefairyHappy1Pic     ; 07
	pikapicanimgfx 20, ClefairyHappy2GFX     ; 08
	pikapicanimgfx -1, ClefairySad1Pic       ; 09
	pikapicanimgfx  4, ClefairySad2GFX       ; 0a
	pikapicanimgfx -1, ClefairySideBlink1Pic ; 0b
	pikapicanimgfx  4, ClefairySideBlink2GFX ; 0c
	pikapicanimgfx -1, ClefairyJump1Pic      ; 0d
	pikapicanimgfx 25, ClefairyJump2GFX      ; 0e
	pikapicanimgfx -1, ClefairySmile1Pic     ; 0f
	pikapicanimgfx 10, ClefairySmile2GFX     ; 00
	pikapicanimgfx -1, ClefairyBackTurn1Pic  ; 11
	pikapicanimgfx  6, ClefairyBackTurn2GFX  ; 12
	pikapicanimgfx -1, ClefairyJoy1Pic       ; 13
	pikapicanimgfx 25, ClefairyJoy2GFX       ; 14
	pikapicanimgfx 25, ClefairyJoy3GFX       ; 15
	pikapicanimgfx -1, ClefairySleep1Pic     ; 16
	pikapicanimgfx 25, ClefairySleep2GFX     ; 17
	pikapicanimgfx -1, ClefairyBored1Pic     ; 18
	pikapicanimgfx 25, ClefairyBored2GFX     ; 19
	pikapicanimgfx -1, ClefairySide1Pic      ; 1a
	pikapicanimgfx 25, ClefairySide2GFX      ; 1b
	pikapicanimgfx -1, ClefairyAngryBolt1Pic ; 1c
	pikapicanimgfx 25, ClefairyAngryBolt2GFX ; 1d
	pikapicanimgfx -1, ClefairyFistPump1Pic  ; 1e
	pikapicanimgfx 25, ClefairyFistPump2GFX  ; 1f
	pikapicanimgfx -1, ClefairyHeart1Pic     ; 20
	pikapicanimgfx 25, ClefairyHeart2GFX     ; 21
	pikapicanimgfx -1, ClefairyMad1Pic       ; 22
	pikapicanimgfx 25, ClefairyMad2GFX       ; 23
	pikapicanimgfx 25, ClefairyWink1GFX      ; 24
	pikapicanimgfx 25, ClefairyWink2GFX      ; 25
	pikapicanimgfx -1, Clefairy2Hearts1Pic   ; 26
	pikapicanimgfx 25, Clefairy2Hearts2GFX   ; 27
	pikapicanimgfx -1, ClefairyLove1Pic      ; 28
	pikapicanimgfx 25, ClefairyLove2GFX      ; 29
	pikapicanimgfx -1, ClefairyBucket1Pic    ; 2a
	pikapicanimgfx 25, ClefairyBucket2GFX    ; 2b
	pikapicanimgfx 25, ClefairyBucket3GFX    ; 2c
	pikapicanimgfx 25, ClefairyBucket4GFX    ; 2d
	pikapicanimgfx 25, ClefairyBucket5GFX    ; 2e
	pikapicanimgfx 25, ClefairyScared1GFX    ; 2f
	pikapicanimgfx 25, ClefairyScared2GFX    ; 30
	pikapicanimgfx 25, ClefairyConfused1GFX  ; 31
	pikapicanimgfx 25, ClefairyConfused2GFX  ; 32
	pikapicanimgfx 25, ClefairyHeadShake1GFX ; 33
	pikapicanimgfx 25, ClefairyHeadShake2GFX ; 34
	pikapicanimgfx -1, ClefairyLightning1Pic ; 35
	pikapicanimgfx 25, ClefairyLightning2GFX ; 36
	pikapicanimgfx 25, ClefairyLightning3GFX ; 37
	pikapicanimgfx 25, ClefairyWakeUp1GFX    ; 38
	pikapicanimgfx 25, ClefairyWakeUp2GFX    ; 39
	pikapicanimgfx -1, ClefairySurprised1Pic ; 3a
	pikapicanimgfx 25, ClefairySurprised2GFX ; 3b
	pikapicanimgfx -1, PikachuCry1Pic       ; 3c
	pikapicanimgfx 25, PikachuCry2GFX       ; 3d
	pikapicanimgfx 24, ClefairySprite        ; 3e
