	db SHELLDER ; 090

	db  20,  55,  90,  40,  60,  45 ; 310BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, BUG ; type
	db 190 ; catch rate
	db 97 ; base exp
	db PEARL, BIG_PEARL ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/shellder/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/shellder/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_WATER_3, EGG_WATER_3 ; egg groups

	; tm/hm learnset
	tmhm TAKE_DOWN, MIST, BLIZZARD, TOXIC, DOUBLE_TEAM, LEECH_LIFE, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, EXTREMESPEED, SURF, WHIRLPOOL, WATERFALL, HORN_DRILL, DOUBLE_EDGE, HAZE, SKULL_BASH
	; end
