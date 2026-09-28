	db ZUBAT ; 041

	db  45,  60,  35,  80,  40,  30 ; 290BST
	;   hp  atk  def  spd  sat  sdf

	db POISON, FLYING ; type
	db 255 ; catch rate
	db 54 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 15 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/zubat/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/zubat/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	; tm/hm learnset
	tmhm SONICBOOM, TAKE_DOWN, TOXIC, DOUBLE_TEAM, HAZE, LEECH_LIFE, REST, SUBSTITUTE, SNORE, GIGA_DRAIN, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, EXTREMESPEED, DOUBLE_EDGE, MIST, SKULL_BASH
	; end
