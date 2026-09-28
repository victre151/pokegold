	db SEAKING ; 119

	db 100,  75,  85,  70,  80,  65 ; 475BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, NORMAL ; type
	db 60 ; catch rate
	db 170 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/seaking/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/seaking/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_2, EGG_WATER_2 ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, DOUBLE_EDGE, MIST, BLIZZARD, HYPER_BEAM, TOXIC, DOUBLE_TEAM, SKULL_BASH, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, EXTREMESPEED, SURF, WATERFALL, HORN_DRILL
	; end
