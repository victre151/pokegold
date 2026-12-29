	object_const_def
	const ICEPATH1F_POKE_BALL1
	const ICEPATH1F_POKE_BALL2
	const ICEPATH1F_GOLD
	const ICEPATH1F_CRYSTAL

IcePath1F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, IcePath1FRivalObjectCallback
	callback MAPCALLBACK_SPRITES, IcePath1FRivalSpriteCallback

IcePath1FRivalObjectCallback:
	checkevent EVENT_RIVAL_ICE_PATH
	iftrue .hide
	checkevent EVENT_RIVAL_ICE_PATH_BATTLE
	iftrue .done
.hide:
	disappear ICEPATH1F_GOLD
	disappear ICEPATH1F_CRYSTAL
.done:
	endcallback

IcePath1FRivalSpriteCallback:
	readmem wPlayerGender
	iftrue .gold
	variablesprite SPRITE_OLIVINE_RIVAL, SPRITE_KRIS
	endcallback

.gold:
	variablesprite SPRITE_OLIVINE_RIVAL, SPRITE_CHRIS
	endcallback

IcePath1FRivalBattleTrigger:
	checkevent EVENT_RIVAL_ICE_PATH
	iftrue .done
	checkevent EVENT_BEAT_PRYCE
	iffalse .done
	setevent EVENT_RIVAL_ICE_PATH_BATTLE
	readmem wPlayerGender
	iftrue .gold
	appear ICEPATH1F_CRYSTAL
	opentext
	writetext IcePath1FCrystalBeforeText
	waitbutton
	closetext
	winlosstext IcePath1FCrystalWinText, IcePath1FCrystalLossText
	loadtrainer RIVAL4, RIVAL4_ICE_PATH
	sjump .battle

.gold:
	appear ICEPATH1F_GOLD
	opentext
	writetext IcePath1FGoldBeforeText
	waitbutton
	closetext
	winlosstext IcePath1FGoldWinText, IcePath1FGoldLossText
	loadtrainer RIVAL3, RIVAL3_ICE_PATH

.battle:
	startbattle
	dontrestartmapmusic
	reloadmap
	playmusic MUSIC_RIVAL_AFTER
	readmem wPlayerGender
	iftrue .gold_after
	opentext
	writetext IcePath1FCrystalAfterText
	waitbutton
	closetext
	sjump .leave

.gold_after:
	opentext
	writetext IcePath1FGoldAfterText
	waitbutton
	closetext

.leave:
	readmem wPlayerGender
	iftrue .gold_leave
	applymovement ICEPATH1F_CRYSTAL, IcePath1FRivalLeaveMovement
	disappear ICEPATH1F_CRYSTAL
	sjump .finish

.gold_leave:
	applymovement ICEPATH1F_GOLD, IcePath1FRivalLeaveMovement
	disappear ICEPATH1F_GOLD

.finish:
	clearevent EVENT_RIVAL_ICE_PATH_BATTLE
	setevent EVENT_RIVAL_ICE_PATH
	playmapmusic
.done:
	end

IcePath1FHMWaterfall:
	itemball HM_WATERFALL

IcePath1FPPUp:
	itemball PP_UP

IcePath1FRivalLeaveMovement:
	step RIGHT
	step UP
	step UP
	step LEFT
	step UP
	step UP
	step UP
	step_end

IcePath1FGoldBeforeText:
	text_ram wRival2Name
	text ":"
	line "Hey, <PLAYER>!"
	para "I just came from"
	line "BLACKTHORN."
	para "ELM asked me to"
	line "study ICE PATH"
	cont "on my way back."
	para "Let's battle before"
	line "I get to work!"
	done

IcePath1FCrystalBeforeText:
	text_ram wRival2Name
	text ":"
	line "<PLAYER>."
	para "I just came from"
	line "BLACKTHORN."
	para "ELM asked me to"
	line "study ICE PATH"
	cont "before I return."
	para "Let's battle."
	done

IcePath1FGoldWinText:
	text_ram wRival2Name
	text ": Nice going!"
	para "You've really"
	line "gotten stronger!"
	done

IcePath1FGoldLossText:
	text_ram wRival2Name
	text ": All right!"
	para "That gives me"
	line "more to study."
	done

IcePath1FGoldAfterText:
	text_ram wRival2Name
	text ": Now I really"
	line "need to get to"
	cont "work."
	para "I'll report to ELM"
	line "soon. See ya!"
	done

IcePath1FCrystalWinText:
	text_ram wRival2Name
	text ": You win."
	para "Your training is"
	line "paying off."
	done

IcePath1FCrystalLossText:
	text_ram wRival2Name
	text ": I won, but"
	line "there's still"
	cont "more to learn."
	done

IcePath1FCrystalAfterText:
	text_ram wRival2Name
	text ": I should"
	line "continue my work"
	cont "now."
	para "I'll report to ELM"
	line "soon. Take care."
	done

IcePath1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 19, ROUTE_44, 1
	warp_event 36, 27, BLACKTHORN_CITY, 7
	warp_event 37,  5, ICE_PATH_B1F, 1
	warp_event 37, 13, ICE_PATH_B1F, 7

	def_coord_events
	coord_event 36, 26, SCENE_ALWAYS, IcePath1FRivalBattleTrigger

	def_bg_events

	def_object_events
	object_event 31,  7, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, IcePath1FHMWaterfall, EVENT_GOT_HM07_WATERFALL
	object_event 32, 23, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, IcePath1FPPUp, EVENT_ICE_PATH_1F_PP_UP
	object_event 36, 27, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event 36, 27, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
