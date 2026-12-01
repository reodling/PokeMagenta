ClefairyEmotion0:
	db $ff

ClefairyEmotionExcited:
	pikaemotion_dummy2
	pikaemotion_emotebubble SMILE_BUBBLE
	pikaemotion_pcm PikachuCry35
	pikaemotion_pikapic PikaPicAnimScript_Excited
	db $ff

ClefairyEmotionJoy:
	pikaemotion_dummy2
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_LOADEXTRAPIKASPRITES
	pikaemotion_emotebubble HEART_BUBBLE
	pikaemotion_pcm PikachuCry5
	pikaemotion_pikapic PikaPicAnimScript_Joy
	db $ff

ClefairyEmotionJump:
	pikaemotion_dummy2
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_LOADEXTRAPIKASPRITES
	pikaemotion_movement ClefairyMovementData_FastJump
	pikaemotion_pcm PikachuCry1
	pikaemotion_movement ClefairyMovementData_FastJump
	pikaemotion_pikapic PikaPicAnimScript_Jump
	db $ff

ClefairyEmotionHappy:
	pikaemotion_dummy2
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_LOADEXTRAPIKASPRITES
	pikaemotion_movement ClefairyMovementData_Jump
	pikaemotion_pcm PikachuCry29
	pikaemotion_pikapic PikaPicAnimScript_Happy
	db $ff

ClefairyEmotionBlink:
	pikaemotion_dummy2
	pikaemotion_pcm
	pikaemotion_pikapic PikaPicAnimScript_Blink2
	db $ff

ClefairyEmotionSmile:
	pikaemotion_dummy2
	pikaemotion_pcm PikachuCry39
	pikaemotion_pikapic PikaPicAnimScript_Smile
	db $ff

ClefairyEmotionSad:
	pikaemotion_dummy2
	pikaemotion_pcm PikachuCry31
	pikaemotion_pikapic PikaPicAnimScript_Sad
	db $ff

ClefairyEmotionSideBlink:
	pikaemotion_dummy2
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_LOADEXTRAPIKASPRITES
	pikaemotion_pcm
	pikaemotion_movement ClefairyMovementData_TurnToSide
	pikaemotion_emotebubble SKULL_BUBBLE
	pikaemotion_pikapic PikaPicAnimScript_SideBlink
	db $ff

ClefairyEmotionEarTwitch:
	pikaemotion_dummy2
	pikaemotion_pcm PikachuCry40
	pikaemotion_pikapic PikaPicAnimScript_EarTwitch
	db $ff

ClefairyEmotionBackTurn:
	pikaemotion_dummy2
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_LOADEXTRAPIKASPRITES
	pikaemotion_pcm PikachuCry6
	pikaemotion_movement ClefairyMovementData_TurnAwayFromPlayer
	pikaemotion_emotebubble SKULL_BUBBLE
	pikaemotion_pikapic PikaPicAnimScript_BackTurn
	db $ff

ClefairyEmotionSleep:
	pikaemotion_emotebubble ZZZ_BUBBLE
	pikaemotion_pcm PikachuCry37
	pikaemotion_pikapic PikaPicAnimScript_Sleep
	db $ff

ClefairyEmotionBored:
	pikaemotion_dummy2
	pikaemotion_pcm
	pikaemotion_pikapic PikaPicAnimScript_Bored
	db $ff

ClefairyEmotionSide:
	pikaemotion_dummy2
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_LOADEXTRAPIKASPRITES
	pikaemotion_movement ClefairyMovementData_TurnToSide
	pikaemotion_pikapic PikaPicAnimScript_Side
	db $ff

ClefairyEmotionAngryBolt:
	pikaemotion_dummy2
	pikaemotion_emotebubble BOLT_BUBBLE
	pikaemotion_pcm PikachuCry10
	pikaemotion_pikapic PikaPicAnimScript_AngryBolt
	db $ff

ClefairyEmotionFistPump:
	pikaemotion_dummy2
	pikaemotion_pcm PikachuCry34
	pikaemotion_pikapic PikaPicAnimScript_FistPump
	db $ff

ClefairyEmotionHeart:
	pikaemotion_dummy2
	pikaemotion_pcm PikachuCry33
	pikaemotion_pikapic PikaPicAnimScript_Heart
	db $ff

ClefairyEmotionMad:
	pikaemotion_dummy2
	pikaemotion_pcm PikachuCry13
	pikaemotion_pikapic PikaPicAnimScript_Mad
	db $ff

ClefairyEmotionWink:
	pikaemotion_dummy2
	pikaemotion_pcm
	pikaemotion_pikapic PikaPicAnimScript_Wink
	db $ff

ClefairyEmotion2Hearts:
	pikaemotion_dummy2
	pikaemotion_emotebubble HEART_BUBBLE
	pikaemotion_pcm PikachuCry33
	pikaemotion_pikapic PikaPicAnimScript_2Hearts
	db $ff

