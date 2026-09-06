DEF time_group EQUS "0," ; use the nth TimeFishGroups entry

MACRO fishgroup
; chance, old rod, good rod, super rod
	db \1
	dw \2, \3, \4
ENDM

FishGroups:
; entries correspond to FISHGROUP_* constants
	table_width FISHGROUP_DATA_LENGTH
	fishgroup 50 percent + 1, .Shore_Old,            .Shore_Good,            .Shore_Super
	fishgroup 50 percent + 1, .Ocean_Old,            .Ocean_Good,            .Ocean_Super
	fishgroup 50 percent + 1, .Lake_Old,             .Lake_Good,             .Lake_Super
	fishgroup 50 percent + 1, .Pond_Old,             .Pond_Good,             .Pond_Super
	fishgroup 50 percent + 1, .Dratini_Old,          .Dratini_Good,          .Dratini_Super
	fishgroup 50 percent + 1, .Qwilfish_Swarm_Old,   .Qwilfish_Swarm_Good,   .Qwilfish_Swarm_Super
	fishgroup 50 percent + 1, .Remoraid_Swarm_Old,   .Remoraid_Swarm_Good,   .Remoraid_Swarm_Super
	fishgroup 50 percent + 1, .Gyarados_Old,         .Gyarados_Good,         .Gyarados_Super
	fishgroup 50 percent + 1, .Dratini_2_Old,        .Dratini_2_Good,        .Dratini_2_Super
	fishgroup 50 percent + 1, .WhirlIslands_Old,     .WhirlIslands_Good,     .WhirlIslands_Super
	fishgroup 50 percent + 1, .Qwilfish_Old,         .Qwilfish_Good,         .Qwilfish_Super
	fishgroup 50 percent + 1, .Remoraid_Old,         .Remoraid_Good,         .Remoraid_Super
	fishgroup 50 percent + 1, .Qwilfish_NoSwarm_Old, .Qwilfish_NoSwarm_Good, .Qwilfish_NoSwarm_Super
	assert_table_length NUM_FISHGROUPS

.Shore_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     KRABBY,     9
.Shore_Good:
	db  35 percent,     GYARADOS,   35
	db  70 percent,     KINGLER,    36
	db  90 percent + 1, KINGLER,    34
	db 100 percent,     OMANYTE,    36
.Shore_Super:
	db  40 percent,     KRABBY,     40
	db  70 percent,     time_group 1
	db  90 percent + 1, KRABBY,     40
	db 100 percent,     KINGLER,    40

.Ocean_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     TENTACOOL,  9
.Ocean_Good:
	db  35 percent,     GYARADOS,   35
	db  70 percent,     TENTACOOL,  36
	db  90 percent + 1, LANTURN,    34
	db 100 percent,     KABUTO,     36
.Ocean_Super:
	db  40 percent,     CHINCHOU,   40
	db  70 percent,     time_group 3
	db  90 percent + 1, TENTACRUEL, 40
	db 100 percent,     LANTURN,    40

.Lake_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     GOLDEEN,    9
.Lake_Good:
	db  35 percent,     MAGIKARP,   35
	db  70 percent,     GOLDEEN,    36
	db  90 percent + 1, GOLDEEN,    34
	db 100 percent,     time_group 4
.Lake_Super:
	db  40 percent,     GOLDEEN,    40
	db  70 percent,     time_group 5
	db  90 percent + 1, MAGIKARP,   40
	db 100 percent,     SEAKING,    40

.Pond_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     POLIWAG,    9
.Pond_Good:
	db  35 percent,     MAGIKARP,   35
	db  70 percent,     POLIWAG,    36
	db  90 percent + 1, POLIWAG,    34
	db 100 percent,     time_group 6
.Pond_Super:
	db  40 percent,     POLIWAG,    40
	db  70 percent,     time_group 7
	db  90 percent + 1, MAGIKARP,   40
	db 100 percent,     POLIWAG,    40

.Dratini_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     MAGIKARP,   9
.Dratini_Good:
	db  35 percent,     MAGIKARP,   35
	db  70 percent,     MAGIKARP,   36
	db  90 percent + 1, MAGIKARP,   34
	db 100 percent,     time_group 8
.Dratini_Super:
	db  40 percent,     MAGIKARP,   40
	db  70 percent,     time_group 9
	db  90 percent + 1, MAGIKARP,   40
	db 100 percent,     DRAGONAIR,  40

.Qwilfish_Swarm_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     QWILFISH,   9
.Qwilfish_Swarm_Good:
	db  35 percent,     MAGIKARP,   35
	db  70 percent,     QWILFISH,   36
	db  90 percent + 1, QWILFISH,   34
	db 100 percent,     time_group 10
.Qwilfish_Swarm_Super:
	db  40 percent,     QWILFISH,   40
	db  70 percent,     time_group 11
	db  90 percent + 1, QWILFISH,   40
	db 100 percent,     QWILFISH,   40

