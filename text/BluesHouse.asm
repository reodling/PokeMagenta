_BluesHouseCyanRivalAtLabText::
	text "CYAN: Oh, hi,"
	line "<PLAYER>. <RIVAL>"
	cont "is out at Gramps'"
	cont "lab, naturally."
	done

_BluesHouseBlueRivalAtLabText::
	text "BLUE: Yo <PLAYER>!"
	line "<RIVAL> is over"
	cont "at Gramps' lab."
	done

_BluesHouseCyanOfferMapText::
	text "CYAN: Gramps sent"
	line "you on an errand?"
	cont "How sweet! Here,"
	cont "try not to get"
	cont "lost with this."
	prompt

_BluesHouseBlueOfferMapText::
	text "BLUE: Gramps got"
	line "you running an"
	cont "errand? Here, take"
	cont "this TOWN MAP!"
	prompt

_GotMapText::
	text "<PLAYER> got a"
	line "@"
	text_ram wStringBuffer
	text "!@"
	text_end

_BluesHouseDaisyBagFullText::
	text "You have too much"
	line "stuff with you."
	done

_BluesHouseCyanUseMapText::
	text "CYAN: Use the TOWN"
	line "MAP so you don't"
	cont "wander in circles."

	para "Do try to keep"
	line "up, <PLAYER>!"
	done

_BluesHouseBlueUseMapText::
	text "BLUE: Use the TOWN"
	line "MAP to check where"
	cont "you are."

	para "Smell ya later,"
	line "<PLAYER>!"
	done

_BluesHouseMagentaWalkingText::
	text "MAGENTA: Hi! I'm"
	line "TRACE, BLUE and"
	cont "CYAN's little bro!"

	para "Spending time with"
	line "your #MON makes"
	cont "them trust you!"
	done

_BluesHouseBlueWalkingText::
	text "BLUE: My little"
	line "bro TRACE is off"
	cont "challenging gyms."

	para "Raise your #MON"
	line "right if you want"
	cont "to beat him!"
	done

_BluesHouseTownMapText::
	text "It's a big map!"
	line "This is useful!"
	done
