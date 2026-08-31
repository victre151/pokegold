	db TOGEPI ; 175

	db  45,  40,  55,  35,  65,  70 ; 310BST
	;   hp  atk  def  spd  sat  sdf

	db PSYCHIC_TYPE, PSYCHIC_TYPE
	db 190 ; catch rate
	db 74 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F12_5 ; gender ratio
	db 100 ; unknown 1
	db 10 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/togepi/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/togepi/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm WING_ATTACK, HEADBUTT, TAKE_DOWN, TOXIC, PSYCHIC_M, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, EXTREMESPEED
	; end
