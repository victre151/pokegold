	object_const_def
	const VIOLETPOKECENTER1F_NURSE
	const VIOLETPOKECENTER1F_SUPER_NERD
	const VIOLETPOKECENTER1F_GENTLEMAN
	const VIOLETPOKECENTER1F_YOUNGSTER
	const VIOLETPOKECENTER1F_GOLD
	const VIOLETPOKECENTER1F_CRYSTAL

VioletPokecenter1F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, VioletPokecenter1F_RivalCallback

VioletPokecenter1F_RivalCallback:
	checkevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE
	iftrue .hide
	checkflag ENGINE_ZEPHYRBADGE
	iffalse .hide
	readmem wPlayerGender
	iftrue .show_gold
	disappear VIOLETPOKECENTER1F_GOLD
	appear VIOLETPOKECENTER1F_CRYSTAL
	endcallback

.show_gold
	disappear VIOLETPOKECENTER1F_CRYSTAL
	appear VIOLETPOKECENTER1F_GOLD
	endcallback

.hide
	setevent EVENT_ELMS_AIDE_IN_VIOLET_POKEMON_CENTER
	disappear VIOLETPOKECENTER1F_GOLD
	disappear VIOLETPOKECENTER1F_CRYSTAL
	endcallback

VioletPokecenterNurse:
	jumpstd PokecenterNurseScript

VioletPokecenter1F_RivalEggScript:
	faceplayer
	opentext
	checkevent EVENT_REFUSED_TO_TAKE_EGG_FROM_ELMS_AIDE
	iftrue .SecondTimeAsking
	writetext VioletPokecenterElmsAideFavorText
.AskTakeEgg:
	yesorno
	iffalse .RefusedEgg
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFull
	special GiveOddEgg

.GotEgg:
	getstring STRING_BUFFER_4, .eggname
	scall .AideGivesEgg
	setevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE
	setevent EVENT_ELMS_AIDE_IN_VIOLET_POKEMON_CENTER
	clearevent EVENT_ELMS_AIDE_IN_LAB
	clearevent EVENT_TOGEPI_HATCHED
	setmapscene ROUTE_32, SCENE_ROUTE32_OFFER_SLOWPOKETAIL
	writetext VioletPokecenterElmsAideGiveEggText
	waitbutton
	closetext
	readvar VAR_FACING
	ifequal UP, .RivalWalksAroundPlayer
	turnobject PLAYER, DOWN
	readmem wPlayerGender
	iftrue .GoldWalksStraightOut
	applymovement VIOLETPOKECENTER1F_CRYSTAL, MovementData_RivalWalksStraightOutOfPokecenter
	sjump .RivalLeaves

.GoldWalksStraightOut:
	applymovement VIOLETPOKECENTER1F_GOLD, MovementData_RivalWalksStraightOutOfPokecenter
	sjump .RivalLeaves

.RivalWalksAroundPlayer:
	readmem wPlayerGender
	iftrue .GoldWalksLeft
	applymovement VIOLETPOKECENTER1F_CRYSTAL, MovementData_RivalWalksLeftToExitPokecenter
	sjump .FinishWalkingLeft

.GoldWalksLeft:
	applymovement VIOLETPOKECENTER1F_GOLD, MovementData_RivalWalksLeftToExitPokecenter
.FinishWalkingLeft:
	turnobject PLAYER, DOWN
	readmem wPlayerGender
	iftrue .GoldFinishesLeaving
	applymovement VIOLETPOKECENTER1F_CRYSTAL, MovementData_RivalFinishesLeavingPokecenter
	sjump .RivalLeaves

.GoldFinishesLeaving:
	applymovement VIOLETPOKECENTER1F_GOLD, MovementData_RivalFinishesLeavingPokecenter

.RivalLeaves:
	playsound SFX_EXIT_BUILDING
	disappear VIOLETPOKECENTER1F_GOLD
	disappear VIOLETPOKECENTER1F_CRYSTAL
	waitsfx
	end

.eggname
	db "EGG@"

.AideGivesEgg:
	jumpstd ReceiveTogepiEggScript
	end

.PartyFull:
	writetext VioletCityElmsAideFullPartyText
	waitbutton
	closetext
	end

.RefusedEgg:
	writetext VioletPokecenterElmsAideRefuseText
	waitbutton
	closetext
	setevent EVENT_REFUSED_TO_TAKE_EGG_FROM_ELMS_AIDE
	end

.SecondTimeAsking:
	writetext VioletPokecenterElmsAideAskEggText
	sjump .AskTakeEgg

VioletPokecenter1FSuperNerdScript:
	jumptextfaceplayer VioletPokecenter1FSuperNerdText

VioletPokecenter1FGentlemanScript:
	jumptextfaceplayer VioletPokecenter1FGentlemanText

VioletPokecenter1FYoungsterScript:
	jumptextfaceplayer VioletPokecenter1FYoungsterText

MovementData_RivalWalksStraightOutOfPokecenter:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

MovementData_RivalWalksLeftToExitPokecenter:
	step LEFT
	step DOWN
	step_end

MovementData_RivalFinishesLeavingPokecenter:
	step DOWN
	step DOWN
	step DOWN
	step_end

VioletPokecenterElmsAideFavorText:
	text "<PLAYER>, long"
	line "time, no see."

	para "PROF.ELM asked me"
	line "to find you."

	para "He has another"
	line "favor to ask."

	para "Would you take the"
	line "#MON EGG?"
	done

VioletPokecenterElmsAideGiveEggText:
	text "We discovered that"
	line "a #MON will not"

	para "hatch until it"
	line "grows in the EGG."

	para "It also has to be"
	line "with other active"
	cont "#MON to hatch."

	para "<PLAYER>, you're"
	line "the only person"
	cont "we can rely on."

	para "Please call PROF."
	line "ELM when that EGG"
	cont "hatches!"
	done

VioletCityElmsAideFullPartyText:
	text "Oh, no. You can't"
	line "carry any more"
	cont "#MON with you."

	para "I'll wait here"
	line "while you make"
	cont "room for the EGG."
	done

VioletPokecenterElmsAideRefuseText:
	text "B-but… PROF.ELM"
	line "asked for you…"
	done

VioletPokecenterElmsAideAskEggText:
	text "<PLAYER>, will you"
	line "take the EGG?"
	done

VioletPokecenter1FSuperNerdText:
	text "A guy named BILL"
	line "made the #MON"
	cont "PC storage system."
	done

VioletPokecenter1FGentlemanText:
	text "It was around"
	line "three years ago."

	para "TEAM ROCKET was up"
	line "to no good with"
	cont "#MON."

	para "But justice pre-"
	line "vailed--a young"
	cont "kid broke 'em up."
	done

VioletPokecenter1FYoungsterText:
	text "#MON are smart."
	line "They won't obey a"

	para "trainer they don't"
	line "respect."

	para "Without the right"
	line "GYM BADGES, they"

	para "will just do as"
	line "they please."
	done

VioletPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, VIOLET_CITY, 5
	warp_event  4,  7, VIOLET_CITY, 5
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VioletPokecenterNurse, -1
	object_event  7,  6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1FSuperNerdScript, -1
	object_event  1,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1FGentlemanScript, -1
	object_event  8,  1, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1FYoungsterScript, -1
	object_event  4,  3, SPRITE_CHRIS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1F_RivalEggScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event  4,  3, SPRITE_KRIS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1F_RivalEggScript, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
