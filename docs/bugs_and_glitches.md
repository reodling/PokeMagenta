# Bugs and Glitches

These are sections of the original Pokémon Yellow game code, inherited by Pokémon Magenta Version, that clearly do not work as intended or only work in limited circumstances. Each entry below is labeled with its current status in the PokeMagenta source as of December 2026.

Suggested fixes use the `diff` format. If you've used Git before, this should look familiar:

```diff
 this is some code
 -delete red - lines
 +add green + lines
```

## Contents

- [Options menu code fails to clear joypad state on initialization](#options-menu-code-fails-to-clear-joypad-state-on-initialization) — **FIXED**
- [Battle transitions fail to account for scripted battles](#battle-transitions-fail-to-account-for-scripted-battles) — **OPEN**
- [`wClefairyFollowCommandBuffer` can overflow](#wclefairyfollowcommandbuffer-can-overflow) — **OPEN**
- [Unexpected Counter damage](#unexpected-counter-damage) — **OPEN**

## Options menu code fails to clear joypad state on initialization — FIXED

This bug (or feature!) results in all options being shifted left or right if the respective direction is pressed on the same frame the options menu is opened. The bug also exists in pokegold and pokecrystal.

**Status in PokeMagenta:** Fixed in [`engine/menus/options.asm`](../engine/menus/options.asm). `DisplayOptionMenu_` now calls `JoypadLowSensitivity` at the top of `.optionMenuLoop` before reading `hJoy5`, so stale directional input on the opening frame is ignored:

```asm
DisplayOptionMenu_:
	call InitOptionsMenu
.optionMenuLoop
	call JoypadLowSensitivity
	ldh a, [hJoy5]
```

## Battle transitions fail to account for scripted battles — OPEN

When Oak catches Pikachu in the Pallet Town cutscene you don't yet have any Pokémon in your party. The battle transitions code has no error handling for this and reads `wPartyMon1HP` from `wRivalName + 6`. This means you can manipulate this first transition to be faster by choosing a default rival name or writing and deleting 6 characters in a custom rival name. A similar series of bugs appears to exist in pokecrystal.

**Status in PokeMagenta:** Still present at [`engine/battle/battle_transitions.asm`](../engine/battle/battle_transitions.asm) (`GetBattleTransitionID_CompareLevels`, line 102).

**Fix:** TBD.

## `wClefairyFollowCommandBuffer` can overflow — OPEN

`AppendClefairyFollowCommandToBuffer` does not have any length checking for the 16-byte partner-follow command buffer (`wClefairyFollowCommandBuffer`, with `wClefairyFollowCommandBufferSize` in `ram/wram.asm`). This can be abused to write data into any address past the buffer, typically by putting your follower to sleep in the Pewter Center with Jigglypuff. While in this state, walking down writes `01`, up `02`, left `03`, and right `04`. This bug is generally known as "Pikawalk" in upstream Yellow and applies here to the Clefairy/Eevee/Pikachu follower logic. A typical use for this would be to force the in-game time to 255:59.

**Status in PokeMagenta:** Still present at [`engine/pikachu/pikachu_follow.asm`](../engine/pikachu/pikachu_follow.asm) (`AppendClefairyFollowCommandToBuffer`, line 1167).

**Fix:** TBD — add a bounds check against the buffer size before incrementing `wClefairyFollowCommandBufferSize` and writing to `wClefairyFollowCommandBuffer`.

## Unexpected Counter damage — OPEN

Counter simply doubles the value of `wDamage`, which can hold the last value of damage dealt whether it was from you, your opponent, a switched-out opponent, or a player in another battle. This is because `wDamage` is used for both the player's damage and the opponent's damage and is not cleared out between switching or battles.

**Status in PokeMagenta:** Still present at [`engine/battle/core.asm`](../engine/battle/core.asm) (line 4822); the source itself notes that `wDamage` is shared by both players.

**Fix:** TBD.
