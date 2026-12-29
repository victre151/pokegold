BugContestantPointers:
	table_width 2
	dw BugContestant_BugCatcherDon ; this reverts back to the player
	dw BugContestant_BugCatcherDon
	dw BugContestant_BugCatcherEd
	dw BugContestant_CooltrainerMNick
	dw BugContestant_PokefanMWilliam
	dw BugContestant_BugCatcherBenny
	dw BugContestant_CamperBarry
	dw BugContestant_PicnickerCindy
	dw BugContestant_BugCatcherJosh
	dw BugContestant_YoungsterSamuel
	dw BugContestant_SchoolboyKipp
	assert_table_length NUM_BUG_CONTESTANTS + 1

; contestant format:
;   db class, id
;   dbw 1st-place mon, score
;   dbw 2nd-place mon, score
;   dbw 3rd-place mon, score

BugContestant_BugCatcherDon:
	db BUG_CATCHER, DON
	dbw LEDIAN,     365
	dbw LEDYBA,     343
	dbw PARAS,      350

BugContestant_BugCatcherEd:
	db BUG_CATCHER, ED
	dbw BUTTERFREE, 315
	dbw BEEDRILL,   302
	dbw PARAS,      355

BugContestant_CooltrainerMNick:
	db COOLTRAINERM, NICK
	dbw SCYTHER,    410
	dbw BUTTERFREE, 328
	dbw YANMA,      475

BugContestant_PokefanMWilliam:
	db POKEFANM, WILLIAM
	dbw PINSIR,     410
	dbw BUTTERFREE, 310
	dbw SHUCKLE,    480

BugContestant_BugCatcherBenny:
	db BUG_CATCHER, BENNY
	dbw BUTTERFREE, 308
	dbw LEDYBA,     360
	dbw PARAS,      354

BugContestant_CamperBarry:
	db CAMPER, BARRY
	dbw PINSIR,     422
	dbw PINECO,     396
	dbw LEDIAN,     365

BugContestant_PicnickerCindy:
	db PICNICKER, CINDY
	dbw BUTTERFREE, 320
	dbw BEEDRILL,   323
	dbw PARAS,      344

BugContestant_BugCatcherJosh:
	db BUG_CATCHER, JOSH
	dbw SCYTHER,    400
	dbw BUTTERFREE, 305
	dbw PINECO,     405

BugContestant_YoungsterSamuel:
	db YOUNGSTER, SAMUEL
	dbw BEEDRILL,   312
	dbw PINSIR,     398
	dbw LEDYBA,     350

BugContestant_SchoolboyKipp:
	db SCHOOLBOY, KIPP
	dbw HERACROSS,  420
	dbw PARAS,      364
	dbw LEDYBA,     343
