	db GOLDUCK ; 055

	db  75,  95,  70, 100,  85,  60 ; 485BST
	;   hp  atk  def  spd  sat  sdf

	db ICE, PSYCHIC_TYPE ; type
	db 75 ; catch rate
	db 174 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/golduck/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/golduck/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_1, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm ICE_PUNCH, HEADBUTT, TAKE_DOWN, BLIZZARD, HYPER_BEAM, TOXIC, PSYCHIC_M, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, EXTREMESPEED, FLASH, WATERFALL, MEGA_PUNCH, MEGA_KICK, DOUBLE_EDGE, DISABLE, MIST, HAZE, SKULL_BASH
	; end
