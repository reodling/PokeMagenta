# Sevii Islands Gen 1 Map Wiring Note

## Summary of Completed Work

- **Map Constants & .blk Bounds:** Audited Sevii map dimensions in `constants/map_constants.asm` against `maps/*.blk` sizes and `gfx/blocksets/*.bst` block counts (16 bytes per 4x4 8x8-tile block) so all block indices remain within tileset bounds.
- **Tileset & Gap-Fill Mapping:** Bound Sevii maps to Gen 1 tilesets (`OVERWORLD`, `CAVERN`, `PLATEAU`, `GYM`, `BEACH_HOUSE`, `POKECENTER_NETCAFE`, `FACILITY`) using `pokered` mappings with `pokeyellow`, `pokegold`, and `pokegold-spaceworld` fallbacks where needed.
- **Warp Coordinates & 8x8 Sub-Tiles:** Resolved each `warp_event` `(x, y)` step to block `(x // 2, y // 2)` and mapped the 2x2 8x8-tile sub-quadrant (`sc = (x % 2) * 2`, `sr = (y % 2) * 2`) inside the 4x4 `.bst` block grid.
- **Warp, Collision & Ledge Checks:** Checked warp step tiles against `data/tilesets/warp*_tile_ids.asm`, cut-tree source blocks, `data/tilesets/pair_collision_tile_ids.asm`, and `data/tilesets/ledge_tiles.asm`, using `~/tmp/` for helper scripts in Termux.


## Next Steps

- Align blocks under outdoor/island/route warps that currently land on plain ground, grass, or plateau blocks.
- Verify bidirectional overworld connection offsets and dungeon/Trainer Tower warp pairs.
- Run a build/walkthrough test across Sevii maps to catch collision, ledge, or border issues.
