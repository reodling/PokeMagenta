SECTION "bank1", ROMX

INCLUDE "data/sprites/facings.asm"
INCLUDE "engine/battle/safari_zone.asm"
INCLUDE "engine/pokemon/load_mon_data.asm"
INCLUDE "data/items/prices.asm"
INCLUDE "data/items/names.asm"
INCLUDE "data/text/unused_names.asm"
INCLUDE "engine/gfx/sprite_oam.asm"
INCLUDE "engine/link/print_waiting_text.asm"
INCLUDE "engine/overworld/sprite_collisions.asm"
INCLUDE "engine/events/pick_up_item.asm"
INCLUDE "engine/overworld/movement.asm"
INCLUDE "engine/link/cable_club.asm"
INCLUDE "engine/menus/main_menu.asm"
INCLUDE "engine/overworld/special_warps.asm"
INCLUDE "engine/debug/debug_party.asm"
INCLUDE "engine/menus/naming_screen.asm"
INCLUDE "engine/movie/oak_speech/intro_sequence.asm"
INCLUDE "engine/items/subtract_paid_money.asm"
INCLUDE "engine/menus/swap_items.asm"
INCLUDE "engine/events/pokemart.asm"
INCLUDE "engine/pokemon/learn_move.asm"
INCLUDE "engine/events/pokecenter.asm"
INCLUDE "engine/events/set_blackout_map.asm"
INCLUDE "engine/menus/display_text_id_init.asm"
INCLUDE "engine/menus/draw_start_menu.asm"
INCLUDE "engine/link/cable_club_npc.asm"
INCLUDE "engine/link/stadium_tower.asm"
INCLUDE "engine/menus/text_box.asm"
INCLUDE "engine/battle/move_effects/drain_hp.asm"
INCLUDE "engine/menus/players_pc.asm"
INCLUDE "engine/pokemon/remove_mon.asm"
INCLUDE "engine/events/display_pokedex.asm"
INCLUDE "engine/movie/title.asm"

SECTION "bank3", ROMX

INCLUDE "engine/joypad.asm"
INCLUDE "engine/overworld/clear_variables.asm"
INCLUDE "engine/overworld/player_state.asm"
INCLUDE "engine/events/poison.asm"
INCLUDE "engine/overworld/tilesets.asm"
INCLUDE "engine/overworld/daycare_exp.asm"
INCLUDE "data/maps/toggleable_objects.asm"
INCLUDE "engine/overworld/wild_mons.asm"
INCLUDE "engine/items/item_effects.asm"
INCLUDE "engine/menus/draw_badges.asm"
INCLUDE "engine/overworld/update_map.asm"
INCLUDE "engine/overworld/cut.asm"
INCLUDE "engine/overworld/toggleable_objects.asm"
INCLUDE "engine/overworld/push_boulder.asm"
INCLUDE "engine/pokemon/add_mon.asm"
INCLUDE "engine/flag_action.asm"
INCLUDE "engine/events/heal_party.asm"
INCLUDE "engine/math/bcd.asm"
INCLUDE "engine/movie/oak_speech/init_player_data.asm"
INCLUDE "engine/items/get_bag_item_quantity.asm"
INCLUDE "engine/overworld/pathfinding.asm"
INCLUDE "engine/gfx/hp_bar.asm"
INCLUDE "engine/events/hidden_events/bookshelves.asm"
INCLUDE "engine/events/hidden_events/indigo_plateau_statues.asm"
INCLUDE "engine/events/hidden_events/book_or_sculpture.asm"
INCLUDE "engine/events/hidden_events/elevator.asm"
INCLUDE "engine/events/hidden_events/town_map.asm"
INCLUDE "engine/events/hidden_events/pokemon_stuff.asm"


SECTION "bank4", ROMX

INCLUDE "gfx/font.asm"
INCLUDE "engine/pokemon/status_screen.asm"
INCLUDE "engine/menus/party_menu.asm"
INCLUDE "gfx/player.asm"
INCLUDE "engine/menus/start_sub_menus.asm"
INCLUDE "engine/items/tms.asm"


SECTION "Battle Engine 1", ROMX

