	db PARASECT ; 047

	db  75, 110,  95,  40,  85,  70 ; 475BST
	;   hp  atk  def  spd  sat  sdf

	db GRASS, GHOST ; type
	db 75 ; catch rate
	db 128 ; base exp
	db TINYMUSHROOM, BIG_MUSHROOM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/parasect/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/parasect/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_PLANT ; egg groups

	; tm/hm learnset
	tmhm TAKE_DOWN, HYPER_BEAM, SOLARBEAM, POISONPOWDER, STUN_SPORE, SLEEP_POWDER, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, LEECH_LIFE, REST, SUBSTITUTE, SNORE, GIGA_DRAIN, SLEEP_TALK, RETURN, FRUSTRATION, SWEET_SCENT, SUNNY_DAY, PSYCH_UP, CUT, FLASH, DOUBLE_EDGE, DISABLE, SKULL_BASH
	; end
