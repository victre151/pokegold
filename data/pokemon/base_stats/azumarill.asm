	db AZUMARILL ; 184

	db  90,  95,  75,  50, 105,  80 ; 495BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, NORMAL ; type
	db 75 ; catch rate
	db 153 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/azumarill/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/azumarill/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_WATER_1, EGG_FAIRY ; egg groups

	; tm/hm learnset
	tmhm ICE_PUNCH, HEADBUTT, TAKE_DOWN, DOUBLE_EDGE, MIST, BLIZZARD, HYPER_BEAM, TOXIC, DOUBLE_TEAM, SKULL_BASH, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, EXTREMESPEED, SURF, STRENGTH, WHIRLPOOL, WATERFALL
	; end