INCLUDE "engine/battle/end_of_battle.asm"
INCLUDE "engine/battle/wild_encounters.asm"
INCLUDE "engine/battle/move_effects/recoil.asm"
INCLUDE "engine/battle/move_effects/conversion.asm"
INCLUDE "engine/battle/move_effects/haze.asm"


SECTION "bank5", ROMX

INCLUDE "engine/gfx/load_pokedex_tiles.asm"
INCLUDE "engine/overworld/map_sprites.asm"


SECTION "Battle Engine 2", ROMX

INCLUDE "engine/battle/move_effects/substitute.asm"
INCLUDE "engine/menus/pc.asm"


SECTION "Doors and Ledges", ROMX

INCLUDE "engine/overworld/auto_movement.asm"
INCLUDE "engine/overworld/doors.asm"
INCLUDE "engine/overworld/ledges.asm"


SECTION "bank7", ROMX

INCLUDE "engine/movie/oak_speech/clear_save.asm"
INCLUDE "engine/events/elevator.asm"


SECTION "Hidden Events 1", ROMX

INCLUDE "engine/menus/oaks_pc.asm"
INCLUDE "engine/events/hidden_events/new_bike.asm"
INCLUDE "engine/events/hidden_events/oaks_lab_posters.asm"
INCLUDE "engine/events/hidden_events/safari_game.asm"
INCLUDE "engine/events/hidden_events/cinnabar_gym_quiz.asm"
INCLUDE "engine/events/hidden_events/magazines.asm"
INCLUDE "engine/events/hidden_events/bills_house_pc.asm"
INCLUDE "engine/events/hidden_events/oaks_lab_email.asm"


SECTION "Bill's PC", ROMX

INCLUDE "engine/pokemon/bills_pc.asm"


SECTION "Battle Engine 3", ROMX

INCLUDE "engine/battle/print_type.asm"
INCLUDE "engine/battle/save_trainer_name.asm"


SECTION "Battle Engine 4", ROMX

INCLUDE "engine/gfx/screen_effects.asm"
INCLUDE "engine/battle/move_effects/leech_seed.asm"


SECTION "Battle Engine 5", ROMX

INCLUDE "engine/battle/display_effectiveness.asm"
INCLUDE "engine/items/tmhm.asm"
INCLUDE "engine/pikachu/respawn_overworld_pikachu.asm"
INCLUDE "engine/battle/scale_sprites.asm"
INCLUDE "engine/slots/game_corner_slots2.asm"


SECTION "Slot Machines", ROMX


SECTION "Slot Machine", ROMX
INCLUDE "engine/slots/slot_machine.asm"

INCLUDE "engine/slots/game_corner_slots.asm"


SECTION "Battle Engine 6", ROMX

INCLUDE "data/moves/moves.asm"
INCLUDE "data/pokemon/base_stats.asm"
INCLUDE "engine/battle/trainer_ai.asm"

INCLUDE "engine/pokemon/evos_moves.asm"

SECTION "Pokemon Cries", ROMX

INCLUDE "data/pokemon/cries.asm"


SECTION "Battle Core", ROMX

INCLUDE "engine/battle/core.asm"
INCLUDE "engine/battle/effects.asm"


SECTION "bank10", ROMX

INCLUDE "engine/menus/pokedex.asm"
INCLUDE "engine/overworld/emotion_bubbles.asm"
INCLUDE "engine/movie/trade.asm"
INCLUDE "engine/movie/trade2.asm"
INCLUDE "engine/menus/options.asm"


SECTION "Pokédex Rating", ROMX

INCLUDE "engine/events/pokedex_rating.asm"


SECTION "Dungeon Warps", ROMX

INCLUDE "engine/overworld/dungeon_warps.asm"


SECTION "Hidden Events 2", ROMX

INCLUDE "engine/events/card_key.asm"
INCLUDE "engine/events/prize_menu.asm"
INCLUDE "engine/events/hidden_events/school_notebooks.asm"
INCLUDE "engine/events/hidden_events/fighting_dojo.asm"
INCLUDE "engine/events/hidden_events/indigo_plateau_hq.asm"


SECTION "Battle Engine 7", ROMX

INCLUDE "engine/battle/experience.asm"
INCLUDE "engine/gfx/exp_bar.asm"

