	db GOLDEEN ; 118

	db  70,  50,  65,  40,  55,  45 ; 325BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, NORMAL ; type
	db 225 ; catch rate
	db 111 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/goldeen/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/goldeen/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_2, EGG_WATER_2 ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, DOUBLE_EDGE, MIST, BLIZZARD, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, EXTREMESPEED, SURF, WATERFALL, HORN_DRILL, SKULL_BASH
	; end
