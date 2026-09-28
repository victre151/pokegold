	db ARCANINE ; 059

	db 105, 115,  90,  45,  85,  75 ; 515BST
	;   hp  atk  def  spd  sat  sdf

	db FIRE, DRAGON ; type
	db 75 ; catch rate
	db 213 ; base exp
	db BURNT_BERRY, BURNT_BERRY ; items
	db GENDER_F25 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/arcanine/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/arcanine/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, HYPER_BEAM, EARTHQUAKE, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, OUTRAGE, SLEEP_TALK, RETURN, FRUSTRATION, SUNNY_DAY, PSYCH_UP, EXTREMESPEED, DOUBLE_EDGE, FISSURE, SKULL_BASH
	; end
