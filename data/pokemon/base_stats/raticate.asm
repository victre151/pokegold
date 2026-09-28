	db RATICATE ; 020

	db  65,  90,  75, 105,  85,  55 ; 475BST
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, NORMAL ; type
	db 90 ; catch rate
	db 116 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 15 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/raticate/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/raticate/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, TOXIC, DOUBLE_TEAM, SKULL_BASH, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, EXTREMESPEED, STRENGTH, FISSURE
	; end
