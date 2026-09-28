	db PONYTA ; 077

	db  45,  55,  50,  90,  60,  30 ; 330BST
	;   hp  atk  def  spd  sat  sdf

	db FIRE, FIRE ; type
	db 190 ; catch rate
	db 152 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/ponyta/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/ponyta/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, EARTHQUAKE, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, SUNNY_DAY, PSYCH_UP, EXTREMESPEED, MEGA_KICK, HORN_DRILL, DOUBLE_EDGE, FISSURE, SKULL_BASH
	; end
