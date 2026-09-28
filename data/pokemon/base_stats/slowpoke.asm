	db SLOWPOKE ; 079

	db  70,  60,  50,  35,  60,  40 ; 315BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, WATER ; type
	db 190 ; catch rate
	db 99 ; base exp
	db NO_ITEM, KINGS_ROCK ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/slowpoke/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/slowpoke/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_MONSTER, EGG_WATER_1 ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, MIST, BLIZZARD, TOXIC, PSYCHIC_M, DOUBLE_TEAM, LEECH_LIFE, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, EXTREMESPEED, SURF, WATERFALL, DOUBLE_EDGE, DISABLE, SKULL_BASH
	; end
