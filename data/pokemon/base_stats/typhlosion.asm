	db TYPHLOSION ; 157

	db  95,  90,  80,  60, 110,  85 ; 520BST
	;   hp  atk  def  spd  sat  sdf

	db FIRE, DARK ; type
	db 45 ; catch rate
	db 209 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F12_5 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/typhlosion/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/typhlosion/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm FIRE_PUNCH, HEADBUTT, TAKE_DOWN, HYPER_BEAM, EARTHQUAKE, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PURSUIT, SUNNY_DAY, PSYCH_UP, EXTREMESPEED
	; end
