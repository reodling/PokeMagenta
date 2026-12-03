NavelRock_Script:
	jp EnableAutoTextBoxDrawing
NavelRock_TextPointers:
	def_text_pointers
	dw_const NavelRockT1, TEXT_NAVEL_ROCK_OBJ_1
NavelRockT1:
	text_asm
	farcall SeagallopFerryMenu
	jp TextScriptEnd
