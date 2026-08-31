	db NOCTOWL ; 164

	db  90,  80,  45,  75,  85, 100 ; 475BST
	;   hp  atk  def  spd  sat  sdf

	db FLYING, GHOST ; type
	db 90 ; catch rate
	db 162 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 15 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/noctowl/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/noctowl/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	; tm/hm learnset
	tmhm WING_ATTACK, TAKE_DOWN, HYPER_BEAM, TOXIC, PSYCHIC_M, NIGHT_SHADE, DOUBLE_TEAM, REST, SUBSTITUTE, NIGHTMARE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, EXTREMESPEED, FLY, FLASH
	; end
