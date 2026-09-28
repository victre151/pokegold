	db ELECTRODE ; 101

	db  50,  85,  65, 115,  90,  70 ; 475BST
	;   hp  atk  def  spd  sat  sdf

	db ELECTRIC, STEEL ; type
	db 60 ; catch rate
	db 150 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_UNKNOWN ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/electrode/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/electrode/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_MINERAL, EGG_MINERAL ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, HYPER_BEAM, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, ZAP_CANNON, SLEEP_TALK, RETURN, FRUSTRATION, IRON_TAIL, PSYCH_UP, EXTREMESPEED, CUT, FLASH, DOUBLE_EDGE, SONICBOOM, SKULL_BASH
	; end
