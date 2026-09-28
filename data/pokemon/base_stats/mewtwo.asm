	db MEWTWO ; 150

	db 105, 120,  85, 140, 130, 100 ; 680BST
	;   hp  atk  def  spd  sat  sdf

	db PSYCHIC_TYPE, FIGHTING ; type
	db 3 ; catch rate
	db 220 ; base exp
	db NO_ITEM, BERSERK_GENE ; items
	db GENDER_UNKNOWN ; gender ratio
	db 100 ; unknown 1
	db 120 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/mewtwo/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/mewtwo/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm MEGA_PUNCH, MEGA_KICK, JUMP_KICK, HEADBUTT, TAKE_DOWN, DISABLE, HYPER_BEAM, TOXIC, PSYCHIC_M, DOUBLE_TEAM, DREAM_EATER, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, DYNAMICPUNCH, CROSS_CHOP, PSYCH_UP, EXTREMESPEED, STRENGTH, FLASH, FIRE_PUNCH, ICE_PUNCH, THUNDERPUNCH, HORN_DRILL, DOUBLE_EDGE, MIST, BLIZZARD, SOLARBEAM, POISONPOWDER, STUN_SPORE, SLEEP_POWDER, FISSURE, HAZE, SKULL_BASH, LEECH_LIFE
	; end
