	object_const_def
	const VICTORYROAD_RIVAL
	const VICTORYROAD_POKE_BALL1
	const VICTORYROAD_POKE_BALL2
	const VICTORYROAD_POKE_BALL3

VictoryRoad_MapScripts:
	def_scene_scripts
	scene_script VictoryRoadNoop1Scene, SCENE_VICTORYROAD_RIVAL_BATTLE
	scene_script VictoryRoadNoop2Scene, SCENE_VICTORYROAD_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, VictoryRoadTrainerObjects

VictoryRoadTrainerObjects:
	readmem wYCoord
	ifless 26, .UpperFloor
	endcallback

.UpperFloor:
	loadmem wMap6ObjectSprite, SPRITE_BLACK_BELT
	loadmem wMap6ObjectXCoord, 10 + 4
	loadmem wMap6ObjectYCoord, 14 + 4
	loadmem wMap6ObjectMovement, SPRITEMOVEDATA_STANDING_RIGHT
	loadmem wMap6ObjectPalette, (PAL_NPC_BLUE << 4) | OBJECTTYPE_TRAINER
	loadmem wMap6ObjectSightRange, 3
	loadmem wMap6ObjectScript, LOW(VictoryRoadTrainerDaisuke)
	loadmem wMap6ObjectScript + 1, HIGH(VictoryRoadTrainerDaisuke)
	endcallback

VictoryRoadNoop1Scene:
	end

VictoryRoadNoop2Scene:
	end

VictoryRoadRivalLeft:
	moveobject VICTORYROAD_RIVAL, 18, 11
	turnobject PLAYER, DOWN
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear VICTORYROAD_RIVAL
	applymovement VICTORYROAD_RIVAL, VictoryRoadRivalBattleApproachMovement1
	scall VictoryRoadRivalNext
	applymovement VICTORYROAD_RIVAL, VictoryRoadRivalBattleExitMovement1
	disappear VICTORYROAD_RIVAL
	setscene SCENE_VICTORYROAD_NOOP
	playmapmusic
	end

VictoryRoadRivalRight:
	turnobject PLAYER, DOWN
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear VICTORYROAD_RIVAL
	applymovement VICTORYROAD_RIVAL, VictoryRoadRivalBattleApproachMovement2
	scall VictoryRoadRivalNext
	applymovement VICTORYROAD_RIVAL, VictoryRoadRivalBattleExitMovement2
	disappear VICTORYROAD_RIVAL
	setscene SCENE_VICTORYROAD_NOOP
	playmapmusic
	end

VictoryRoadRivalNext:
	turnobject PLAYER, DOWN
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext VictoryRoadRivalBeforeText
	waitbutton
	closetext
	setevent EVENT_RIVAL_VICTORY_ROAD
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .PlayerTotodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .PlayerChikorita
	readmem wPlayerGender
	iftrue .SilverChikorita
	sjump .SilverTotodile

.PlayerTotodile:
	readmem wPlayerGender
	iftrue .SilverCyndaquil
	sjump .SilverChikorita

.PlayerChikorita:
	readmem wPlayerGender
	iftrue .SilverTotodile
	sjump .SilverCyndaquil

.SilverTotodile:
	winlosstext VictoryRoadRivalDefeatText, VictoryRoadRivalVictoryText
	setlasttalked VICTORYROAD_RIVAL
	loadtrainer RIVAL1, RIVAL1_5_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.SilverChikorita:
	winlosstext VictoryRoadRivalDefeatText, VictoryRoadRivalVictoryText
	setlasttalked VICTORYROAD_RIVAL
	loadtrainer RIVAL1, RIVAL1_5_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.SilverCyndaquil:
	winlosstext VictoryRoadRivalDefeatText, VictoryRoadRivalVictoryText
	setlasttalked VICTORYROAD_RIVAL
	loadtrainer RIVAL1, RIVAL1_5_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.AfterBattle:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext VictoryRoadRivalAfterText
	waitbutton
	closetext
	end

VictoryRoadTMEarthquake:
	itemball TM_EARTHQUAKE

VictoryRoadMaxRevive:
	itemball MAX_REVIVE

VictoryRoadXSpecial:
	itemball TM_MEGA_PUNCH

VictoryRoadHiddenFullRestore:
	hiddenitem FULL_RESTORE, EVENT_VICTORY_ROAD_HIDDEN_MAX_POTION

VictoryRoadHiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_VICTORY_ROAD_HIDDEN_FULL_HEAL

VictoryRoadRivalBattleApproachMovement1:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

VictoryRoadRivalBattleApproachMovement2:
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

VictoryRoadRivalBattleExitMovement1:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

VictoryRoadRivalBattleExitMovement2:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step_end