SECTION "Diploma", ROMX

INCLUDE "engine/events/diploma.asm"


SECTION "Trainer Sight", ROMX

INCLUDE "engine/overworld/trainer_sight.asm"


SECTION "bank16", ROMX

INCLUDE "engine/pokemon/experience.asm"
INCLUDE "engine/pokemon/status_ailments.asm"
INCLUDE "engine/events/oaks_aide.asm"


SECTION "Saffron Guards", ROMX

INCLUDE "engine/events/saffron_guards.asm"


SECTION "Starter Dex", ROMX

INCLUDE "engine/events/starter_dex.asm"


SECTION "Hidden Events 3", ROMX

INCLUDE "engine/movie/evolution.asm"
INCLUDE "engine/pokemon/set_types.asm"
INCLUDE "engine/events/hidden_events/reds_room.asm"
INCLUDE "engine/events/hidden_events/route_15_binoculars.asm"
INCLUDE "engine/events/hidden_events/museum_fossils.asm"
INCLUDE "engine/events/hidden_events/fanclub_pictures.asm"
INCLUDE "engine/events/hidden_events/museum_fossils2.asm"
INCLUDE "engine/events/hidden_events/school_blackboard.asm"
INCLUDE "engine/events/hidden_events/vermilion_gym_trash.asm"


SECTION "Cinnabar Lab Fossils", ROMX

INCLUDE "engine/events/cinnabar_lab.asm"


SECTION "Hidden Events 4", ROMX

INCLUDE "engine/events/hidden_events/gym_statues.asm"
INCLUDE "engine/events/hidden_events/bench_guys.asm"
INCLUDE "engine/events/hidden_events/blues_room.asm"
INCLUDE "engine/events/hidden_events/pokecenter_pc.asm"


SECTION "Version Graphics", ROMX



SECTION "bank1C", ROMX

INCLUDE "engine/movie/hall_of_fame.asm"
INCLUDE "engine/overworld/healing_machine.asm"
INCLUDE "engine/overworld/player_animations.asm"
INCLUDE "engine/battle/ghost_marowak_anim.asm"
INCLUDE "engine/battle/battle_transitions.asm"
INCLUDE "engine/items/town_map.asm"
INCLUDE "engine/gfx/mon_icons.asm"
INCLUDE "engine/events/in_game_trades.asm"
INCLUDE "engine/gfx/palettes.asm"
INCLUDE "engine/menus/save.asm"


SECTION "Itemfinder 1", ROMX

INCLUDE "engine/items/itemfinder.asm"


SECTION "Vending Machine", ROMX

INCLUDE "engine/events/vending_machine.asm"


SECTION "Itemfinder 2", ROMX

INCLUDE "engine/menus/league_pc.asm"
INCLUDE "engine/overworld/elevator.asm"
INCLUDE "engine/events/hidden_items.asm"


SECTION "bank1E", ROMX

INCLUDE "engine/battle/animations.asm"
INCLUDE "engine/overworld/cut2.asm"
INCLUDE "engine/overworld/dust_smoke.asm"
INCLUDE "gfx/fishing.asm"
INCLUDE "data/moves/animations.asm"
INCLUDE "data/battle_anims/subanimations.asm"
INCLUDE "data/battle_anims/frame_blocks.asm"


SECTION "BG Map Attributes (Debug)", ROMX

IF DEF(_DEBUG)
	INCLUDE "engine/gfx/bg_map_attributes.asm"
ENDC


SECTION "BG Map Attributes", ROMX

INCLUDE "data/cgb/bg_map_attributes.asm"
IF !DEF(_DEBUG)
	INCLUDE "engine/gfx/bg_map_attributes.asm"
ENDC


SECTION "bank30", ROMX

; This whole bank is garbage data.
IF !DEF(_DEBUG)
	INCBIN "garbage/bank30.2bpp"
ENDC


SECTION "bank3A", ROMX

INCLUDE "data/pokemon/names.asm"
INCLUDE "engine/overworld/is_player_just_outside_map.asm"
INCLUDE "engine/printer/serial.asm"
INCLUDE "engine/printer/printer.asm"
INCLUDE "engine/events/diploma2.asm"
INCLUDE "engine/printer/printer2.asm"
INCLUDE "engine/overworld/npc_movement_2.asm"


