	db RHYDON ; 112

	db 115, 105,  90,  45,  65,  85 ; 505BST
	;   hp  atk  def  spd  sat  sdf

	db ROCK, ROCK ; type
	db 60 ; catch rate
	db 204 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/rhydon/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/rhydon/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_MONSTER, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, HYPER_BEAM, EARTHQUAKE, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SANDSTORM, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, STRENGTH, MEGA_PUNCH, MEGA_KICK, HORN_DRILL, DOUBLE_EDGE, FISSURE, SKULL_BASH
	; end
