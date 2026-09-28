	db PSYDUCK ; 054

	db  50,  60,  45,  65,  55,  35 ; 310BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, PSYCHIC_TYPE ; type
	db 190 ; catch rate
	db 80 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/psyduck/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/psyduck/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_1, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm ICE_PUNCH, HEADBUTT, TAKE_DOWN, MIST, BLIZZARD, TOXIC, PSYCHIC_M, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, EXTREMESPEED, SURF, FLASH, WHIRLPOOL, WATERFALL, MEGA_PUNCH, MEGA_KICK, DOUBLE_EDGE, DISABLE, HAZE, SKULL_BASH
	; end
