TreeMons:
; entries correspond to TREEMON_SET_* constants
	table_width 2
	dw TreeMonSet_None
	dw TreeMonSet_Forest
	dw TreeMonSet_Canyon
	dw TreeMonSet_Rock
	dw TreeMonSet_Route33
	dw TreeMonSet_LateForest
	dw TreeMonSet_Unused
	dw TreeMonSet_City
	assert_table_length NUM_TREEMON_SETS

; Two tables each (common, rare).
; Structure:
;	db  %, species, level

TreeMonSet_None:
TreeMonSet_Unused:
TreeMonSet_City:
; common
	db 50, VENONAT,    15
	db 30, VENONAT,    15
	db 10, ABRA,       15
	db  5, ABRA,       15
	db  5, VENONAT,    15
	db -1
; rare
	db 50, VENONAT,    15
	db 30, MAGNEMITE,  15
	db 10, ABRA,       15
	db  5, ABRA,       15
	db  5, VENONAT,    15
	db -1

TreeMonSet_Forest:

IF DEF(_GOLD)
; common
	db 50, CATERPIE,   10
	db 15, CATERPIE,   10
	db 15, METAPOD,    10
	db 10, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db  5, BUTTERFREE, 10
	db -1
; rare
	db 50, CATERPIE,   10
	db 15, PINECO,     10
	db 15, PINECO,     10
	db 10, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db  5, BUTTERFREE, 10
	db -1

ELIF DEF(_SILVER)
; common
	db 50, WEEDLE,     10
	db 15, WEEDLE,     10
	db 15, KAKUNA,     10
	db 10, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db  5, BEEDRILL,   10
	db -1
; rare
	db 50, WEEDLE,     10
	db 15, PINECO,     10
	db 15, PINECO,     10
	db 10, EXEGGCUTE,  10
	db  5, EXEGGCUTE,  10
	db  5, BEEDRILL,   10
	db -1
ENDC

TreeMonSet_Canyon:
; common
	db 50, SPEAROW,    10
	db 15, SPEAROW,    10
	db 15, SPEAROW,    10
	db 10, AIPOM,      10
	db  5, AIPOM,      10
	db  5, AIPOM,      10
	db -1
; rare
	db 50, SPEAROW,    10
	db 15, HERACROSS,  10
	db 15, HERACROSS,  10
	db 10, AIPOM,      10
	db  5, AIPOM,      10
	db  5, AIPOM,      10
	db -1

TreeMonSet_Rock:
	db 90, KRABBY,     15
	db 10, SHUCKLE,    15
	db -1

TreeMonSet_Route33:
	db 50, SPEAROW,    7
	db 30, AIPOM,      8
	db 10, METAPOD,    9
	db  5, KAKUNA,     9
	db  5, HERACROSS,  9
	db -1
	db 50, SPEAROW,    7
	db 15, AIPOM,      8
	db 15, HERACROSS,  9
	db 10, METAPOD,    9
	db 10, KAKUNA,     9
	db -1

TreeMonSet_LateForest:
	db 50, BUTTERFREE, 46
	db 30, BEEDRILL,   46
	db 10, EXEGGUTOR,  46
	db  5, FORRETRESS, 47
	db  5, HERACROSS,  47
	db -1
	db 50, BUTTERFREE, 46
	db 15, BEEDRILL,   46
	db 15, EXEGGUTOR,  46
	db 10, FORRETRESS, 47
	db 10, HERACROSS,  47
	db -1
