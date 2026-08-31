	db RAIKOU ; 243

	db  90, 115,  85, 130, 105,  95 ; 620BST
	;   hp  atk  def  spd  sat  sdf

	db ELECTRIC, DARK ; type
	db 3 ; catch rate
	db 216 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_UNKNOWN ; gender ratio
	db 100 ; unknown 1
	db 80 ; step cycles to hatch
	db 5 ; unknown 2
	INCBIN "gfx/pokemon/raikou/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, HYPER_BEAM, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, ZAP_CANNON, SLEEP_TALK, RETURN, FRUSTRATION, PURSUIT, PSYCH_UP, EXTREMESPEED, FLASH
	; end
