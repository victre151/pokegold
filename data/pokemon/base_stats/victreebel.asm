	db VICTREEBEL ; 071

	db  80, 105,  65,  70,  95,  75 ; 490BST
	;   hp  atk  def  spd  sat  sdf

	db GRASS, POISON ; type
	db 45 ; catch rate
	db 191 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/victreebel/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/victreebel/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_PLANT, EGG_PLANT ; egg groups

	; tm/hm learnset
	tmhm TAKE_DOWN, HYPER_BEAM, SOLARBEAM, POISONPOWDER, STUN_SPORE, SLEEP_POWDER, TOXIC, DOUBLE_TEAM, HAZE, LEECH_LIFE, REST, SUBSTITUTE, SNORE, GIGA_DRAIN, SLEEP_TALK, RETURN, FRUSTRATION, SWEET_SCENT, SUNNY_DAY, PSYCH_UP, CUT, DOUBLE_EDGE
	; end
