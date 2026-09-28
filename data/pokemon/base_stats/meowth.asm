	db MEOWTH ; 052

	db  45,  55,  35,  85,  50,  40 ; 310BST
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, NORMAL ; type
	db 255 ; catch rate
	db 69 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/meowth/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/meowth/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, DOUBLE_EDGE, EARTHQUAKE, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, EXTREMESPEED, FISSURE, SKULL_BASH
	; end
