	db KINGLER ; 099

	db  75,  90, 115,  60,  70,  80 ; 490BST
	;   hp  atk  def  spd  sat  sdf

	db BUG, WATER ; type
	db 60 ; catch rate
	db 206 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/kingler/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/kingler/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_3, EGG_WATER_3 ; egg groups

	; tm/hm learnset
	tmhm TAKE_DOWN, MIST, BLIZZARD, HYPER_BEAM, EARTHQUAKE, TOXIC, DOUBLE_TEAM, LEECH_LIFE, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, CUT, SURF, WHIRLPOOL, WATERFALL, DOUBLE_EDGE, FISSURE, SKULL_BASH
	; end
