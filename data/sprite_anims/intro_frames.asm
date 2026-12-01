YellowIntro_AnimatedObjectFramesData:
; entries correspond to INTRO_FRAMESET_* constants (see constants/sprite_anim_constants.asm)
	table_width 2
	dw .Frameset_00
	dw .Frameset_ClefairyFar
	dw .Frameset_ClefairyMid
	dw .Frameset_ClefairyNear
	dw .Frameset_ClefairyUnused
	dw .Frameset_ClefairySurfing
	dw .Frameset_ClefairyFlying
	dw .Frameset_ClefairyThunder
	dw .Frameset_SpeedBar
	dw .Frameset_ClefairyEyes
	dw .Frameset_CheekSparks
	assert_table_length NUM_INTRO_FRAMESETS

.Frameset_00:
	frame INTRO_OAMSET_00, 32
	endanim

.Frameset_ClefairyFar:
	frame INTRO_OAMSET_CLEFAIRY_FAR_1, 4
	frame INTRO_OAMSET_CLEFAIRY_FAR_2, 4
	frame INTRO_OAMSET_CLEFAIRY_FAR_3, 4
	dorestart

.Frameset_ClefairyMid:
	frame INTRO_OAMSET_CLEFAIRY_MID_1, 4
	frame INTRO_OAMSET_CLEFAIRY_MID_2, 4
	frame INTRO_OAMSET_CLEFAIRY_MID_3, 4
	dorestart

.Frameset_ClefairyNear:
	frame INTRO_OAMSET_CLEFAIRY_NEAR_1, 4
	frame INTRO_OAMSET_CLEFAIRY_NEAR_2, 4
	frame INTRO_OAMSET_CLEFAIRY_NEAR_3, 4
	dorestart

.Frameset_ClefairyUnused:
	frame INTRO_OAMSET_CLEFAIRY_UNUSED, 32
	endanim

.Frameset_ClefairySurfing:
	frame INTRO_OAMSET_CLEFAIRY_SURFING, 32
	endanim

.Frameset_ClefairyFlying:
	frame INTRO_OAMSET_CLEFAIRY_FLYING, 32
	endanim

.Frameset_ClefairyThunder:
	frame INTRO_OAMSET_CLEFAIRY_THUNDER, 32
	endanim

.Frameset_SpeedBar:
	frame INTRO_OAMSET_SPEED_BAR, 32
	endanim

.Frameset_ClefairyEyes:
	frame INTRO_OAMSET_CLEFAIRY_EYES_1, 31
	frame INTRO_OAMSET_CLEFAIRY_EYES_3, 2
	frame INTRO_OAMSET_CLEFAIRY_EYES_1, 2
	frame INTRO_OAMSET_CLEFAIRY_EYES_3, 2
	frame INTRO_OAMSET_CLEFAIRY_EYES_1, 31
	frame INTRO_OAMSET_CLEFAIRY_EYES_3, 2
	frame INTRO_OAMSET_CLEFAIRY_EYES_1, 23
	frame INTRO_OAMSET_CLEFAIRY_EYES_2, 32
	endanim

.Frameset_CheekSparks:
	frame INTRO_OAMSET_CHEEK_SPARKS_1, 4
	frame INTRO_OAMSET_CHEEK_SPARKS_2, 4
	dorestart
