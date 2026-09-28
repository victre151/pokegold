	db DRAGONITE ; 149

	db  85, 125,  95,  80, 105,  90 ; 580BST
	;   hp  atk  def  spd  sat  sdf

	db DRAGON, FLYING ; type
	db 45 ; catch rate
	db 218 ; base exp
	db NO_ITEM, DRAGON_SCALE ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 40 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/dragonite/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/dragonite/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_WATER_1, EGG_DRAGON ; egg groups

	; tm/hm learnset
	tmhm FIRE_PUNCH, ICE_PUNCH, SONICBOOM, HEADBUTT, TAKE_DOWN, BLIZZARD, HYPER_BEAM, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, OUTRAGE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, EXTREMESPEED, FLY, SURF, STRENGTH, WHIRLPOOL, WATERFALL, HORN_DRILL, DOUBLE_EDGE, SKULL_BASH
	; end
