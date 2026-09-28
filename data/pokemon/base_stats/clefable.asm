	db CLEFABLE ; 036

	db  85,  90,  80,  70, 100,  75 ; 500BST
	;   hp  atk  def  spd  sat  sdf

	db PSYCHIC_TYPE, PSYCHIC_TYPE ; type
	db 25 ; catch rate
	db 129 ; base exp
	db MYSTERYBERRY, MOON_STONE ; items
	db GENDER_F75 ; gender ratio
	db 100 ; unknown 1
	db 10 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/clefable/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/clefable/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_FAIRY, EGG_FAIRY ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, DISABLE, HYPER_BEAM, TOXIC, PSYCHIC_M, DOUBLE_TEAM, DREAM_EATER, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, FLASH, DOUBLE_EDGE, SKULL_BASH
	; end
