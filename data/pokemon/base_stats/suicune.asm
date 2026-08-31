	db SUICUNE ; 245

	db 105,  95, 130,  80, 100, 110 ; 620BST
	;   hp  atk  def  spd  sat  sdf

	db WATER, STEEL ; type
	db 3 ; catch rate
	db 215 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_UNKNOWN ; gender ratio
	db 100 ; unknown 1
	db 80 ; step cycles to hatch
	db 5 ; unknown 2
	INCBIN "gfx/pokemon/suicune/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, MIST, BLIZZARD, HYPER_BEAM, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SANDSTORM, SLEEP_TALK, RETURN, FRUSTRATION, IRON_TAIL, RAIN_DANCE, PSYCH_UP, EXTREMESPEED, CUT, SURF, WHIRLPOOL, WATERFALL
	; end
