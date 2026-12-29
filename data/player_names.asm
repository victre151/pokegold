NameMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 10, TEXTBOX_Y - 1
	dw .Names
	db 1 ; default option

.Names:
	db STATICMENU_CURSOR | STATICMENU_PLACE_TITLE | STATICMENU_DISABLE_B ; flags
	db 5 ; items
	db "NEW NAME@"

PlayerNameArray:
IF DEF(_GOLD)
	db "GOLD@"
	db "CHRIS@"
	db "ETHAN@"
	db "JIMMY@"
ELIF DEF(_SILVER)
	db "CHRIS@"
	db "GOLD@"
	db "ETHAN@"
	db "JIMMY@"
ENDC
	db 2 ; title indent
	db "NAME@" ; title

KrisNameMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 10, TEXTBOX_Y - 1
	dw .Names
	db 1 ; default option

.Names:
	db STATICMENU_CURSOR | STATICMENU_PLACE_TITLE | STATICMENU_DISABLE_B ; flags
	db 5 ; items
	db "NEW NAME@"

KrisNameArray:
IF DEF(_GOLD)
	db "CRYSTAL@"
	db "KRIS@"
	db "LYRA@"
	db "MARINA@"
ELIF DEF(_SILVER)
	db "KRIS@"
	db "CRYSTAL@"
	db "LYRA@"
	db "MARINA@"
ENDC
	db 2 ; title indent
	db "NAME@" ; title

GoldRivalNameMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 10, TEXTBOX_Y - 1
	dw .Names
	db 1 ; default option

.Names:
	db STATICMENU_CURSOR | STATICMENU_PLACE_TITLE | STATICMENU_DISABLE_B ; flags
	db 5 ; items
	db "NEW NAME@"

GoldRivalNameArray:
IF DEF(_GOLD)
	db "GOLD@"
	db "CHRIS@"
	db "ETHAN@"
	db "JIMMY@"
ELIF DEF(_SILVER)
	db "CHRIS@"
	db "GOLD@"
	db "ETHAN@"
	db "JIMMY@"
ENDC
	db 2 ; title indent
	db "NAME@" ; title

CrystalRivalNameMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 10, TEXTBOX_Y - 1
	dw .Names
	db 1 ; default option

.Names:
	db STATICMENU_CURSOR | STATICMENU_PLACE_TITLE | STATICMENU_DISABLE_B ; flags
	db 5 ; items
	db "NEW NAME@"

CrystalRivalNameArray:
	IF DEF(_GOLD)
	db "CRYSTAL@"
	db "KRIS@"
	db "LYRA@"
	db "MARINA@"
ELIF DEF(_SILVER)
	db "KRIS@"
	db "CRYSTAL@"
	db "LYRA@"
	db "MARINA@"
ENDC
	db 2 ; title indent
	db "NAME@" ; title
