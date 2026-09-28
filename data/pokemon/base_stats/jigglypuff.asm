	db JIGGLYPUFF ; 039

	db 100,  55,  30,  40,  45,  35 ; 305BST
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, NORMAL ; type
	db 170 ; catch rate
	db 76 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F75 ; gender ratio
	db 100 ; unknown 1
	db 10 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/jigglypuff/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/jigglypuff/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_FAIRY, EGG_FAIRY ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, DOUBLE_EDGE, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, STRENGTH, SONICBOOM, DISABLE, SKULL_BASH, DREAM_EATER
	; end