SECTION "bank3C", ROMX

INCLUDE "engine/overworld/advance_player_sprite.asm"
INCLUDE "engine/events/black_out.asm"
INCLUDE "engine/overworld/specific_script_flags.asm"


SECTION "Try Pikachu Movement", ROMX

INCLUDE "engine/overworld/unused_load_toggleable_object_data.asm"
INCLUDE "engine/events/try_pikachu_movement.asm"


SECTION "Credits", ROMX

INCLUDE "engine/events/pokecenter_chansey.asm"
INCLUDE "engine/movie/credits.asm"


SECTION "Hidden Events Core", ROMX

INCLUDE "engine/overworld/hidden_events.asm"
INCLUDE "engine/events/hidden_events/vermilion_gym_trash2.asm"


SECTION "Battle Engine 8", ROMX

INCLUDE "engine/battle/common_text.asm"
INCLUDE "engine/battle/link_battle_versus_text.asm"
INCLUDE "engine/battle/unused_stats_functions.asm"
INCLUDE "engine/battle/scroll_draw_trainer_pic.asm"
INCLUDE "engine/battle/pikachu_entrance_anim.asm"
INCLUDE "engine/battle/decrement_pp.asm"
INCLUDE "engine/events/pikachu_happiness.asm"


SECTION "Battle Engine 9", ROMX

INCLUDE "engine/menus/link_menu.asm"
INCLUDE "engine/menus/unused_input.asm"
INCLUDE "engine/overworld/field_move_messages.asm"
INCLUDE "engine/items/inventory.asm"
INCLUDE "gfx/trainer_card.asm"
INCLUDE "engine/items/super_rod.asm"
INCLUDE "engine/battle/init_battle.asm"
INCLUDE "engine/battle/init_battle_variables.asm"
INCLUDE "engine/battle/move_effects/focus_energy.asm"
INCLUDE "engine/battle/move_effects/heal.asm"
INCLUDE "engine/battle/move_effects/transform.asm"
INCLUDE "engine/battle/move_effects/reflect_light_screen.asm"
INCLUDE "engine/battle/move_effects/mist.asm"
INCLUDE "engine/battle/move_effects/one_hit_ko.asm"
INCLUDE "engine/battle/move_effects/pay_day.asm"
INCLUDE "engine/battle/move_effects/paralyze.asm"
INCLUDE "engine/items/tm_prices.asm"
INCLUDE "engine/math/multiply_divide.asm"
INCLUDE "engine/events/give_pokemon.asm"
INCLUDE "engine/battle/get_trainer_name.asm"
INCLUDE "engine/math/random.asm"
INCLUDE "engine/predefs.asm"

SECTION "Title Oak Graphics", ROMX

TitleTrainerOakGraphics: INCBIN "gfx/trainers/prof.oak.2bpp"

INCLUDE "engine/movie/title_yellow.asm"


SECTION "Surfing Minigame", ROMX

INCLUDE "engine/minigame/surfing_pikachu.asm"


SECTION "Colosseum", ROMX

SurfingClefairyMinigame_Disabled::
	ret
INCLUDE "engine/gfx/animated_objects.asm"


SECTION "Overworld Pikachu", ROMX

INCLUDE "data/maps/songs.asm"
INCLUDE "data/maps/map_header_pointers.asm"
INCLUDE "data/maps/map_header_banks.asm"
INCLUDE "engine/pikachu/pikachu_follow.asm"
INCLUDE "engine/pikachu/pikachu_status.asm"
INCLUDE "engine/pikachu/pikachu_emotions.asm"
INCLUDE "engine/pikachu/pikachu_movement.asm"
INCLUDE "engine/pikachu/pikachu_pic_animation.asm"
INCLUDE "engine/debug/debug_menu.asm"

SECTION "Boulder Text Script", ROMX

_BoulderTextScript::
	ld a, [wStatusFlags1]
	bit BIT_STRENGTH_ACTIVE, a
	jr nz, .BouldersCanBeMovedText
	ld hl, RequiresStrengthText
	call PrintText
	ld a, [wObtainedBadges]
	bit BIT_RAINBOWBADGE, a
	jr z, .done
	ld a, STRENGTH
	ld [wSearchedMove], a
	farcall CheckPartyForMove
	jr c, .done
