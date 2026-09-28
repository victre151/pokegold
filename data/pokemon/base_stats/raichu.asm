	db RAICHU ; 026

	db  75,  90,  55, 105,  95,  85 ; 505BST
	;   hp  atk  def  spd  sat  sdf

	db ELECTRIC, ELECTRIC ; type
	db 75 ; catch rate
	db 122 ; base exp
	db NO_ITEM, BERRY ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 10 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/raichu/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/raichu/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_FAIRY ; egg groups

	; tm/hm learnset
	tmhm THUNDERPUNCH, HEADBUTT, TAKE_DOWN, HYPER_BEAM, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, ZAP_CANNON, SLEEP_TALK, RETURN, FRUSTRATION, IRON_TAIL, PSYCH_UP, EXTREMESPEED, FLASH, MEGA_PUNCH, MEGA_KICK, DOUBLE_EDGE, SONICBOOM, SKULL_BASH
	; end
