	db METAPOD ; 011

	db  70,  35,  65,  30,  40,  45 ; 285BST
	;   hp  atk  def  spd  sat  sdf

	db BUG, BUG ; type
	db 120 ; catch rate
	db 72 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 15 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/metapod/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/metapod/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	; tm/hm learnset
	tmhm TAKE_DOWN, LEECH_LIFE, GIGA_DRAIN, DOUBLE_EDGE, SKULL_BASH, REST, SUBSTITUTE
	; end
