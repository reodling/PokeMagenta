BondBridge_Script:
	jp EnableAutoTextBoxDrawing
BondBridge_TextPointers:
	def_text_pointers
	dw_const BondBridgeT1, TEXT_BOND_BRIDGE_OBJ_1
	dw_const BondBridgeT2, TEXT_BOND_BRIDGE_OBJ_2
BondBridgeT1:
	text_far _BondBridgeText1
	text_end
BondBridgeT2:
	text_far _BondBridgeText2
	text_end
