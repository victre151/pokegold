	db CROBAT ; 169

	db  85,  90,  80, 105,  70,  65 ; 495BST
	;   hp  atk  def  spd  sat  sdf

	db POISON, FLYING ; type
	db 90 ; catch rate
	db 204 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 15 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/crobat/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/crobat/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	; tm/hm learnset
	tmhm WING_ATTACK, TAKE_DOWN, HYPER_BEAM, TOXIC, DOUBLE_TEAM, HAZE, LEECH_LIFE, REST, SUBSTITUTE, SNORE, GIGA_DRAIN, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, EXTREMESPEED, FLY
	; end
