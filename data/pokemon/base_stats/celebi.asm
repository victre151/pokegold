	db CELEBI ; 251

	db 100, 115, 105, 110, 130, 120 ; 680BST
	;   hp  atk  def  spd  sat  sdf

	db GHOST, GRASS ; type
	db 45 ; catch rate
	db 64 ; base exp
	db NO_ITEM, MIRACLEBERRY ; items
	db GENDER_UNKNOWN ; gender ratio
	db 100 ; unknown 1
	db 120 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/celebi/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/celebi/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, HYPER_BEAM, SOLARBEAM, POISONPOWDER, STUN_SPORE, SLEEP_POWDER, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, REST, SUBSTITUTE, NIGHTMARE, SNORE, GIGA_DRAIN, SLEEP_TALK, RETURN, FRUSTRATION, SWEET_SCENT, SUNNY_DAY, PSYCH_UP, EXTREMESPEED, FLASH
	; end