.useStrengthYesNo
	call WaitForTextScrollButtonPress
	ld hl, LikeToUseStrengthText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .closeTextBox
	farcall PrintStrengthText
.closeTextBox
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	jr .done
.BouldersCanBeMovedText
	ld hl, BouldersCanBeMovedText
	call PrintText
.done
	jp TextScriptEnd

RequiresStrengthText:
	text_far _RequiresStrengthText
	text_end

LikeToUseStrengthText:
	text_far _LikeToUseStrengthText
	text_end

BouldersCanBeMovedText:
	text_far _BouldersCanBeMovedText
	text_end

_CalmWaterText::
	farcall IsSurfingAllowed
	ld hl, wStatusFlags1
	bit BIT_SURF_ALLOWED, [hl]
	res BIT_SURF_ALLOWED, [hl]
	jp z, .closeTextBox
	ld hl, WaterIsCalmText
	call PrintText
	ld a, [wObtainedBadges]
	bit BIT_VENOMBADGE, a
	jr z, .done
	ld a, SURF
	ld [wSearchedMove], a
	farcall CheckPartyForMove
	jr c, .done
.useSurfYesNo
	call WaitForTextScrollButtonPress
	ld hl, LikeToUseSurfText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .closeTextBox
.MonUsingSurf
	ld a, SURFBOARD
	ld [wCurItem], a
	ld [wPseudoItemID], a
	call UseItem
.closeTextBox
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
.done
	jp TextScriptEnd

WaterIsCalmText:
	text_far _WaterIsCalmText
	text_end

LikeToUseSurfText:
	text_far _LikeToUseSurfText
	text_end

SECTION "Field Move Cut Data", ROMX

_CutTreeText::
	ld hl, TreeCanBeCutText
	call PrintText
	ld a, [wObtainedBadges]
	bit BIT_ICEFALLBADGE, a			; check for Misty's badge
	jr z, .done						; if no ICEFALLBADGE, text ends here
	ld a, CUT
	ld [wSearchedMove], a			; store MoveID here, else it won't persist through the farcall
	farcall CheckPartyForMove
	jr c, .done
.useCutYesNo
	call WaitForTextScrollButtonPress
	ld hl, LikeToUseCutText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .closeTextBox
.MonUsingCut
	ld hl, UsedCutAltText
	call PrintText
	predef UsedCut
.closeTextBox ; see commented note below
	xor a
	ld [wSearchedMove], a ; make sure wSearchedMove != CUT before exiting the routine
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
.done
	jp TextScriptEnd

; Note: The above instance of .closeTextBox is different because we've inserted a conditional jump in 'predef UsedCut'. This jump determines
; whether to execute the routine as normal, when the player uses Cut from the Party Menu. If using Cut from the overworld, the routine skips
; the screen white-out back to the overworld. It also skips loading the Cut user's name, since we already got it from CheckPartyForMove. The
; short version of the routine gets executed ONLY when wSearchedMove = CUT. We MUST therefore ensure that we change that value just in case
; we need the full routine should Cut ever get used from the menu. Trying to execute Cut from the menu while using the abridged routine has
; some fairly disastrous graphical consequences... and for what it's worth, the text will be wrong, too.

TreeCanBeCutText:
	text_far _TreeCanBeCutText
	text_end

LikeToUseCutText:
	text_far _LikeToUseCutText
	text_end

SECTION "Spaceworld Data", ROMX
INCLUDE "gfx/trade.asm"
INCLUDE "engine/minigames/sevii_prize_exchange.asm"

SECTION "Orange Crew Minigames", ROMX
INCLUDE "engine/minigames/orange_crew_minigames.asm"

SECTION "Partner Helpers", ROMX

INCLUDE "engine/battle/draw_hud_pokeball_gfx.asm"

GetRivalTrainerNo::
	push bc
	ld b, a
	ld a, [wRivalStarter]
	cp RIVAL_STARTER_CHAMPEON
	jr z, .pika
	cp BULBASAUR
	jr z, .bulba
	cp CHARMANDER
	jr z, .charm
	cp SQUIRTLE
	jr z, .squirt
	xor a
	jr .done
