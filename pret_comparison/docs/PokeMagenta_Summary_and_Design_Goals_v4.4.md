
PokeMagenta — Project Summary & Design Goals (v4.4)

Version: 4.4 (Pure Vanilla Ground-Truth Solver & Sevii Roundtrip Parity) | Date: December 5, 2026 | Repo: reodling/PokeMagenta (main)

1. Core Engineering & Hardware Standards

• Base Disassembly & Toolchain. Built on pret/pokeyellow (RGBDS / GBZ80 assembly) targeting authentic Game Boy (DMG), Game Boy Color (CGB 0x80), and Super Game Boy (SGB) hardware (2,097,152 bytes ROM).
• Upstream Reference Suite (7 Repos in pret_repos/). pret/pokered, pret/pokeyellow, pret/pokestadium, pret/pokefirered, pret/pokegold-spaceworld, pret/pokeemerald, and pret/pokecrystal.
• Core Engine Parity & Fixes. Integrates pokered / pokeyellow bugfixes, optional tutorials, restored Spaceworld snow/boarding assets, and automated visual/tileset parity auditing via pret_comparison/scripts/audit.py.

2. Protagonist, Rival & Version Palette Architecture

• Version Palette Selector. Supports 6 distinct SGB/GBC version palettes (Red, Green, Blue, Yellow, Cyan, Magenta) aligned in commit ba672f6.
• Title Screen Sync. Defaults to Professor Oak / Rival dynamic sync (title.asm).
• 4-Protagonist / Rival Matrix (Canonical). Default girl preset updated from Ashley to Elaine (8e90c0c):

Protagonist	Player Palette	Default Name	Rival	Rival Palette	Starter / Theme
Red	Red	Red	Blue	Blue	Classic Kanto / Pikachu baseline
Leaf / Green	Green	Green	Daisy	Cyan	Kanto / Grass-Cyan counterpart
Yellow	Yellow	Elaine	Trace	Magenta	Yellow / Magenta flagship pairing
Chase	Orange	Chase	Trace	Magenta	Let's Go / Orange Islands theme


3. Battle Mechanics, Roster & Single-Player Progression

• Stadium Battle Rules. Adopts pret/pokestadium mechanics (1,114 LOC across 3 hooked battle files), complete type names, Ice-resists-Fire balance (5b21754), Special Ghost, and Physical Dragon.
• Starter & Clefairy Parity. Partner starters support Pikachu, Eevee, and Clefairy; Clefairy (260 BST) and Clefable (395 BST) match Pikachu/Raichu BSTs and use pure Ice typing. (Remaining Phase 1 item: standard 3-Pokémon starter pick mode toggle in Oak's Lab.)
• Spaceworld '97/'99 Species & Audio. Syncs cut Spaceworld Pokémon base stats, evolutions, learnsets, sprites, and cries (sw_config.py, sync_sw_base_stats.py, sync_sw_evos_moves.py, audio.asm) while preserving Pikachu/Raichu baseline stats.
• 5-Cup Digital League & Link Cable Evos. Replaces link-cable multiplayer with a single-player PC-terminal Digital League featuring 5 Stadium-style cups awarding Link Cable items (4/4 trade evolutions supported, plus Champeon evolution).
• Gym / Elite Four Swap & Postgame. Swaps Misty into the Elite Four (MistysRoom) and Lorelei into the Cerulean Gym; relocates missing encounters across the Sevii and Orange Islands (including Luana / Kumquat Island) and ports Faraway Island from pret/pokeemerald for Mew.

4. Sevii Islands, Orange Islands & Cross-Generation Map Pipeline

• Sevii & Orange Islands Expansion. Ports 10 Sevii Island map constants (140 Sevii .blk grids) and Orange Islands maps/Orange Crew trainers, with Spaceworld snow/boarding minigame assets staged for Orange League score-gate challenges.
• Unified Bidirectional Solver (solver.py + grid_0pct.py).
	• Pure Vanilla Ground Truth: Isolates Kanto meta, headers, tilesets, and .blk layouts to pret_repos/pokered/ so PokeMagenta's custom POKECENTER_NETCAFE and map edits do not distort cross-generation translation rules.
	• FireRed Tileset Resolution: Resolves gTileset_SSAnne (ss_anne) and gTileset_SilphCo (condominiums tiles and palettes) in _rt_helper.py and render_pred_fr.py.
	• Pass 32 Convergence Metrics:
		• FR <-> R (FireRed -> Gen 1 .blk): 96.23% (17,417 / 18,100 blocks; 13 FR maps at 100%).
		• R <-> FR (Gen 1 -> FireRed .blk): 74.71% (13,569 / 18,162 blocks; 21 R maps at 100%).
		• Zero-Parity Maps: 0 maps at 0% (grid_0pct.py now tracks only the 5 lowest-scoring interior grids: OaksLab, RedsHouse1F, SafariZoneCenterRestHouse, SafariZoneEastRestHouse, ViridianMart).

5. Repository Architecture & Validation Checklist (PokeMagenta_progress.csv)

• Codebase Scale: 5,136+ git-tracked files across 18 directories (gfx/ 2,015; data/ 898; audio/ 580; maps/ 390; pret_comparison/ 332+; scripts/ 282; text/ 238; engine/ 229; home/ & constants/ 111).
• Automated Goal Status (17 / 21 PASS, 4 OPEN):
	• PASS (17): Hardware ROM (01), Stadium Rules (02), Ghost/Dragon Split (03), Ice->Fire & Move Variety (04), Clefairy Pure Ice (05), Clefairy/Clefable BST (06), Digital League & 5 Cups (07), Link Cable Evos & Champeon (08), 3+ Protagonists (09), 3 Rivals (10), 6 Base Palettes (11), Title Screen Oak/Rival Sync (12), Partner Starters (13), Spaceworld Integration (15), Faraway Island Mew (16), Sevii Islands Port (18), Misty/Lorelei Swap (21).
	• OPEN (4): Standard 3-Mon Starter Pick Mode (14), Silver / Young Giovanni Cameo (17), Orange Islands & Crew Renaming (19), Orange League Minigame Score Gates (20).
