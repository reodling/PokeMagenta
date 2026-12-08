_BluesHouseCyanRivalAtLabText::
	text "MAGENTA: Oh, "
	line "<PLAYER>. <RIVAL>"
	cont "is at Grandpa's'"
	cont "lab, naturally."
	done

_BluesHouseBlueRivalAtLabText::
	text "BLUE: Yo <PLAYER>!"
	line "<RIVAL> is over"
	cont "at Gramps' lab."
	done

_BluesHouseMAGENTAOfferMapText::
	text "MAGENTA: Grampa "
	line "sent on an "
	cont "Errand? Here,"
	cont "you won't get"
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
	text "MAGENTA: Use the "
	line "TOWN MAP so you "
	cont "don't" wander in"
	para "circles."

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

_BluesHouseCyanWalkingText::
	text "Hi! I'm BLUE"
	line "and MAGENTA's"
	cont " little bro!"

	para "Spending time with"
	line "your #MON makes"
	cont "them trust you!"
	done

_BluesHouseBlueWalkingText::
	text "BLUE: My little"
	line "bro <RIVAL> is"
	cont "off challenging 
	para "gyms."

	para "Raise your #MON"
	line "right if you want"
	cont "to beat him!"
	done

_BluesHouseTownMapText::
	text "It's a big map!"
	line "This is useful!"
	done