ClefairyEmotionLove:
	pikaemotion_dummy2
	pikaemotion_emotebubble HEART_BUBBLE
	pikaemotion_pcm PikachuCry5
	pikaemotion_pikapic PikaPicAnimScript_Love
	db $ff

ClefairyEmotionBucket:
	pikaemotion_dummy2
	pikaemotion_emotebubble FISH_BUBBLE
	pikaemotion_pcm
	pikaemotion_pikapic PikaPicAnimScript_Bucket
	db $ff

ClefairyEmotionScared:
	pikaemotion_dummy2
	pikaemotion_pcm PikachuCry4
	pikaemotion_pikapic PikaPicAnimScript_Scared
	db $ff

ClefairyEmotionConfused:
	pikaemotion_dummy2
	pikaemotion_pcm PikachuCry19
	pikaemotion_pikapic PikaPicAnimScript_Confused
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_SHOWMAPVIEW
	db $ff

ClefairyEmotionHeadShake:
	pikaemotion_dummy2
	pikaemotion_emotebubble EXCLAMATION_BUBBLE
	pikaemotion_pcm
	pikaemotion_pikapic PikaPicAnimScript_HeadShake
	db $ff

ClefairyEmotionLightning:
	pikaemotion_dummy2
	pikaemotion_emotebubble BOLT_BUBBLE
	pikaemotion_pcm PikachuCry35
	pikaemotion_pikapic PikaPicAnimScript_Lightning
	db $ff

ClefairyEmotionWakeUp:
	pikaemotion_dummy2
	pikaemotion_emotebubble ZZZ_BUBBLE
	pikaemotion_pcm PikachuCry37
	pikaemotion_pikapic PikaPicAnimScript_WakeUp
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_SHOWMAPVIEW
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_CHECKPEWTERCENTER
	db $ff

ClefairyEmotionSurprised:
	pikaemotion_dummy2
	pikaemotion_pcm PikachuCry9
	pikaemotion_pikapic PikaPicAnimScript_Surprised
	db $ff

ClefairyEmotionCry:
	pikaemotion_dummy2
	pikaemotion_pcm PikachuCry15
	pikaemotion_pikapic PikaPicAnimScript_Cry
	db $ff

ClefairyEmotionJoy2:
	pikaemotion_pcm PikachuCry5
	pikaemotion_pikapic PikaPicAnimScript_Joy
	db $ff

ClefairyEmotionLove2:
	pikaemotion_9
	pikaemotion_emotebubble HEART_BUBBLE
	pikaemotion_pcm PikachuCry5
	pikaemotion_pikapic PikaPicAnimScript_Love
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_SHOWMAPVIEW
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_LOADFONT
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_CHECKLAVENDERTOWER
	db $ff

ClefairyEmotionConfused2:
	pikaemotion_pcm PikachuCry19
	pikaemotion_pikapic PikaPicAnimScript_Confused
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_SHOWMAPVIEW
	pikaemotion_subcmd PIKAEMOTION_SUBCMD_CHECKBILLSHOUSE
	db $ff

ClefairyEmotionConfused3:
	pikaemotion_pcm PikachuCry26
	pikaemotion_pikapic PikaPicAnimScript_Confused
	db $ff

ClefairyMovementData_TurnAwayFromPlayer:
	db CLEFMOVEMENT_DELAY
	db $39,  2 - 1
	db $3e, 31 - 1
	db CLEFMOVEMENT_END

ClefairyMovementData_TurnToSide:
	db CLEFMOVEMENT_DELAY
	db $39,  1 - 1
	db $3e, 31 - 1
	db CLEFMOVEMENT_END

ClefairyMovementData_FastJump:
	db CLEFMOVEMENT_DELAY
	db $3c, 8 - 1, (2 << 4) | (16 - 1)
	db $3c, 8 - 1, (2 << 4) | (16 - 1)
	db CLEFMOVEMENT_END

ClefairyMovementData_Spin:
	db $3b, 32 - 1, 4 - 1
	db CLEFMOVEMENT_END

ClefairyMovementData_Jump:
	db CLEFMOVEMENT_DELAY
	db $3c, 16 - 1, (1 << 4) | (16 - 1)
	db $3c, 16 - 1, (1 << 4) | (16 - 1)
	db CLEFMOVEMENT_END

ClefairyMovementData_WalkDiamond: ; unused
	db CLEFMOVEMENT_DELAY
	db $05, 8 - 1
	db $39, 1 - 1
	db $05, 8 - 1
	db $06, 8 - 1
	db $39, 1 - 1
	db $06, 8 - 1
	db $08, 8 - 1
	db $39, 1 - 1
	db $08, 8 - 1
	db $07, 8 - 1
	db $39, 1 - 1
	db $07, 8 - 1
	db CLEFMOVEMENT_END
