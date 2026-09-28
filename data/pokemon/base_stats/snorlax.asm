	db SNORLAX ; 143

	db 115, 105, 100,  35,  65,  60 ; 480BST
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, NORMAL ; type
	db 25 ; catch rate
	db 154 ; base exp
	db LEFTOVERS, LEFTOVERS ; items
	db GENDER_F12_5 ; gender ratio
	db 100 ; unknown 1
	db 40 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/snorlax/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/snorlax/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_MONSTER, EGG_MONSTER ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, HORN_DRILL, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, EARTHQUAKE, TOXIC, DOUBLE_TEAM, SKULL_BASH, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, STRENGTH, MEGA_PUNCH, MEGA_KICK, FISSURE
	; end
