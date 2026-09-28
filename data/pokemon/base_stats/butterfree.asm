	db BUTTERFREE ; 012

	db  95,  80,  70,  60,  90,  85 ; 480BST
	;   hp  atk  def  spd  sat  sdf

	db BUG, PSYCHIC_TYPE ; type
	db 45 ; catch rate
	db 160 ; base exp
	db NO_ITEM, SILVERPOWDER ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 15 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/butterfree/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/butterfree/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	; tm/hm learnset
	tmhm SONICBOOM, TAKE_DOWN, DISABLE, HYPER_BEAM, TOXIC, PSYCHIC_M, DOUBLE_TEAM, LEECH_LIFE, REST, SUBSTITUTE, SNORE, GIGA_DRAIN, SLEEP_TALK, RETURN, FRUSTRATION, SWEET_SCENT, PSYCH_UP, EXTREMESPEED, FLASH, DOUBLE_EDGE, POISONPOWDER, STUN_SPORE, SLEEP_POWDER, SKULL_BASH, DREAM_EATER
	; end
