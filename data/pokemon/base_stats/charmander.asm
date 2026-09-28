	db CHARMANDER ; 004

	db  30,  55,  40,  60,  50,  35 ; 270BST
	;   hp  atk  def  spd  sat  sdf

	db FIRE, FIRE ; type
	db 75 ; catch rate
	db 65 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F12_5 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/charmander/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/charmander/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_MONSTER, EGG_DRAGON ; egg groups

	; tm/hm learnset
	tmhm FIRE_PUNCH, HEADBUTT, TAKE_DOWN, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, SUNNY_DAY, PSYCH_UP, EXTREMESPEED, MEGA_PUNCH, MEGA_KICK, DOUBLE_EDGE, SKULL_BASH
	; end