VictoryRoadRivalBeforeText:
	text "Hold it."

	para "…Are you going to"
	line "take the #MON"
	cont "LEAGUE challenge?"

	para "…Don't make me"
	line "laugh."

	para "You're so much"
	line "weaker than I am."

	para "I'm not like I was"
	line "before."

	para "I now have the"
	line "best and strongest"

	para "#MON with me."
	line "I'm invincible!"

	para "<PLAYER>!"
	line "I challenge you!"
	done

VictoryRoadRivalDefeatText:
	text "…I couldn't win…"

	para "I gave it every-"
	line "thing I had…"

	para "What you possess,"
	line "and what I lack…"

	para "I'm beginning to"
	line "understand what"

	para "that dragon master"
	line "said to me…"
	done

VictoryRoadRivalAfterText:
	text "…I haven't given"
	line "up on becoming the"
	cont "greatest trainer…"

	para "I'm going to find"
	line "out why I can't"

	para "win and become"
	line "stronger…"

	para "When I do, I will"
	line "challenge you."

	para "And I'll beat you"
	line "down with all my"
	cont "power."

	para "…Humph! You keep"
	line "at it until then."
	done

VictoryRoadRivalVictoryText:
	text "…Humph!"

	para "When it comes down"
	line "to it, nothing can"
	cont "beat power."

	para "I don't need any-"
	line "thing else."
	done

VictoryRoadTrainerBram:
	trainer HIKER, VR_HIKER_1, EVENT_BEAT_VR_HIKER_1, VictoryRoadBramSeenText, VictoryRoadBramBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VictoryRoadBramAfterText
	waitbutton
	closetext
	end

VictoryRoadBramSeenText:
	text "The road is tough"
	line "from here."
	done

VictoryRoadBramBeatenText:
	text "A solid climb!"
	done

VictoryRoadBramAfterText:
	text "Keep climbing!"
	done

VictoryRoadTrainerIvor:
	trainer HIKER, VR_HIKER_2, EVENT_BEAT_VR_HIKER_2, VictoryRoadIvorSeenText, VictoryRoadIvorBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VictoryRoadIvorAfterText
	waitbutton
	closetext
	end

VictoryRoadIvorSeenText:
	text "My partners know"
	line "these caves well."
	done

VictoryRoadIvorBeatenText:
	text "You know them too!"
	done

VictoryRoadIvorAfterText:
	text "Watch your step."
	done

VictoryRoadTrainerOscar:
	trainer SUPER_NERD, VR_NERD, EVENT_BEAT_VR_NERD, VictoryRoadOscarSeenText, VictoryRoadOscarBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VictoryRoadOscarAfterText
	waitbutton
	closetext
	end

VictoryRoadOscarSeenText:
	text "I study ancient"
	line "#MON!"
	done

VictoryRoadOscarBeatenText:
	text "A fascinating"
	line "battle!"
	done

VictoryRoadOscarAfterText:
	text "Fossils hold many"
	line "secrets."
	done

VictoryRoadTrainerDawson:
	trainer POKEMANIAC, VR_MANIAC, EVENT_BEAT_VR_MANIAC, VictoryRoadDawsonSeenText, VictoryRoadDawsonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VictoryRoadDawsonAfterText
	waitbutton
	closetext
	end

VictoryRoadDawsonSeenText:
	text "Look at my unusual"
	line "#MON!"
	done

VictoryRoadDawsonBeatenText:
	text "Impressive!"
	done

VictoryRoadDawsonAfterText:
	text "My collection is"
	line "one of a kind."
	done

VictoryRoadTrainerAlexa:
	trainer COOLTRAINERF, VR_COOL_F, EVENT_BEAT_VR_COOL_F, VictoryRoadAlexaSeenText, VictoryRoadAlexaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VictoryRoadAlexaAfterText
	waitbutton
	closetext
	end

VictoryRoadAlexaSeenText:
	text "We have trained"
	line "for the LEAGUE."
	done

VictoryRoadAlexaBeatenText:
	text "Well fought!"
	done

VictoryRoadAlexaAfterText:
	text "Good luck ahead."
	done

VictoryRoadTrainerGeorge:
	trainer COOLTRAINERM, VR_COOL_M, EVENT_BEAT_VR_COOL_M, VictoryRoadGeorgeSeenText, VictoryRoadGeorgeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VictoryRoadGeorgeAfterText
	waitbutton
	closetext
	end

VictoryRoadGeorgeSeenText:
	text "Show me what your"
	line "team can do!"
	done

VictoryRoadGeorgeBeatenText:
	text "What a team!"
	done

VictoryRoadGeorgeAfterText:
	text "The LEAGUE awaits."
	done

VictoryRoadTrainerNelson:
	trainer JUGGLER, VR_JUGGLER_1, EVENT_BEAT_VR_JUGGLER_1, VictoryRoadNelsonSeenText, VictoryRoadNelsonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VictoryRoadNelsonAfterText
	waitbutton
	closetext
	end

