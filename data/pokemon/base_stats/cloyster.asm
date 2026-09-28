	db CLOYSTER ; 091

	db  65, 100, 115,  75,  90,  70 ; 515BST
	;   hp  atk  def  spd  sat  sdf

	db BUG, ICE ; type
	db 60 ; catch rate
	db 203 ; base exp
	db PEARL, BIG_PEARL ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/cloyster/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/cloyster/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_WATER_3, EGG_WATER_3 ; egg groups

	; tm/hm learnset
	tmhm TAKE_DOWN, BLIZZARD, HYPER_BEAM, TOXIC, DOUBLE_TEAM, LEECH_LIFE, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, EXTREMESPEED, WATERFALL, HORN_DRILL, DOUBLE_EDGE, MIST, HAZE, SKULL_BASH
	; end