.pika
	ld a, 1
	jr .done
.bulba
	ld a, 2
	jr .done
.charm
	ld a, 3
	jr .done
.squirt
	ld a, 4
.done
	add b
	ld [wTrainerNo], a
	pop bc
	ret

GetPartnerName::
; Loads the partner species name into wNameBuffer and returns de = wNameBuffer.
; Preserves wNamedObjectIndex and hl.
	ld a, [wNamedObjectIndex]
	push af
	ld a, [wPlayerStarter]
	and a
	jr nz, .gotPartner
	ld a, STARTER
.gotPartner
	ld [wNamedObjectIndex], a
	call GetMonName
	pop af
	ld [wNamedObjectIndex], a
	ret

_IsSurfingClefairyInParty::
	ld a, [wClefairySpawnStateFlags]
	and ~((1 << BIT_CLEFAIRY_SPAWN_STARTER) | (1 << BIT_CLEFAIRY_SPAWN_SURFING))
	ld [wClefairySpawnStateFlags], a
	ld hl, wPartyMon1
	ld c, PARTY_LENGTH
	ld b, SURF
.loop
	ld a, [wPlayerStarter]
	and a
	jr nz, .gotPartner
	ld a, STARTER
.gotPartner
	cp [hl]
	jr nz, .notPartner
	push hl
	ld de, $8
	add hl, de
	ld a, [hli]
	cp b
	jr z, .hasSurf
	ld a, [hli]
	cp b
	jr z, .hasSurf
	ld a, [hli]
	cp b
	jr z, .hasSurf
	ld a, [hli]
	cp b
	jr nz, .noSurf
.hasSurf
	ld a, [wClefairySpawnStateFlags]
	set BIT_CLEFAIRY_SPAWN_SURFING, a
	ld [wClefairySpawnStateFlags], a
.noSurf
	pop hl
.notPartner
	ld de, wPartyMon2 - wPartyMon1
	add hl, de
	dec c
	jr nz, .loop
	push hl
	push bc
	callfar IsStarterClefairyAliveInOurParty
	pop bc
	pop hl
	ret nc
	ld a, [wClefairySpawnStateFlags]
	set BIT_CLEFAIRY_SPAWN_STARTER, a
	ld [wClefairySpawnStateFlags], a
	ret

_LoadPartnerSpriteIntoVRAM::
	ASSERT BANK(PikachuSprite) == BANK(ClefairySprite)
	ld a, [wPlayerStarter]
	cp EEVEE
	jr nz, .notEevee
	ld de, EeveeSprite
	lb bc, BANK(EeveeSprite), 6
	jr .gotSprite
.notEevee
	cp PIKACHU
	ld de, PikachuSprite
	jr z, .gotPikaOrClef
	ld de, ClefairySprite
.gotPikaOrClef
	lb bc, BANK(ClefairySprite), 6
.gotSprite
	push de
	ld hl, vNPCSprites + $c * $10
	push bc
	call CopyVideoDataAlternate
	pop bc
	pop de
	ld hl, $c * $10
	add hl, de
	ld d, h
	ld e, l
	ld hl, vNPCSprites2 + $c * $10
	ldh a, [hClefairySpriteVRAMOffset]
	and a
	jr z, .load
	ld hl, vNPCSprites2 + $4c * $10
.load
	jp CopyVideoDataAlternate

_LoadPikaPicAnimGFXHeader_Pikachu::
; Input: de = graphic id
; Output: c = size, b = bank, de = address
	ld hl, PikaPicAnimGFXHeaders_Pikachu
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ret

