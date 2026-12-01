TextScriptEndingText::
	text_end

TextScriptEnd::
	ld hl, TextScriptEndingText
	ret

ExclamationText::
	text_far _ExclamationText
	text_end

GroundRoseText::
	text_far _GroundRoseText
	text_end

BoulderText::
	text_far _BoulderText
	text_end

BoulderTextScript::
text_asm
	farjp _BoulderTextScript

	text_end

CalmWaterText::
	text_asm
	farjp _CalmWaterText

CutTreeText::
	text_asm
	farjp _CutTreeText

UsedCutAltText::
	text_far _UsedCutText
	text_end

MartSignText::
	text_far _MartSignText
	text_end

PokeCenterSignText::
	text_far _PokeCenterSignText
	text_end

PickUpItemText::
	text_asm
	predef PickUpItem
	jp TextScriptEnd
