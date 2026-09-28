	db GOLEM ; 076

	db  80,  95, 115,  45,  75, 100 ; 510BST
	;   hp  atk  def  spd  sat  sdf

	db ROCK, GROUND ; type
	db 45 ; catch rate
	db 177 ; base exp
	db NO_ITEM, EVERSTONE ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 15 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/golem/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/golem/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_MINERAL, EGG_MINERAL ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, HYPER_BEAM, EARTHQUAKE, FISSURE, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SANDSTORM, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, STRENGTH, MEGA_PUNCH, DOUBLE_EDGE, SKULL_BASH
	; end
