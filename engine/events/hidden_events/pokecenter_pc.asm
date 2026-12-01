OpenPokemonCenterPC:
	call EnableAutoTextBoxDrawing
	ld a, 1 << BIT_NO_AUTO_TEXT_BOX
	ld [wAutoTextBoxDrawingControl], a
	tx_pre_jump PokemonCenterPCText

PokemonCenterPCText::
	script_pokecenter_pc

DigitalLeaguePC::
	call EnableAutoTextBoxDrawing
	tx_pre_jump DigitalLeaguePCText

DigitalLeaguePCText::
	text_asm
	farcall RunColosseumOpponent
	jp TextScriptEnd


CableClubWallSignText::
	text_far _CableClubWallSignText
	text_end

_CableClubWallSignText:
	text "CABLE CLUB"
	line "DIGITAL LEAGUE!"
	done


DigitalLeagueConsoleText::
	text_asm
	farcall RunColosseumOpponent
	jp TextScriptEnd
