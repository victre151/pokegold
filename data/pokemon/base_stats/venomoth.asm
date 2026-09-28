	db VENOMOTH ; 049

	db  70,  75,  60, 100,  95,  65 ; 465BST
	;   hp  atk  def  spd  sat  sdf

	db POISON, PSYCHIC_TYPE ; type
	db 75 ; catch rate
	db 138 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/venomoth/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/venomoth/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	; tm/hm learnset
	tmhm TAKE_DOWN, DISABLE, HYPER_BEAM, TOXIC, PSYCHIC_M, DOUBLE_TEAM, HAZE, LEECH_LIFE, REST, SUBSTITUTE, SNORE, GIGA_DRAIN, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, EXTREMESPEED, FLASH, DOUBLE_EDGE, POISONPOWDER, STUN_SPORE, SLEEP_POWDER, SKULL_BASH, DREAM_EATER
	; end
