	db WIGGLYTUFF ; 040

	db 115,  95,  50,  65,  80,  75 ; 480BST
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, NORMAL ; type
	db 50 ; catch rate
	db 109 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F75 ; gender ratio
	db 100 ; unknown 1
	db 10 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/wigglytuff/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/wigglytuff/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_FAIRY, EGG_FAIRY ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, TOXIC, DOUBLE_TEAM, SKULL_BASH, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, STRENGTH, SONICBOOM, DISABLE, DREAM_EATER
	; end
