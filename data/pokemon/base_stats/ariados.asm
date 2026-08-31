	db ARIADOS ; 168

	db  90, 105,  65,  80,  60,  75 ; 475BST
	;   hp  atk  def  spd  sat  sdf

	db BUG, DARK ; type
	db 90 ; catch rate
	db 134 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 15 ; step cycles to hatch
	db 5 ; unknown 2
	INCBIN "gfx/pokemon/ariados/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	; tm/hm learnset
	tmhm TAKE_DOWN, HYPER_BEAM, TOXIC, PSYCHIC_M, NIGHT_SHADE, DOUBLE_TEAM, LEECH_LIFE, REST, SUBSTITUTE, SNORE, SLEEP_TALK, RETURN, FRUSTRATION, PURSUIT, PSYCH_UP
	; end