.Remoraid_Swarm_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     REMORAID,   9
.Remoraid_Swarm_Good:
	db  35 percent,     MAGIKARP,   35
	db  70 percent,     REMORAID,   36
	db  90 percent + 1, REMORAID,   34
	db 100 percent,     time_group 12
.Remoraid_Swarm_Super:
	db  40 percent,     REMORAID,   40
	db  70 percent,     time_group 13
	db  90 percent + 1, REMORAID,   40
	db 100 percent,     REMORAID,   40

.Gyarados_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     MAGIKARP,   9
.Gyarados_Good:
	db  35 percent,     MAGIKARP,   35
	db  70 percent,     MAGIKARP,   36
	db  90 percent + 1, MAGIKARP,   34
	db 100 percent,     time_group 14
.Gyarados_Super:
	db  40 percent,     MAGIKARP,   40
	db  70 percent,     time_group 15
	db  90 percent + 1, MAGIKARP,   40
	db 100 percent,     MAGIKARP,   40

.Dratini_2_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     MAGIKARP,   9
.Dratini_2_Good:
	db  35 percent,     MAGIKARP,   35
	db  70 percent,     MAGIKARP,   36
	db  90 percent + 1, MAGIKARP,   34
	db 100 percent,     time_group 16
.Dratini_2_Super:
	db  40 percent,     MAGIKARP,   10
	db  70 percent,     time_group 17
	db  90 percent + 1, MAGIKARP,   10
	db 100 percent,     DRAGONAIR,  10

.WhirlIslands_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     KRABBY,     9
.WhirlIslands_Good:
	db  35 percent,     GYARADOS,   35
	db  70 percent,     SEADRA,     36
	db  90 percent + 1, HORSEA,     34
	db 100 percent,     QWILFISH,   36
.WhirlIslands_Super:
	db  40 percent,     QWILFISH,   40
	db  70 percent,     time_group 19
	db  90 percent + 1, OMASTAR,    42
	db 100 percent,     KABUTOPS,   42

.Qwilfish_NoSwarm_Old:
.Qwilfish_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     TENTACOOL,  9
.Qwilfish_NoSwarm_Good:
.Qwilfish_Good:
	db  35 percent,     MAGIKARP,   35
	db  70 percent,     TENTACOOL,  36
	db  90 percent + 1, TENTACOOL,  34
	db 100 percent,     time_group 20
.Qwilfish_NoSwarm_Super:
.Qwilfish_Super:
	db  40 percent,     TENTACOOL,  40
	db  70 percent,     time_group 21
	db  90 percent + 1, MAGIKARP,   40
	db 100 percent,     QWILFISH,   40

.Remoraid_Old:
	db  70 percent + 1, MAGIKARP,   8
	db  85 percent + 1, MAGIKARP,   7
	db 100 percent,     POLIWAG,    9
.Remoraid_Good:
	db  35 percent,     MAGIKARP,   35
	db  70 percent,     POLIWAG,    36
	db  90 percent + 1, POLIWAG,    34
	db 100 percent,     time_group 6
.Remoraid_Super:
	db  40 percent,     POLIWAG,    40
	db  70 percent,     time_group 7
	db  90 percent + 1, MAGIKARP,   40
	db 100 percent,     REMORAID,   40

TimeFishGroups:
	;  day              nite
	db CORSOLA,    20,  STARYU,     20 ; 0
	db CORSOLA,    40,  STARYU,     40 ; 1
	db SHELLDER,   20,  SHELLDER,   20 ; 2
	db SHELLDER,   40,  SHELLDER,   40 ; 3
	db SEAKING,    36,  SEAKING,    36 ; 4
	db GOLDEEN,    40,  GOLDEEN,    40 ; 5
	db POLIWHIRL,  36,  POLIWHIRL,  36 ; 6
	db POLIWAG,    40,  POLIWAG,    40 ; 7
	db DRAGONAIR,  36,  DRAGONAIR,  36 ; 8
	db DRAGONAIR,  36,  DRAGONAIR,  36 ; 9
	db QWILFISH,   36,  QWILFISH,   36 ; 10
	db QWILFISH,   40,  QWILFISH,   40 ; 11
	db OCTILLERY,  36,  OCTILLERY,  36 ; 12
	db REMORAID,   40,  REMORAID,   40 ; 13
	db GYARADOS,   20,  GYARADOS,   20 ; 14
	db GYARADOS,   36,  GYARADOS,   36 ; 15
	db DRATINI,    10,  DRATINI,    10 ; 16
	db DRATINI,    10,  DRATINI,    10 ; 17
	db HORSEA,     25,  HORSEA,     25 ; 18
	db OMASTAR,    41,  KABUTOPS,   42 ; 19
	db TENTACRUEL, 36,  TENTACRUEL, 36 ; 20
	db TENTACOOL,  40,  TENTACOOL,  40 ; 21
