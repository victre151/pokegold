	db HITMONCHAN ; 107

	db  65, 115,  60, 105,  80,  70 ; 495BST
	;   hp  atk  def  spd  sat  sdf

	db FIGHTING, FIGHTING ; type
	db 45 ; catch rate
	db 140 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F0 ; gender ratio
	db 100 ; unknown 1
	db 25 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/hitmonchan/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/hitmonchan/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_HUMANSHAPE, EGG_HUMANSHAPE ; egg groups

	; tm/hm learnset
	tmhm MEGA_PUNCH, FIRE_PUNCH, ICE_PUNCH, THUNDERPUNCH, MEGA_KICK, JUMP_KICK, HEADBUTT, TAKE_DOWN, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, DYNAMICPUNCH, CROSS_CHOP, PSYCH_UP, EXTREMESPEED, STRENGTH, DOUBLE_EDGE, SONICBOOM
	; end
