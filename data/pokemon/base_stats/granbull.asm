	db GRANBULL ; 210

	db  95, 115,  90,  40,  50,  85 ; 475BST
	;   hp  atk  def  spd  sat  sdf

	db DARK, FIGHTING ; type
	db 75 ; catch rate
	db 178 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F75 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/granbull/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/granbull/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_GROUND, EGG_FAIRY ; egg groups

	; tm/hm learnset
	tmhm MEGA_PUNCH, MEGA_KICK, JUMP_KICK, HEADBUTT, TAKE_DOWN, HYPER_BEAM, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, DYNAMICPUNCH, PURSUIT, CROSS_CHOP, PSYCH_UP, STRENGTH
	; end
