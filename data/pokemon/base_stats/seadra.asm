	db SEADRA ; 117

	db  55,  80,  70,  65,  75,  45 ; 390BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, ICE ; type
	db 75 ; catch rate
	db 155 ; base exp
	db NO_ITEM, DRAGON_SCALE ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/seadra/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/seadra/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_1, EGG_DRAGON ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, MIST, BLIZZARD, HYPER_BEAM, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, EXTREMESPEED, SURF, WHIRLPOOL, WATERFALL, DOUBLE_EDGE, SONICBOOM, SKULL_BASH
	; end
