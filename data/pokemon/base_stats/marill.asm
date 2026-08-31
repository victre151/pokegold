	db MARILL ; 183

	db  60,  25,  65,  20,  85,  55 ; 310BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, WATER ; type
	db 190 ; catch rate
	db 58 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/marill/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/marill/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_WATER_1, EGG_FAIRY ; egg groups

	; tm/hm learnset
	tmhm ICE_PUNCH, HEADBUTT, TAKE_DOWN, MIST, BLIZZARD, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, EXTREMESPEED, SURF, WHIRLPOOL, WATERFALL
	; end
