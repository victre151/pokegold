	db CORSOLA ; 222

	db  55,  75, 110,  20,  80,  90 ; 430BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, ROCK ; type
	db 60 ; catch rate
	db 113 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F75 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/corsola/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/corsola/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_WATER_1, EGG_WATER_3 ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, MIST, EARTHQUAKE, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SANDSTORM, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, SURF, STRENGTH, WHIRLPOOL, WATERFALL
	; end
