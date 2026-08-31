	db MURKROW ; 198

	db  85,  75,  90,  70,  45,  65 ; 430BST
	;   hp  atk  def  spd  sat  sdf

	db DARK, FLYING ; type
	db 30 ; catch rate
	db 107 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/murkrow/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/murkrow/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	; tm/hm learnset
	tmhm WING_ATTACK, TAKE_DOWN, TOXIC, NIGHT_SHADE, DOUBLE_TEAM, REST, SUBSTITUTE, NIGHTMARE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PURSUIT, PSYCH_UP, EXTREMESPEED, FLY
	; end
