	db LUGIA ; 249

	db 110,  85, 130, 105,  95, 155 ; 680BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, DARK ; type
	db 3 ; catch rate
	db 220 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_UNKNOWN ; gender ratio
	db 100 ; unknown 1
	db 120 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/lugia/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/lugia/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm WING_ATTACK, HEADBUTT, TAKE_DOWN, MIST, BLIZZARD, HYPER_BEAM, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, REST, SUBSTITUTE, NIGHTMARE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PURSUIT, RAIN_DANCE, PSYCH_UP, EXTREMESPEED, SURF, WHIRLPOOL, WATERFALL
	; end
