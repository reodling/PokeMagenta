OneIslandPC_Script:
	jp EnableAutoTextBoxDrawing
OneIslandPC_TextPointers:
	def_text_pointers
	dw_const OneIslandPCT1, TEXT_ONE_ISLAND_PC_OBJ_1
	dw_const OneIslandPCT2, TEXT_ONE_ISLAND_PC_OBJ_2
	dw_const OneIslandPCT3, TEXT_ONE_ISLAND_PC_OBJ_3
OneIslandPCT1:
	text_far _OneIslandPCText1
	text_end
OneIslandPCT2:
	text_far _OneIslandPCText2
	text_end
OneIslandPCT3:
	script_pokecenter_nurse
