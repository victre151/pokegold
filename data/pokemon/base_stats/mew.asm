	db MEW ; 151

	db 115, 115, 115, 115, 110, 110 ; 680BST
	;   hp  atk  def  spd  sat  sdf

	db GHOST, NORMAL ; type
	db 45 ; catch rate
	db 64 ; base exp
	db NO_ITEM, MIRACLEBERRY ; items
	db GENDER_UNKNOWN ; gender ratio
	db 100 ; unknown 1
	db 120 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/mew/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/mew/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, HORN_DRILL, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, SKULL_BASH, REST, SUBSTITUTE, NIGHTMARE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, SWEET_SCENT, PSYCH_UP, EXTREMESPEED, STRENGTH, FLASH, MEGA_PUNCH, FIRE_PUNCH, ICE_PUNCH, THUNDERPUNCH, MEGA_KICK, DISABLE, MIST, BLIZZARD, SOLARBEAM, POISONPOWDER, STUN_SPORE, SLEEP_POWDER, FISSURE, HAZE, DREAM_EATER, LEECH_LIFE
	; end
