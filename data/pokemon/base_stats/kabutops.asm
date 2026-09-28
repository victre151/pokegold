	db KABUTOPS ; 141

	db  50, 115,  85, 105,  45,  95 ; 495BST
	;   hp  atk  def  spd  sat  sdf

	db ROCK, BUG ; type
	db 45 ; catch rate
	db 201 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F12_5 ; gender ratio
	db 100 ; unknown 1
	db 30 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/kabutops/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/kabutops/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_1, EGG_WATER_3 ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, HYPER_BEAM, EARTHQUAKE, TOXIC, DOUBLE_TEAM, LEECH_LIFE, REST, SUBSTITUTE, SNORE, SANDSTORM, GIGA_DRAIN, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, CUT, DOUBLE_EDGE, FISSURE, SKULL_BASH
	; end
