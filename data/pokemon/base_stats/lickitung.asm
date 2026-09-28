	db LICKITUNG ; 108

	db 100,  90,  70,  55,  85,  30 ; 430BST
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, GHOST ; type
	db 45 ; catch rate
	db 127 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/lickitung/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/lickitung/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_MONSTER, EGG_MONSTER ; egg groups

	; tm/hm learnset
	tmhm ICE_PUNCH, HEADBUTT, HORN_DRILL, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, EARTHQUAKE, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, SKULL_BASH, REST, SUBSTITUTE, NIGHTMARE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, STRENGTH, MEGA_PUNCH, MEGA_KICK, FISSURE
	; end
