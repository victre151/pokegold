	db SCYTHER ; 123

	db  45,  85,  65,  75,  25,  50 ; 345BST
	;   hp  atk  def  spd  sat  sdf

	db BUG, BUG ; type
	db 45 ; catch rate
	db 187 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 25 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/scyther/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/scyther/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	; tm/hm learnset
	tmhm SONICBOOM, HEADBUTT, TAKE_DOWN, HYPER_BEAM, TOXIC, DOUBLE_TEAM, LEECH_LIFE, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, IRON_TAIL, PSYCH_UP, EXTREMESPEED, CUT, DOUBLE_EDGE, SKULL_BASH
	; end
