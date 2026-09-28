	db DEWGONG ; 087

	db  85, 115,  80,  45,  70,  75 ; 470BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, ICE ; type
	db 75 ; catch rate
	db 176 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/dewgong/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/dewgong/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_1, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, MIST, BLIZZARD, HYPER_BEAM, EARTHQUAKE, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, SURF, WHIRLPOOL, WATERFALL, HORN_DRILL, DOUBLE_EDGE, FISSURE, HAZE, SKULL_BASH
	; end
