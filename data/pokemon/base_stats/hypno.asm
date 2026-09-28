	db HYPNO ; 097

	db  85,  80,  70,  60, 115,  65 ; 475BST
	;   hp  atk  def  spd  sat  sdf

	db PSYCHIC_TYPE, GHOST ; type
	db 75 ; catch rate
	db 165 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/hypno/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/hypno/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_HUMANSHAPE, EGG_HUMANSHAPE ; egg groups

	; tm/hm learnset
	tmhm ICE_PUNCH, HEADBUTT, TAKE_DOWN, DISABLE, HYPER_BEAM, TOXIC, PSYCHIC_M, NIGHT_SHADE, DOUBLE_TEAM, DREAM_EATER, REST, SUBSTITUTE, NIGHTMARE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, FLASH, DOUBLE_EDGE, SKULL_BASH
	; end