PikaPicAnimGFXHeaders_Pikachu:
	db  1, $39
	dw NULL                                   ; 00
	db -1
	dba PikachuRealBlink1Pic                  ; 01
	db  5
	dba PikachuRealBlink2GFX                  ; 02
	db -1
	dba PikachuRealExcited1Pic                ; 03
	db 10
	dba PikachuRealExcited2GFX                ; 04
	db -1
	dba PikachuRealEarTwitch1Pic              ; 05
	db  6
	dba PikachuRealEarTwitch2GFX              ; 06
	db -1
	dba PikachuRealHappy1Pic                  ; 07
	db 20
	dba PikachuRealHappy2GFX                  ; 08
	db -1
	dba PikachuRealSad1Pic                    ; 09
	db  4
	dba PikachuRealSad2GFX                    ; 0a
	db -1
	dba PikachuRealSideBlink1Pic              ; 0b
	db  4
	dba PikachuRealSideBlink2GFX              ; 0c
	db -1
	dba PikachuRealJump1Pic                   ; 0d
	db 25
	dba PikachuRealJump2GFX                   ; 0e
	db -1
	dba PikachuRealSmile1Pic                  ; 0f
	db 10
	dba PikachuRealSmile2GFX                  ; 10
	db -1
	dba PikachuRealBackTurn1Pic               ; 11
	db  6
	dba PikachuRealBackTurn2GFX               ; 12
	db -1
	dba PikachuRealJoy1Pic                    ; 13
	db 25
	dba PikachuRealJoy2GFX                    ; 14
	db 25
	dba PikachuRealJoy3GFX                    ; 15
	db -1
	dba PikachuRealSleep1Pic                  ; 16
	db 25
	dba PikachuRealSleep2GFX                  ; 17
	db -1
	dba PikachuRealBored1Pic                  ; 18
	db 25
	dba PikachuRealBored2GFX                  ; 19
	db -1
	dba PikachuRealSide1Pic                   ; 1a
	db 25
	dba PikachuRealSide2GFX                   ; 1b
	db -1
	dba PikachuRealAngryBolt1Pic              ; 1c
	db 25
	dba PikachuRealAngryBolt2GFX              ; 1d
	db -1
	dba PikachuRealFistPump1Pic               ; 1e
	db 25
	dba PikachuRealFistPump2GFX               ; 1f
	db -1
	dba PikachuRealHeart1Pic                  ; 20
	db 25
	dba PikachuRealHeart2GFX                  ; 21
	db -1
	dba PikachuRealMad1Pic                    ; 22
	db 25
	dba PikachuRealMad2GFX                    ; 23
	db 25
	dba PikachuRealWink1GFX                   ; 24
	db 25
	dba PikachuRealWink2GFX                   ; 25
	db -1
	dba PikachuReal2Hearts1Pic                ; 26
	db 25
	dba PikachuReal2Hearts2GFX                ; 27
	db -1
	dba PikachuRealLove1Pic                   ; 28
	db 25
	dba PikachuRealLove2GFX                   ; 29
	db -1
	dba PikachuRealBucket1Pic                 ; 2a
	db 25
	dba PikachuRealBucket2GFX                 ; 2b
	db 25
	dba PikachuRealBucket3GFX                 ; 2c
	db 25
	dba PikachuRealBucket4GFX                 ; 2d
	db 25
	dba PikachuRealBucket5GFX                 ; 2e
	db 25
	dba PikachuRealScared1GFX                 ; 2f
	db 25
	dba PikachuRealScared2GFX                 ; 30
	db 25
	dba PikachuRealConfused1GFX               ; 31
	db 25
	dba PikachuRealConfused2GFX               ; 32
	db 25
	dba PikachuRealHeadShake1GFX              ; 33
	db 25
	dba PikachuRealHeadShake2GFX              ; 34
	db -1
	dba PikachuRealLightning1Pic              ; 35
	db 25
	dba PikachuRealLightning2GFX              ; 36
	db 25
	dba PikachuRealLightning3GFX              ; 37
	db 25
	dba PikachuRealWakeUp1GFX                 ; 38
	db 25
	dba PikachuRealWakeUp2GFX                 ; 39
	db -1
	dba PikachuRealSurprised1Pic              ; 3a
	db 25
	dba PikachuRealSurprised2GFX              ; 3b
	db -1
	dba PikachuRealCry1Pic                    ; 3c
	db 25
	dba PikachuRealCry2GFX                    ; 3d
	db 24
	dba PikachuSprite                         ; 3e

_LoadPartnerPicAnimGFXHeader_Eevee::
; Input: de = graphic id
; Output: c = size, b = bank, de = address
	ld hl, PikaPicAnimGFXHeaders_Eevee
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ret

