TradeCenter_Script:
	farcall RunTradeCenterScript
	ret

TradeCenter_TextPointers:
	def_text_pointers
	dw_const TradeCenterOpponentText, TEXT_TRADECENTER_OPPONENT

TradeCenterOpponentText:
	text_asm
	farcall RunPrizeExchangeMenu
	jp TextScriptEnd
