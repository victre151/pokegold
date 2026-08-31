	db CLEFFA ; 173

	db  35,  50,  45,  30,  60,  40 ; 260BST
	;   hp  atk  def  spd  sat  sdf

	db PSYCHIC_TYPE, PSYCHIC_TYPE ; type
	db 150 ; catch rate
	db 37 ; base exp
	db MYSTERYBERRY, MOON_STONE ; items
	db GENDER_F75 ; gender ratio
	db 100 ; unknown 1
	db 10 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/cleffa/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/cleffa/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, DISABLE, TOXIC, PSYCHIC_M, DOUBLE_TEAM, DREAM_EATER, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PSYCH_UP, FLASH
	; end
