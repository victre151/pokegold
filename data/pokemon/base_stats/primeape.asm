	db PRIMEAPE ; 057

	db  55, 105,  65,  90,  85,  75 ; 475BST
	;   hp  atk  def  spd  sat  sdf

	db FIGHTING, GHOST ; type
	db 75 ; catch rate
	db 149 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/primeape/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/primeape/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm MEGA_PUNCH, ICE_PUNCH, MEGA_KICK, JUMP_KICK, HEADBUTT, TAKE_DOWN, HYPER_BEAM, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, DYNAMICPUNCH, CROSS_CHOP, PSYCH_UP, EXTREMESPEED, STRENGTH, DOUBLE_EDGE, BLIZZARD, SKULL_BASH
	; end
