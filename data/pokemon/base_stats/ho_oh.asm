	db HO_OH ; 250

	db 115, 105,  90,  85, 155, 130 ; 680BST
	;   hp  atk  def  spd  sat  sdf

	db FIRE, PSYCHIC_TYPE ; type
	db 3 ; catch rate
	db 220 ; base exp
	db SACRED_ASH, SACRED_ASH ; items
	db GENDER_UNKNOWN ; gender ratio
	db 100 ; unknown 1
	db 120 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/ho_oh/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/ho_oh/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm WING_ATTACK, HEADBUTT, TAKE_DOWN, DISABLE, HYPER_BEAM, SOLARBEAM, EARTHQUAKE, TOXIC, PSYCHIC_M, DOUBLE_TEAM, DREAM_EATER, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, SUNNY_DAY, PSYCH_UP, EXTREMESPEED, FLASH
	; end
