	db POLIWAG ; 060

	db  55,  50,  70,  35,  50,  20 ; 280BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, WATER ; type
	db 255 ; catch rate
	db 77 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/poliwag/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/poliwag/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_WATER_1, EGG_WATER_1 ; egg groups

	; tm/hm learnset
	tmhm ICE_PUNCH, HEADBUTT, TAKE_DOWN, MIST, BLIZZARD, TOXIC, PSYCHIC_M, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, RAIN_DANCE, PSYCH_UP, SURF, WHIRLPOOL, WATERFALL, MEGA_KICK, DOUBLE_EDGE, DISABLE, SKULL_BASH
	; end
