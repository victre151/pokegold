	db JYNX ; 124

	db  70,  80,  50, 105,  95,  65 ; 465BST
	;   hp  atk  def  spd  sat  sdf

	db ICE, PSYCHIC_TYPE ; type
	db 45 ; catch rate
	db 137 ; base exp
	db ICE_BERRY, ICE_BERRY ; items
	db GENDER_F100 ; gender ratio
	db 100 ; unknown 1
	db 25 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/jynx/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/jynx/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_HUMANSHAPE, EGG_HUMANSHAPE ; egg groups

	; tm/hm learnset
	tmhm ICE_PUNCH, HEADBUTT, TAKE_DOWN, DISABLE, BLIZZARD, HYPER_BEAM, TOXIC, PSYCHIC_M, DOUBLE_TEAM, DREAM_EATER, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, MEGA_PUNCH, MEGA_KICK, DOUBLE_EDGE, SKULL_BASH
	; end
