	db BLASTOISE ; 009

	db  95,  75, 110,  65,  85,  90 ; 520BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, GROUND ; type
	db 45 ; catch rate
	db 210 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F12_5 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/blastoise/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/blastoise/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_MONSTER, EGG_WATER_1 ; egg groups

	; tm/hm learnset
	tmhm ICE_PUNCH, HEADBUTT, TAKE_DOWN, MIST, BLIZZARD, HYPER_BEAM, EARTHQUAKE, FISSURE, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, IRON_TAIL, RAIN_DANCE, PSYCH_UP, SURF, STRENGTH, WHIRLPOOL, WATERFALL, MEGA_PUNCH, MEGA_KICK, DOUBLE_EDGE, SKULL_BASH
	; end
