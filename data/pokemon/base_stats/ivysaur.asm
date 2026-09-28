	db IVYSAUR ; 002

	db  80,  60,  55,  45,  75,  70 ; 385BST
	;   hp  atk  def  spd  sat  sdf

	db GRASS, POISON ; type
	db 45 ; catch rate
	db 141 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F12_5 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/ivysaur/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/ivysaur/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_MONSTER, EGG_PLANT ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, SOLARBEAM, POISONPOWDER, STUN_SPORE, SLEEP_POWDER, EARTHQUAKE, TOXIC, DOUBLE_TEAM, HAZE, REST, SUBSTITUTE, SNORE, GIGA_DRAIN, SLEEP_TALK, RETURN, FRUSTRATION, SWEET_SCENT, SUNNY_DAY, PSYCH_UP, CUT, DOUBLE_EDGE, SKULL_BASH, LEECH_LIFE
	; end
