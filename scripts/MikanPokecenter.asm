MikanPokecenter_Script:
	call Serial_TryEstablishingExternallyClockedConnection
	jp EnableAutoTextBoxDrawing

MikanPokecenter_TextPointers:
	def_text_pointers
	dw_const MikanPokecenterNurseText,        TEXT_MIKANPOKECENTER_NURSE
	dw_const MikanPokecenterClerkText,        TEXT_MIKANPOKECENTER_CLERK
	dw_const MikanPokecenterCooltrainerFText, TEXT_MIKANPOKECENTER_COOLTRAINER_F

MikanPokecenterNurseText:
	script_pokecenter_nurse

MikanPokecenterClerkText:
	script_mart ULTRA_BALL, FULL_RESTORE, MAX_POTION, FULL_HEAL, REVIVE, MAX_REPEL

MikanPokecenterCooltrainerFText:
	text_far _MikanPokecenterCooltrainerFText
	text_end
