; Johto PokÃ©mon in water

JohtoWaterWildMons:

	def_water_wildmons RUINS_OF_ALPH_OUTSIDE
	db 2 percent ; encounter rate
	db 15, WOOPER
	db 20, QUAGSIRE
	db 15, QUAGSIRE
	end_water_wildmons

	def_water_wildmons UNION_CAVE_1F
	db 2 percent ; encounter rate
	db 7, WOOPER
	db 10, QUAGSIRE
	db 7, QUAGSIRE
	end_water_wildmons

	def_water_wildmons UNION_CAVE_B1F
	db 2 percent ; encounter rate
	db 8, WOOPER
	db 11, QUAGSIRE
	db 8, QUAGSIRE
	end_water_wildmons

	def_water_wildmons UNION_CAVE_B2F
	db 4 percent ; encounter rate
	db 8, TENTACOOL
	db 11, QUAGSIRE
	db 11, TENTACRUEL
	end_water_wildmons

	def_water_wildmons SLOWPOKE_WELL_B1F
	db 2 percent ; encounter rate
	db 9, SLOWPOKE
	db 10, SLOWPOKE
	db 7, SLOWPOKE
	end_water_wildmons

	def_water_wildmons SLOWPOKE_WELL_B2F
	IF DEF(_GOLD)
	db 4 percent ; encounter rate
	ELIF DEF(_SILVER)
	db 2 percent ; encounter rate
	ENDC
	db 15, SLOWPOKE
	db 20, SLOWPOKE
	db 20, SLOWBRO
	end_water_wildmons

	def_water_wildmons ILEX_FOREST
	db 2 percent ; encounter rate
	db 15, PSYDUCK
	db 10, PSYDUCK
	db 15, GOLDUCK
	end_water_wildmons

	def_water_wildmons MOUNT_MORTAR_1F_OUTSIDE
	db 4 percent ; encounter rate
	db 20, GOLDEEN
	db 15, GOLDEEN
	db 20, SEAKING
	end_water_wildmons

	def_water_wildmons MOUNT_MORTAR_2F_INSIDE
	db 2 percent ; encounter rate
	db 20, GOLDEEN
	db 25, GOLDEEN
	db 25, SEAKING
	end_water_wildmons

	def_water_wildmons MOUNT_MORTAR_B1F
	db 2 percent ; encounter rate
	db 20, GOLDEEN
	db 15, GOLDEEN
	db 20, SEAKING
	end_water_wildmons

	def_water_wildmons WHIRL_ISLAND_SW
	db 4 percent ; encounter rate
	db 20, TENTACOOL
	db 15, HORSEA
	db 20, TENTACRUEL
	end_water_wildmons

	def_water_wildmons WHIRL_ISLAND_B2F
	db 4 percent ; encounter rate
	db 15, HORSEA
	db 20, HORSEA
	db 20, TENTACRUEL
	end_water_wildmons

	def_water_wildmons WHIRL_ISLAND_LUGIA_CHAMBER
	db 4 percent ; encounter rate
	db 20, HORSEA
	db 20, TENTACRUEL
	db 20, SEADRA
	end_water_wildmons

	def_water_wildmons SILVER_CAVE_ROOM_2
	db 2 percent ; encounter rate
	db 35, SEAKING
	db 40, SEAKING
	db 35, GOLDEEN
	end_water_wildmons

	def_water_wildmons DARK_CAVE_VIOLET_ENTRANCE
	db 2 percent ; encounter rate
	db 15, MAGIKARP
	db 10, MAGIKARP
	db 5, MAGIKARP
	end_water_wildmons

	def_water_wildmons DARK_CAVE_BLACKTHORN_ENTRANCE
	db 2 percent ; encounter rate
	db 15, MAGIKARP
	db 10, MAGIKARP
	db 5, MAGIKARP
	end_water_wildmons

	def_water_wildmons DRAGONS_DEN_B1F
	db 4 percent ; encounter rate
	db 47, MAGIKARP
	db 43, MAGIKARP
	db 43, DRATINI
	end_water_wildmons

	def_water_wildmons ROUTE_30
	db 2 percent ; encounter rate
	db 4, POLIWAG
	db 2, POLIWAG
	db 4, POLIWHIRL
	end_water_wildmons

	def_water_wildmons ROUTE_31
	db 2 percent ; encounter rate
	db 4, POLIWAG
	db 2, POLIWAG
	db 4, POLIWHIRL
	end_water_wildmons

	def_water_wildmons ROUTE_32
	db 6 percent ; encounter rate
	db 7, TENTACOOL
	db 10, QUAGSIRE
	db 10, TENTACRUEL
	end_water_wildmons

	def_water_wildmons ROUTE_34
	db 6 percent ; encounter rate
	db 14, TENTACOOL
	db 11, TENTACOOL
	db 14, TENTACRUEL
	end_water_wildmons

	def_water_wildmons ROUTE_35
	db 4 percent ; encounter rate
	db 14, PSYDUCK
	db 11, PSYDUCK
	db 14, GOLDUCK
	end_water_wildmons

	def_water_wildmons ROUTE_40
	db 6 percent ; encounter rate
	db 27, TENTACOOL
	db 23, TENTACOOL
	db 27, TENTACRUEL
	end_water_wildmons

	def_water_wildmons ROUTE_41
	db 6 percent ; encounter rate
	IF DEF(_GOLD)
	db 28, TENTACOOL
	db 28, TENTACRUEL
	db 28, MANTINE
	ELIF DEF(_SILVER)
	db 28, TENTACOOL
	db 28, TENTACRUEL
	db 24, TENTACOOL
	ENDC
	end_water_wildmons

	def_water_wildmons ROUTE_42
	db 4 percent ; encounter rate
	db 34, GOLDEEN
	db 31, GOLDEEN
	db 34, SEAKING
	end_water_wildmons

	def_water_wildmons ROUTE_43
	db 2 percent ; encounter rate
	db 34, MAGIKARP
	db 33, MAGIKARP
	db 31, MAGIKARP
	end_water_wildmons

	def_water_wildmons ROUTE_44
	db 2 percent ; encounter rate
	db 44, POLIWAG
	db 41, POLIWAG
	db 44, POLIWHIRL
	end_water_wildmons

	def_water_wildmons ROUTE_45
	db 2 percent ; encounter rate
	db 44, MAGIKARP
	db 43, MAGIKARP
	db 41, MAGIKARP
	end_water_wildmons

	def_water_wildmons NEW_BARK_TOWN
	db 6 percent ; encounter rate
	db 20, TENTACOOL
	db 15, TENTACOOL
	db 20, TENTACRUEL
	end_water_wildmons

	def_water_wildmons CHERRYGROVE_CITY
	db 6 percent ; encounter rate
	db 20, TENTACOOL
	db 15, TENTACOOL
	db 20, TENTACRUEL
	end_water_wildmons

	def_water_wildmons VIOLET_CITY
	db 2 percent ; encounter rate
	db 20, POLIWAG
	db 15, POLIWAG
	db 20, POLIWHIRL
	end_water_wildmons

	def_water_wildmons CIANWOOD_CITY
	db 6 percent ; encounter rate
	db 20, TENTACOOL
	db 15, TENTACOOL
	db 20, TENTACRUEL
	end_water_wildmons

	def_water_wildmons OLIVINE_CITY
	db 6 percent ; encounter rate
	db 20, TENTACOOL
	db 15, TENTACOOL
	db 20, TENTACRUEL
	end_water_wildmons

	def_water_wildmons ECRUTEAK_CITY
	db 2 percent ; encounter rate
	db 20, POLIWAG
	db 15, POLIWAG
	db 20, POLIWHIRL
	end_water_wildmons

	def_water_wildmons LAKE_OF_RAGE
	IF DEF(_GOLD)
	db 4 percent ; encounter rate
	ELIF DEF(_SILVER)
	db 6 percent ; encounter rate
	ENDC
	db 34, MAGIKARP
	db 31, MAGIKARP
	db 34, GYARADOS
	end_water_wildmons

	def_water_wildmons BLACKTHORN_CITY
	db 4 percent ; encounter rate
	db 15, MAGIKARP
	db 10, MAGIKARP
	db 5, MAGIKARP
	end_water_wildmons

	def_water_wildmons SILVER_CAVE_OUTSIDE
	db 2 percent ; encounter rate
	db 35, POLIWHIRL
	db 40, POLIWHIRL
	db 35, POLIWAG
	end_water_wildmons

	def_water_wildmons OLIVINE_PORT
	db 2 percent ; encounter rate
	db 20, TENTACOOL
	db 15, TENTACOOL
	db 20, TENTACRUEL
	end_water_wildmons

	db -1 ; end