VictoryRoadNelsonSeenText:
	text "Can you keep up"
	line "with my tricks?"
	done

VictoryRoadNelsonBeatenText:
	text "I lost my grip!"
	done

VictoryRoadNelsonAfterText:
	text "Keep your focus."
	done

VictoryRoadTrainerGregory:
	trainer JUGGLER, VR_JUGGLER_2, EVENT_BEAT_VR_JUGGLER_2, VictoryRoadGregorySeenText, VictoryRoadGregoryBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VictoryRoadGregoryAfterText
	waitbutton
	closetext
	end

VictoryRoadGregorySeenText:
	text "My next trick is"
	line "a #MON battle!"
	done

VictoryRoadGregoryBeatenText:
	text "No trick worked!"
	done

VictoryRoadGregoryAfterText:
	text "Practice makes"
	line "perfect."
	done

VictoryRoadTrainerDaisuke:
	trainer BLACKBELT_T, VR_BLACKBELT, EVENT_BEAT_VR_BLACKBELT, VictoryRoadDaisukeSeenText, VictoryRoadDaisukeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VictoryRoadDaisukeAfterText
	waitbutton
	closetext
	end

VictoryRoadDaisukeSeenText:
	text "Our training has"
	line "brought us here!"
	done

VictoryRoadDaisukeBeatenText:
	text "Your strength won!"
	done

VictoryRoadDaisukeAfterText:
	text "Train hard for"
	line "the LEAGUE."
	done

VictoryRoadTrainerCedric:
	trainer POKEMANIAC, VR_MANIAC_2, EVENT_BEAT_VR_MANIAC_2, VictoryRoadCedricSeenText, VictoryRoadCedricBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VictoryRoadCedricAfterText
	waitbutton
	closetext
	end

VictoryRoadCedricSeenText:
	text "Rare #MON are"
	line "worth the search!"
	done

VictoryRoadCedricBeatenText:
	text "Well done!"
	done

VictoryRoadCedricAfterText:
	text "My team came from"
	line "all over JOHTO."
	done

VictoryRoadTrainerAlden:
	trainer POKEMANIAC, VR_MANIAC_3, EVENT_BEAT_VR_MANIAC_3, VictoryRoadAldenSeenText, VictoryRoadAldenBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VictoryRoadAldenAfterText
	waitbutton
	closetext
	end

VictoryRoadAldenSeenText:
	text "I searched far for"
	line "these #MON!"
	done

VictoryRoadAldenBeatenText:
	text "What a battle!"
	done

VictoryRoadAldenAfterText:
	text "Finding them was"
	line "worth the trip."
	done

VictoryRoad_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 67, VICTORY_ROAD_GATE, 3
	warp_event  1, 49, VICTORY_ROAD, 3
	warp_event  1, 35, VICTORY_ROAD, 2
	warp_event 13, 31, VICTORY_ROAD, 5
	warp_event 13, 17, VICTORY_ROAD, 4
	warp_event 17, 33, VICTORY_ROAD, 7
	warp_event 17, 19, VICTORY_ROAD, 6
	warp_event  0, 11, VICTORY_ROAD, 9
	warp_event  0, 27, VICTORY_ROAD, 8
	warp_event 13,  5, ROUTE_23, 3

	def_coord_events
	coord_event 12,  8, SCENE_VICTORYROAD_RIVAL_BATTLE, VictoryRoadRivalLeft
	coord_event 13,  8, SCENE_VICTORYROAD_RIVAL_BATTLE, VictoryRoadRivalRight

	def_bg_events
	bg_event  3, 29, BGEVENT_ITEM, VictoryRoadHiddenFullRestore
	bg_event  3, 65, BGEVENT_ITEM, VictoryRoadHiddenFullHeal

	def_object_events
	object_event 18, 13, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_VICTORY_ROAD
	object_event  3, 28, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadTMEarthquake, EVENT_VICTORY_ROAD_TM_EARTHQUAKE
	object_event 12, 48, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadMaxRevive, EVENT_VICTORY_ROAD_MAX_REVIVE
	object_event  7, 38, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadXSpecial, EVENT_VICTORY_ROAD_X_SPECIAL
	object_event  6, 65, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, VictoryRoadTrainerBram, -1
	object_event  9, 57, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, VictoryRoadTrainerIvor, -1
	object_event 16, 53, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, VictoryRoadTrainerOscar, -1
	object_event  5, 40, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, VictoryRoadTrainerDawson, -1
	object_event  8, 35, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, VictoryRoadTrainerAlexa, -1
	object_event  5, 53, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, VictoryRoadTrainerGeorge, -1
	object_event 14, 39, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, VictoryRoadTrainerNelson, -1
	object_event  3, 50, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, VictoryRoadTrainerGregory, -1
	object_event 15, 48, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, VictoryRoadTrainerCedric, -1
	object_event 12, 62, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, VictoryRoadTrainerAlden, -1
