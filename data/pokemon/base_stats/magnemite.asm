	db MAGNEMITE ; 081

	db  35,  55,  80,  25,  70,  45 ; 310BST
	;   hp  atk  def  spd  sat  sdf

	db ELECTRIC, STEEL ; type
	db 190 ; catch rate
	db 89 ; base exp
	db NO_ITEM, METAL_COAT ; items
	db GENDER_UNKNOWN ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/magnemite/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/magnemite/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_MINERAL, EGG_MINERAL ; egg groups

	; tm/hm learnset
	tmhm TAKE_DOWN, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, ZAP_CANNON, SLEEP_TALK, RETURN, FRUSTRATION, IRON_TAIL, PSYCH_UP, EXTREMESPEED, CUT, FLASH, DOUBLE_EDGE, SONICBOOM, SKULL_BASH
	; end
