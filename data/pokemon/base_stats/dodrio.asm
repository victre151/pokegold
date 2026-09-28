	db DODRIO ; 085

	db  65, 110,  75, 100,  55,  70 ; 475BST
	;   hp  atk  def  spd  sat  sdf

	db GROUND, FLYING ; type
	db 45 ; catch rate
	db 158 ; base exp
	db NO_ITEM, SHARP_BEAK ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/dodrio/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/dodrio/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	; tm/hm learnset
	tmhm SONICBOOM, JUMP_KICK, TAKE_DOWN, HYPER_BEAM, EARTHQUAKE, TOXIC, DOUBLE_TEAM, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, EXTREMESPEED, FLY, MEGA_KICK, DOUBLE_EDGE, FISSURE, SKULL_BASH
	; end
