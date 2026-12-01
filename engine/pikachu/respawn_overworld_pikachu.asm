RespawnOverworldClefairy:
	callfar IsThisPartyMonStarterClefairy
	ret nc
	ld a, CLEFAIRY_SPAWN_DELAYED
	ld [wClefairySpawnState], a
	ret
