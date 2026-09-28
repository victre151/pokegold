	db POLIWRATH ; 062

	db  95,  90, 100,  60,  80,  85 ; 510BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, FIGHTING ; type
	db 45 ; catch rate
	db 185 ; base exp
	db NO_ITEM, KINGS_ROCK ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/poliwrath/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/poliwrath/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_WATER_1, EGG_WATER_1 ; egg groups

	; tm/hm learnset
	tmhm MEGA_PUNCH, ICE_PUNCH, MEGA_KICK, JUMP_KICK, HEADBUTT, TAKE_DOWN, MIST, BLIZZARD, HYPER_BEAM, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, DYNAMICPUNCH, CROSS_CHOP, RAIN_DANCE, PSYCH_UP, SURF, STRENGTH, WHIRLPOOL, WATERFALL, DOUBLE_EDGE, SKULL_BASH
	; end
