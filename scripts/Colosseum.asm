Colosseum_Script:
	call Serial_TryEstablishingExternallyClockedConnection
	farcall RunColosseumScript
	ret

Colosseum_TextPointers:
	def_text_pointers
	dw_const ColosseumReceptionistText, TEXT_COLOSSEUM_RECEPTIONIST
	dw_const ColosseumOpponentText,     TEXT_COLOSSEUM_OPPONENT

ColosseumOpponentText:
	text_asm
	farcall RunColosseumOpponent
	jp TextScriptEnd

ColosseumReceptionistText:
	script_cable_club_receptionist
