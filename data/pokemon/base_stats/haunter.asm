	db HAUNTER ; 093

	db  80,  40,  70,  60, 100,  35 ; 385BST
	;   hp  atk  def  spd  sat  sdf

	db GHOST, GHOST ; type
	db 90 ; catch rate
	db 126 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/haunter/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/haunter/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_INDETERMINATE, EGG_INDETERMINATE ; egg groups

	; tm/hm learnset
	tmhm TAKE_DOWN, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, REST, SUBSTITUTE, NIGHTMARE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, ICE_PUNCH, MIST, BLIZZARD, HAZE, DREAM_EATER, LEECH_LIFE
	; end
