	db OMASTAR ; 139

	db 105,  85, 115,  50,  75,  65 ; 495BST
	;   hp  atk  def  spd  sat  sdf

	db ROCK, WATER ; type
	db 45 ; catch rate
	db 199 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F12_5 ; gender ratio
	db 100 ; unknown 1
	db 30 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/omastar/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/omastar/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_1, EGG_WATER_3 ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, MIST, BLIZZARD, HYPER_BEAM, EARTHQUAKE, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SANDSTORM, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, SURF, WHIRLPOOL, WATERFALL, DOUBLE_EDGE, DISABLE, SKULL_BASH
	; end
