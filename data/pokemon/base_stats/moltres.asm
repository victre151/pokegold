	db MOLTRES ; 146

	db  80, 110,  95, 105, 130, 100 ; 620BST
	;   hp  atk  def  spd  sat  sdf

	db FIRE, FLYING ; type
	db 3 ; catch rate
	db 217 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_UNKNOWN ; gender ratio
	db 100 ; unknown 1
	db 80 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/moltres/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/moltres/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm SONICBOOM, TAKE_DOWN, HYPER_BEAM, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, SUNNY_DAY, PSYCH_UP, EXTREMESPEED, FLY, DOUBLE_EDGE, SKULL_BASH
	; end
