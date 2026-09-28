	db GLOOM ; 044

	db  70,  65,  80,  40,  60,  50 ; 365BST
	;   hp  atk  def  spd  sat  sdf

	db GRASS, GRASS ; type
	db 120 ; catch rate
	db 132 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/gloom/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/gloom/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_PLANT, EGG_PLANT ; egg groups

	; tm/hm learnset
	tmhm TAKE_DOWN, SOLARBEAM, POISONPOWDER, STUN_SPORE, SLEEP_POWDER, TOXIC, PSYCHIC_M, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, GIGA_DRAIN, SLEEP_TALK, RETURN, FRUSTRATION, SWEET_SCENT, SUNNY_DAY, PSYCH_UP, CUT, DOUBLE_EDGE, SKULL_BASH, LEECH_LIFE
	; end
