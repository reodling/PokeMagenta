; Orange Crew minigame result text

_OrangeCrewMinigamePassText::
	text "TRIAL CLEARED!"
	line "Your score:"
	text_bcd wMinigameScore, 2 | LEADING_ZEROES | LEFT_ALIGN
	text " PTS!"
	para "The ORANGE CREW"
	line "nods in respect!"
	prompt

_OrangeCrewMinigameFailText::
	text "TRIAL FAILED!"
	line "Your score:"
	text_bcd wMinigameScore, 2 | LEADING_ZEROES | LEFT_ALIGN
	text " PTS!"
	para "Try again when"
	line "you're ready!"
	prompt

_OrangeCrewMinigameDrakeLockedText::
	text "DRAKE: Clear all"
	line "four CREW trials"
	cont "before my own!"
	done
