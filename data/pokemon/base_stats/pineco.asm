	db PINECO ; 204

	db  50,  60,  90,  15,  25,  70 ; 310BST
	;   hp  atk  def  spd  sat  sdf

	db BUG, GRASS ; type
	db 190 ; catch rate
	db 60 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 20 ; step cycles to hatch
	db 5 ; unknown 2
IF DEF(_GOLD)
	INCBIN "gfx/pokemon/pineco/front_gold.dimensions"
ELIF DEF(_SILVER)
	INCBIN "gfx/pokemon/pineco/front_silver.dimensions"
ENDC
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, TAKE_DOWN, SOLARBEAM, POISONPOWDER, STUN_SPORE, SLEEP_POWDER, TOXIC, DOUBLE_TEAM, LEECH_LIFE, REST, SUBSTITUTE, SNORE, GIGA_DRAIN, SLEEP_TALK, RETURN, FRUSTRATION, SWEET_SCENT, IRON_TAIL, SUNNY_DAY, PSYCH_UP, CUT
	; end