PikaPicAnimGFXHeaders_Eevee:
	db  1, $39
	dw NULL                                   ; 00
	db -1
	dba EeveeBlink1Pic                  ; 01
	db  5
	dba EeveeBlink2GFX                  ; 02
	db -1
	dba EeveeExcited1Pic                ; 03
	db 10
	dba EeveeExcited2GFX                ; 04
	db -1
	dba EeveeEarTwitch1Pic              ; 05
	db  6
	dba EeveeEarTwitch2GFX              ; 06
	db -1
	dba EeveeHappy1Pic                  ; 07
	db 20
	dba EeveeHappy2GFX                  ; 08
	db -1
	dba EeveeSad1Pic                    ; 09
	db  4
	dba EeveeSad2GFX                    ; 0a
	db -1
	dba EeveeSideBlink1Pic              ; 0b
	db  4
	dba EeveeSideBlink2GFX              ; 0c
	db -1
	dba EeveeJump1Pic                   ; 0d
	db 25
	dba EeveeJump2GFX                   ; 0e
	db -1
	dba EeveeSmile1Pic                  ; 0f
	db 10
	dba EeveeSmile2GFX                  ; 10
	db -1
	dba EeveeBackTurn1Pic               ; 11
	db  6
	dba EeveeBackTurn2GFX               ; 12
	db -1
	dba EeveeJoy1Pic                    ; 13
	db 25
	dba EeveeJoy2GFX                    ; 14
	db 25
	dba EeveeJoy3GFX                    ; 15
	db -1
	dba EeveeSleep1Pic                  ; 16
	db 25
	dba EeveeSleep2GFX                  ; 17
	db -1
	dba EeveeBored1Pic                  ; 18
	db 25
	dba EeveeBored2GFX                  ; 19
	db -1
	dba EeveeSide1Pic                   ; 1a
	db 25
	dba EeveeSide2GFX                   ; 1b
	db -1
	dba EeveeAngryBolt1Pic              ; 1c
	db 25
	dba EeveeAngryBolt2GFX              ; 1d
	db -1
	dba EeveeFistPump1Pic               ; 1e
	db 25
	dba EeveeFistPump2GFX               ; 1f
	db -1
	dba EeveeHeart1Pic                  ; 20
	db 25
	dba EeveeHeart2GFX                  ; 21
	db -1
	dba EeveeMad1Pic                    ; 22
	db 25
	dba EeveeMad2GFX                    ; 23
	db 25
	dba EeveeWink1GFX                   ; 24
	db 25
	dba EeveeWink2GFX                   ; 25
	db -1
	dba Eevee2Hearts1Pic                ; 26
	db 25
	dba Eevee2Hearts2GFX                ; 27
	db -1
	dba EeveeLove1Pic                   ; 28
	db 25
	dba EeveeLove2GFX                   ; 29
	db -1
	dba EeveeBucket1Pic                 ; 2a
	db 25
	dba EeveeBucket2GFX                 ; 2b
	db 25
	dba EeveeBucket3GFX                 ; 2c
	db 25
	dba EeveeBucket4GFX                 ; 2d
	db 25
	dba EeveeBucket5GFX                 ; 2e
	db 25
	dba EeveeScared1GFX                 ; 2f
	db 25
	dba EeveeScared2GFX                 ; 30
	db 25
	dba EeveeConfused1GFX               ; 31
	db 25
	dba EeveeConfused2GFX               ; 32
	db 25
	dba EeveeHeadShake1GFX              ; 33
	db 25
	dba EeveeHeadShake2GFX              ; 34
	db -1
	dba EeveeLightning1Pic              ; 35
	db 25
	dba EeveeLightning2GFX              ; 36
	db 25
	dba EeveeLightning3GFX              ; 37
	db 25
	dba EeveeWakeUp1GFX                 ; 38
	db 25
	dba EeveeWakeUp2GFX                 ; 39
	db -1
	dba EeveeSurprised1Pic              ; 3a
	db 25
	dba EeveeSurprised2GFX              ; 3b
	db -1
	dba EeveeCry1Pic                    ; 3c
	db 25
	dba EeveeCry2GFX                    ; 3d
	db 24
	dba EeveeSprite                         ; 3e

