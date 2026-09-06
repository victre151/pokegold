SECTION "Evolutions and Attacks", ROMX

; Evos+attacks data structure:
; - Evolution methods:
;    * db EVOLVE_LEVEL, level, species
;    * db EVOLVE_ITEM, used item, species
;    * db EVOLVE_TRADE, held item (or -1 for none), species
;    * db EVOLVE_HAPPINESS, TR_* constant (ANYTIME, MORNDAY, NITE), species
;    * db EVOLVE_STAT, level, ATK_*_DEF or ATK_*_SAT constant, species
;    * db EVOLVE_GENDER, level, EVO_MALE or EVO_FEMALE, species
; - db 0 ; no more evolutions
; - Learnset (in increasing level order):
;    * db level, move
; - db 0 ; no more level-up moves

INCLUDE "data/pokemon/evos_attacks_pointers.asm"

BulbasaurEvosAttacks:
	db EVOLVE_LEVEL, 14, IVYSAUR
	db 0 ; no more evolutions
	db 1, VINE_WHIP
	db 1, TACKLE
	db 1, POISON_STING
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, ABSORB
	db 9, SMOG
	db 11, MUD_SLAP
	db 13, GROWTH
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, MEGA_DRAIN
	db 25, ACID
	db 27, DIG
	db 29, TAKE_DOWN
	db 31, CRUNCH
	db 33, SLASH
	db 35, SCREECH
	db 37, RAZOR_LEAF
	db 39, SLUDGE
	db 41, EARTHQUAKE
	db 43, BODY_SLAM
	db 45, ACID_ARMOR
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

IvysaurEvosAttacks:
	db EVOLVE_LEVEL, 34, VENUSAUR
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, ABSORB
	db 9, SMOG
	db 11, MUD_SLAP
	db 13, GROWTH
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, MEGA_DRAIN
	db 25, ACID
	db 27, DIG
	db 29, TAKE_DOWN
	db 31, CRUNCH
	db 33, SLASH
	db 35, SCREECH
	db 37, RAZOR_LEAF
	db 39, SLUDGE
	db 41, EARTHQUAKE
	db 43, BODY_SLAM
	db 45, ACID_ARMOR
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

VenusaurEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, ABSORB
	db 9, SMOG
	db 11, MUD_SLAP
	db 13, GROWTH
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, MEGA_DRAIN
	db 25, ACID
	db 27, DIG
	db 29, TAKE_DOWN
	db 31, CRUNCH
	db 33, SLASH
	db 35, SCREECH
	db 37, RAZOR_LEAF
	db 39, SLUDGE
	db 41, EARTHQUAKE
	db 43, NIGHT_SHADE
	db 45, BODY_SLAM
	db 47, ACID_ARMOR
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

CharmanderEvosAttacks:
	db EVOLVE_LEVEL, 18, CHARMELEON
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, FIRE_SPIN
	db 1, DRAGONBREATH
	db 3, GROWL
	db 5, LEER
	db 7, EMBER
	db 9, TWISTER
	db 11, COMET_PUNCH
	db 13, SMOKESCREEN
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, FIRE_PUNCH
	db 25, SLAM
	db 27, VITAL_THROW
	db 29, TAKE_DOWN
	db 31, CRUNCH
	db 33, SLASH
	db 35, SCREECH
	db 37, FLAMETHROWER
	db 39, DRAGON_RAGE
	db 41, DIZZY_PUNCH
	db 43, BODY_SLAM
	db 45, SWORDS_DANCE
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

CharmeleonEvosAttacks:
	db EVOLVE_LEVEL, 38, CHARIZARD
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, EMBER
	db 9, TWISTER
	db 11, COMET_PUNCH
	db 13, SMOKESCREEN
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, FIRE_PUNCH
	db 25, SLAM
	db 27, VITAL_THROW
	db 29, TAKE_DOWN
	db 31, CRUNCH
	db 33, SLASH
	db 35, SCREECH
	db 37, FLAMETHROWER
	db 39, DRAGON_RAGE
	db 41, DIZZY_PUNCH
	db 43, BODY_SLAM
	db 45, SWORDS_DANCE
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

CharizardEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, EMBER
	db 9, TWISTER
	db 11, COMET_PUNCH
	db 13, SMOKESCREEN
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, FIRE_PUNCH
	db 25, SLAM
	db 27, VITAL_THROW
	db 29, TAKE_DOWN
	db 31, CRUNCH
	db 33, SLASH
	db 35, SCREECH
	db 37, FLAMETHROWER
	db 39, DRAGON_RAGE
	db 41, DIZZY_PUNCH
	db 43, DRILL_PECK
	db 45, BODY_SLAM
	db 47, SWORDS_DANCE
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

SquirtleEvosAttacks:
	db EVOLVE_LEVEL, 16, WARTORTLE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, BUBBLE
	db 1, SAND_ATTACK
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, WATER_GUN
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, WITHDRAW
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, BUBBLEBEAM
	db 25, DIG
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, CRUNCH
	db 33, SLASH
	db 35, SCREECH
	db 37, WATERFALL
	db 39, EARTHQUAKE
	db 41, ANCIENTPOWER
	db 43, BODY_SLAM
	db 45, AMNESIA
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

WartortleEvosAttacks:
	db EVOLVE_LEVEL, 36, BLASTOISE
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, WATER_GUN
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, WITHDRAW
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, BUBBLEBEAM
	db 25, DIG
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, CRUNCH
	db 33, SLASH
	db 35, SCREECH
	db 37, WATERFALL
	db 39, EARTHQUAKE
	db 41, ANCIENTPOWER
	db 43, BODY_SLAM
	db 45, AMNESIA
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

BlastoiseEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, WATER_GUN
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, WITHDRAW
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, BUBBLEBEAM
	db 25, DIG
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, CRUNCH
	db 33, SLASH
	db 35, SCREECH
	db 37, WATERFALL
	db 39, EARTHQUAKE
	db 41, ANCIENTPOWER
	db 43, IRON_TAIL
	db 45, BODY_SLAM
	db 47, AMNESIA
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

CaterpieEvosAttacks:
	db EVOLVE_LEVEL, 7, METAPOD
	db 0 ; no more evolutions
	db 1, STRING_SHOT
	db 1, TACKLE
	db 1, FURY_CUTTER
	db 3, TAIL_WHIP
	db 5, PIN_MISSILE
	db 9, FOCUS_ENERGY
	db 15, ABSORB
	db 17, RECOVER
	db 19, SWIFT
	db 21, LEECH_LIFE
	db 27, MEGA_DRAIN
	db 31, TAKE_DOWN
	db 35, SCREECH
	db 37, TWINEEDLE
	db 43, GIGA_DRAIN
	db 45, BODY_SLAM
	db 47, AMNESIA
	db 50, THRASH
	db 0 ; no more level-up moves

MetapodEvosAttacks:
	db EVOLVE_LEVEL, 10, BUTTERFREE
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, PIN_MISSILE
	db 7, HARDEN
	db 9, FOCUS_ENERGY
	db 15, ABSORB
	db 17, RECOVER
	db 19, SWIFT
	db 21, LEECH_LIFE
	db 27, MEGA_DRAIN
	db 31, TAKE_DOWN
	db 35, SCREECH
	db 37, TWINEEDLE
	db 43, GIGA_DRAIN
	db 45, BODY_SLAM
	db 47, AMNESIA
	db 50, THRASH
	db 0 ; no more level-up moves

ButterfreeEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, PIN_MISSILE
	db 11, CONFUSION
	db 13, GUST
	db 15, ABSORB
	db 17, RECOVER
	db 19, SWIFT
	db 21, LEECH_LIFE
	db 23, PSYBEAM
	db 25, WING_ATTACK
	db 27, MEGA_DRAIN
	db 29, ATTRACT
	db 31, TAKE_DOWN
	db 33, AGILITY
	db 35, SCREECH
	db 37, TWINEEDLE
	db 39, PSYCHIC_M
	db 41, DRILL_PECK
	db 43, GIGA_DRAIN
	db 45, BODY_SLAM
	db 47, AMNESIA
	db 50, THRASH
	db 0 ; no more level-up moves

WeedleEvosAttacks:
	db EVOLVE_LEVEL, 7, KAKUNA
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, STRING_SHOT
	db 1, FURY_CUTTER
	db 1, POISON_STING
	db 3, LEER
	db 5, PIN_MISSILE
	db 9, SMOG
	db 11, ABSORB
	db 13, HORN_ATTACK
	db 15, FOCUS_ENERGY
	db 17, FURY_ATTACK
	db 19, RAGE
	db 21, POISON_GAS
	db 23, LEECH_LIFE
	db 25, ACID
	db 27, MEGA_DRAIN
	db 29, HEADBUTT
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, TWINEEDLE
	db 37, SLUDGE
	db 39, GIGA_DRAIN
	db 41, BODY_SLAM
	db 43, SWORDS_DANCE
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

KakunaEvosAttacks:
	db EVOLVE_LEVEL, 10, BEEDRILL
	db 0 ; no more evolutions
	db 3, LEER
	db 5, PIN_MISSILE
	db 7, HARDEN
	db 9, SMOG
	db 11, ABSORB
	db 13, HORN_ATTACK
	db 15, FOCUS_ENERGY
	db 17, FURY_ATTACK
	db 19, RAGE
	db 21, POISON_GAS
	db 23, LEECH_LIFE
	db 25, ACID
	db 27, MEGA_DRAIN
	db 29, HEADBUTT
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, TWINEEDLE
	db 37, SLUDGE
	db 39, GIGA_DRAIN
	db 41, BODY_SLAM
	db 43, SWORDS_DANCE
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

BeedrillEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, PIN_MISSILE
	db 9, SMOG
	db 11, GUST
	db 13, ABSORB
	db 15, SONICBOOM
	db 17, HORN_ATTACK
	db 19, FURY_ATTACK
	db 21, RAGE
	db 23, POISON_GAS
	db 25, LEECH_LIFE
	db 27, ACID
	db 29, WING_ATTACK
	db 31, MEGA_DRAIN
	db 33, AGILITY
	db 35, TWINEEDLE
	db 37, SLUDGE
	db 39, DRILL_PECK
	db 41, GIGA_DRAIN
	db 43, BODY_SLAM
	db 45, SWORDS_DANCE
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

PidgeyEvosAttacks:
	db EVOLVE_LEVEL, 18, PIDGEOTTO
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, SAND_ATTACK
	db 1, PECK
	db 3, GROWL
	db 5, LEER
	db 7, GUST
	db 9, QUICK_ATTACK
	db 11, SONICBOOM
	db 13, MUD_SLAP
	db 15, TWISTER
	db 17, FOCUS_ENERGY
	db 19, FURY_SWIPES
	db 21, FURY_ATTACK
	db 23, WING_ATTACK
	db 25, SWIFT
	db 27, STEEL_WING
	db 29, SLASH
	db 31, TAKE_DOWN
	db 33, AGILITY
	db 35, SCREECH
	db 37, DRILL_PECK
	db 39, BODY_SLAM
	db 41, SWORDS_DANCE
	db 50, SKY_ATTACK
	db 0 ; no more level-up moves

PidgeottoEvosAttacks:
	db EVOLVE_LEVEL, 38, PIDGEOT
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, GUST
	db 9, QUICK_ATTACK
	db 11, SONICBOOM
	db 13, MUD_SLAP
	db 15, TWISTER
	db 17, FOCUS_ENERGY
	db 19, FURY_SWIPES
	db 21, FURY_ATTACK
	db 23, WING_ATTACK
	db 25, SWIFT
	db 27, STEEL_WING
	db 29, SLASH
	db 31, TAKE_DOWN
	db 33, AGILITY
	db 35, SCREECH
	db 37, DRILL_PECK
	db 39, BODY_SLAM
	db 41, SWORDS_DANCE
	db 50, SKY_ATTACK
	db 0 ; no more level-up moves

PidgeotEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, GUST
	db 9, QUICK_ATTACK
	db 11, SONICBOOM
	db 13, MUD_SLAP
	db 15, TWISTER
	db 17, FOCUS_ENERGY
	db 19, FURY_SWIPES
	db 21, FURY_ATTACK
	db 23, WING_ATTACK
	db 25, SWIFT
	db 27, STEEL_WING
	db 29, SLASH
	db 31, TAKE_DOWN
	db 33, AGILITY
	db 35, SCREECH
	db 37, DRILL_PECK
	db 39, BODY_SLAM
	db 41, SWORDS_DANCE
	db 50, SKY_ATTACK
	db 0 ; no more level-up moves

RattataEvosAttacks:
	db EVOLVE_LEVEL, 20, RATICATE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SCRATCH
	db 1, SAND_ATTACK
	db 3, GROWL
	db 5, LEER
	db 7, QUICK_ATTACK
	db 9, POUND
	db 11, BITE
	db 13, FOCUS_ENERGY
	db 15, RAGE
	db 17, DIG
	db 19, CRUNCH
	db 21, SCARY_FACE
	db 23, FURY_SWIPES
	db 25, SWIFT
	db 27, SUPER_FANG
	db 29, HEADBUTT
	db 31, STOMP
	db 33, TAKE_DOWN
	db 35, SLASH
	db 37, SCREECH
	db 39, HYPER_FANG
	db 41, FAINT_ATTACK
	db 43, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

RaticateEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, QUICK_ATTACK
	db 9, POUND
	db 11, BITE
	db 13, FOCUS_ENERGY
	db 15, RAGE
	db 17, DIG
	db 19, CRUNCH
	db 21, SCARY_FACE
	db 23, FURY_SWIPES
	db 25, SWIFT
	db 27, SHARPEN
	db 29, SUPER_FANG
	db 31, HEADBUTT
	db 33, STOMP
	db 35, TAKE_DOWN
	db 37, SLASH
	db 39, SCREECH
	db 41, HYPER_FANG
	db 43, FAINT_ATTACK
	db 45, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

SpearowEvosAttacks:
	db EVOLVE_LEVEL, 20, FEAROW
	db 0 ; no more evolutions
	db 1, SAND_ATTACK
	db 1, SCRATCH
	db 1, PECK
	db 3, GROWL
	db 5, LEER
	db 7, GUST
	db 9, QUICK_ATTACK
	db 11, SONICBOOM
	db 13, MUD_SLAP
	db 15, TWISTER
	db 17, FOCUS_ENERGY
	db 19, FURY_SWIPES
	db 21, FURY_ATTACK
	db 23, WING_ATTACK
	db 25, SWIFT
	db 27, STEEL_WING
	db 29, SLASH
	db 31, TAKE_DOWN
	db 33, AGILITY
	db 35, SCREECH
	db 37, DRILL_PECK
	db 39, BODY_SLAM
	db 41, SWORDS_DANCE
	db 50, SKY_ATTACK
	db 0 ; no more level-up moves

FearowEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, GUST
	db 9, QUICK_ATTACK
	db 11, SONICBOOM
	db 13, MUD_SLAP
	db 15, TWISTER
	db 17, FOCUS_ENERGY
	db 19, FURY_SWIPES
	db 21, FURY_ATTACK
	db 23, WING_ATTACK
	db 25, SWIFT
	db 27, STEEL_WING
	db 29, SLASH
	db 31, TAKE_DOWN
	db 33, AGILITY
	db 35, SCREECH
	db 37, DRILL_PECK
	db 39, BODY_SLAM
	db 41, SWORDS_DANCE
	db 50, SKY_ATTACK
	db 0 ; no more level-up moves

EkansEvosAttacks:
	db EVOLVE_LEVEL, 22, ARBOK
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, POISON_STING
	db 1, DRAGONBREATH
	db 1, ROLLOUT
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, SMOG
	db 9, TWISTER
	db 11, ROCK_THROW
	db 13, BITE
	db 15, RAGE
	db 17, SWIFT
	db 19, CRUNCH
	db 21, POISON_GAS
	db 23, ACID
	db 25, SLAM
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, SLUDGE
	db 37, DRAGON_RAGE
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

ArbokEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, SMOG
	db 9, TWISTER
	db 11, ROCK_THROW
	db 13, BITE
	db 15, RAGE
	db 17, SWIFT
	db 19, CRUNCH
	db 21, POISON_GAS
	db 23, ACID
	db 25, SLAM
	db 27, SHARPEN
	db 29, ROCK_SLIDE
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, AGILITY
	db 37, SLUDGE
	db 39, DRAGON_RAGE
	db 41, ANCIENTPOWER
	db 43, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

PikachuEvosAttacks:
	db EVOLVE_LEVEL, 35, RAICHU
	db 0 ; no more evolutions
	db 3, CHARM
	db 5, TAIL_WHIP
	db 7, THUNDERSHOCK
	db 9, QUICK_ATTACK
	db 11, KARATE_CHOP
	db 13, SONICBOOM
	db 15, DOUBLE_TEAM
	db 17, FURY_SWIPES
	db 19, SWIFT
	db 21, SPARK
	db 23, THUNDERPUNCH
	db 25, VITAL_THROW
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, THUNDERBOLT
	db 37, DIZZY_PUNCH
	db 39, BODY_SLAM
	db 41, LIGHT_SCREEN
	db 50, THUNDER
	db 0 ; no more level-up moves

RaichuEvosAttacks:
	db 0 ; no more evolutions
	db 3, CHARM
	db 5, TAIL_WHIP
	db 7, THUNDERSHOCK
	db 9, QUICK_ATTACK
	db 11, KARATE_CHOP
	db 13, SONICBOOM
	db 15, DOUBLE_TEAM
	db 17, FURY_SWIPES
	db 19, SWIFT
	db 21, SPARK
	db 23, THUNDERPUNCH
	db 25, VITAL_THROW
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, THUNDERBOLT
	db 37, DIZZY_PUNCH
	db 39, BODY_SLAM
	db 41, LIGHT_SCREEN
	db 50, THUNDER
	db 0 ; no more level-up moves

SandshrewEvosAttacks:
	db EVOLVE_LEVEL, 22, SANDSLASH
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, ROLLOUT
	db 1, SAND_ATTACK
	db 1, POISON_STING
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, MUD_SLAP
	db 9, SMOG
	db 11, ROCK_THROW
	db 13, QUICK_ATTACK
	db 15, FURY_SWIPES
	db 17, RAGE
	db 19, POISON_GAS
	db 21, FURY_ATTACK
	db 23, DIG
	db 25, ACID
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SWIFT
	db 35, EARTHQUAKE
	db 37, SLUDGE
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 43, SWORDS_DANCE
	db 45, ACID_ARMOR
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

SandslashEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, MUD_SLAP
	db 9, SMOG
	db 11, ROCK_THROW
	db 13, QUICK_ATTACK
	db 15, FURY_SWIPES
	db 17, RAGE
	db 19, POISON_GAS
	db 21, FURY_ATTACK
	db 23, DIG
	db 25, ACID
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SWIFT
	db 35, EARTHQUAKE
	db 37, SLUDGE
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 43, SWORDS_DANCE
	db 45, ACID_ARMOR
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

NidoranFEvosAttacks:
	db EVOLVE_LEVEL, 25, NIDORINA
	db 0 ; no more evolutions
	db 1, PECK
	db 1, DOUBLE_KICK
	db 1, SAND_ATTACK
	db 1, POISON_STING
	db 3, TAIL_WHIP
	db 5, GROWL
	db 7, SMOG
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, BITE
	db 15, FURY_SWIPES
	db 17, FOCUS_ENERGY
	db 19, POISON_GAS
	db 21, ACID
	db 23, CRUNCH
	db 25, DIG
	db 27, HORN_ATTACK
	db 29, VITAL_THROW
	db 31, ROCK_SLIDE
	db 33, TAKE_DOWN
	db 35, SLUDGE
	db 37, EARTHQUAKE
	db 39, DRILL_PECK
	db 41, ANCIENTPOWER
	db 43, SUBMISSION
	db 45, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

NidorinaEvosAttacks:
	db EVOLVE_LEVEL, 45, NIDOQUEEN
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, GROWL
	db 7, SMOG
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, BITE
	db 15, FURY_SWIPES
	db 17, FOCUS_ENERGY
	db 19, POISON_GAS
	db 21, ACID
	db 23, CRUNCH
	db 25, DIG
	db 27, HORN_ATTACK
	db 29, VITAL_THROW
	db 31, ROCK_SLIDE
	db 33, TAKE_DOWN
	db 35, SLUDGE
	db 37, EARTHQUAKE
	db 39, DRILL_PECK
	db 41, ANCIENTPOWER
	db 43, SUBMISSION
	db 45, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

NidoqueenEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, GROWL
	db 7, SMOG
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, BITE
	db 15, FURY_SWIPES
	db 17, FOCUS_ENERGY
	db 19, POISON_GAS
	db 21, ACID
	db 23, CRUNCH
	db 25, DIG
	db 27, HORN_ATTACK
	db 29, VITAL_THROW
	db 31, ROCK_SLIDE
	db 33, TAKE_DOWN
	db 35, SLUDGE
	db 37, EARTHQUAKE
	db 39, DRILL_PECK
	db 41, ANCIENTPOWER
	db 43, SUBMISSION
	db 45, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

NidoranMEvosAttacks:
	db EVOLVE_LEVEL, 25, NIDORINO
	db 0 ; no more evolutions
	db 1, PECK
	db 1, DOUBLE_KICK
	db 1, SAND_ATTACK
	db 1, POISON_STING
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, SMOG
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, BITE
	db 15, FURY_ATTACK
	db 17, FOCUS_ENERGY
	db 19, POISON_GAS
	db 21, ACID
	db 23, CRUNCH
	db 25, DIG
	db 27, HORN_ATTACK
	db 29, VITAL_THROW
	db 31, ROCK_SLIDE
	db 33, TAKE_DOWN
	db 35, SLUDGE
	db 37, EARTHQUAKE
	db 39, DRILL_PECK
	db 41, ANCIENTPOWER
	db 43, SUBMISSION
	db 45, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

NidorinoEvosAttacks:
	db EVOLVE_LEVEL, 45, NIDOKING
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, SMOG
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, BITE
	db 15, FURY_ATTACK
	db 17, FOCUS_ENERGY
	db 19, POISON_GAS
	db 21, ACID
	db 23, CRUNCH
	db 25, DIG
	db 27, HORN_ATTACK
	db 29, VITAL_THROW
	db 31, ROCK_SLIDE
	db 33, TAKE_DOWN
	db 35, SLUDGE
	db 37, EARTHQUAKE
	db 39, DRILL_PECK
	db 41, ANCIENTPOWER
	db 43, SUBMISSION
	db 45, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

NidokingEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, SMOG
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, BITE
	db 15, FURY_ATTACK
	db 17, FOCUS_ENERGY
	db 19, POISON_GAS
	db 21, ACID
	db 23, CRUNCH
	db 25, DIG
	db 27, HORN_ATTACK
	db 29, VITAL_THROW
	db 31, ROCK_SLIDE
	db 33, TAKE_DOWN
	db 35, SLUDGE
	db 37, EARTHQUAKE
	db 39, DRILL_PECK
	db 41, ANCIENTPOWER
	db 43, SUBMISSION
	db 45, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

ClefairyEvosAttacks:
	db EVOLVE_LEVEL, 35, CLEFABLE
	db 0 ; no more evolutions
	db 3, CHARM
	db 5, DEFENSE_CURL
	db 7, CONFUSION
	db 9, SING
	db 11, COMET_PUNCH
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, FURY_SWIPES
	db 19, RECOVER
	db 21, SWIFT
	db 23, REFLECT
	db 25, ATTRACT
	db 27, PSYBEAM
	db 29, VITAL_THROW
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, LIGHT_SCREEN
	db 37, PSYCHIC_M
	db 39, DIZZY_PUNCH
	db 41, BODY_SLAM
	db 43, MOONLIGHT
	db 50, THRASH
	db 0 ; no more level-up moves

ClefableEvosAttacks:
	db 0 ; no more evolutions
	db 3, CHARM
	db 5, DEFENSE_CURL
	db 7, CONFUSION
	db 9, SING
	db 11, COMET_PUNCH
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, FURY_SWIPES
	db 19, RECOVER
	db 21, SWIFT
	db 23, REFLECT
	db 25, PSYBEAM
	db 27, ATTRACT
	db 29, VITAL_THROW
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, LIGHT_SCREEN
	db 37, PSYCHIC_M
	db 39, DIZZY_PUNCH
	db 41, BODY_SLAM
	db 43, MOONLIGHT
	db 50, THRASH
	db 0 ; no more level-up moves

VulpixEvosAttacks:
	db EVOLVE_LEVEL, 35, NINETALES
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, FALSE_SWIPE
	db 1, SAND_ATTACK
	db 1, FIRE_SPIN
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, EMBER
	db 9, LICK
	db 11, CONFUSION
	db 13, QUICK_ATTACK
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, FURY_SWIPES
	db 21, CONFUSE_RAY
	db 23, FLAME_WHEEL
	db 25, PSYBEAM
	db 27, SHADOW_BALL
	db 29, SLASH
	db 31, TAKE_DOWN
	db 33, LIGHT_SCREEN
	db 35, FLAMETHROWER
	db 37, NIGHT_SHADE
	db 39, PSYCHIC_M
	db 41, BODY_SLAM
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

NinetalesEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, EMBER
	db 9, LICK
	db 11, CONFUSION
	db 13, QUICK_ATTACK
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, FURY_SWIPES
	db 21, CONFUSE_RAY
	db 23, REFLECT
	db 25, PSYBEAM
	db 27, SHADOW_BALL
	db 29, SLASH
	db 31, TAKE_DOWN
	db 33, LIGHT_SCREEN
	db 35, FLAMETHROWER
	db 37, NIGHT_SHADE
	db 39, PSYCHIC_M
	db 41, BODY_SLAM
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

JigglypuffEvosAttacks:
	db EVOLVE_LEVEL, 35, WIGGLYTUFF
	db 0 ; no more evolutions
	db 3, CHARM
	db 5, DEFENSE_CURL
	db 7, POUND
	db 9, SING
	db 11, SONICBOOM
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, SWIFT
	db 21, CONFUSE_RAY
	db 23, REFLECT
	db 25, HEADBUTT
	db 27, TAKE_DOWN
	db 29, BARRIER
	db 31, AGILITY
	db 33, LIGHT_SCREEN
	db 35, BODY_SLAM
	db 37, SWORDS_DANCE
	db 39, ACID_ARMOR
	db 50, THRASH
	db 0 ; no more level-up moves

WigglytuffEvosAttacks:
	db 0 ; no more evolutions
	db 3, CHARM
	db 5, DEFENSE_CURL
	db 7, POUND
	db 9, SING
	db 11, SONICBOOM
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, SWIFT
	db 21, CONFUSE_RAY
	db 23, REFLECT
	db 25, HEADBUTT
	db 27, TAKE_DOWN
	db 29, BARRIER
	db 31, AGILITY
	db 33, LIGHT_SCREEN
	db 35, BODY_SLAM
	db 37, SWORDS_DANCE
	db 39, ACID_ARMOR
	db 50, THRASH
	db 0 ; no more level-up moves

ZubatEvosAttacks:
	db EVOLVE_LEVEL, 25, GOLBAT
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, PECK
	db 1, POISON_STING
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, SMOG
	db 9, GUST
	db 11, ABSORB
	db 13, BITE
	db 15, QUICK_ATTACK
	db 17, FURY_SWIPES
	db 19, POISON_GAS
	db 21, CRUNCH
	db 23, ACID
	db 25, WING_ATTACK
	db 27, LEECH_LIFE
	db 29, MEGA_DRAIN
	db 31, SUPER_FANG
	db 33, SCREECH
	db 35, SLUDGE
	db 37, DRILL_PECK
	db 39, GIGA_DRAIN
	db 41, HYPER_FANG
	db 43, BODY_SLAM
	db 45, ACID_ARMOR
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

GolbatEvosAttacks:
	db EVOLVE_LEVEL, 45, CROBAT
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, SMOG
	db 9, GUST
	db 11, ABSORB
	db 13, BITE
	db 15, QUICK_ATTACK
	db 17, FURY_SWIPES
	db 19, POISON_GAS
	db 21, CRUNCH
	db 23, ACID
	db 25, WING_ATTACK
	db 27, LEECH_LIFE
	db 29, MEGA_DRAIN
	db 31, SUPER_FANG
	db 33, SCREECH
	db 35, SLUDGE
	db 37, DRILL_PECK
	db 39, GIGA_DRAIN
	db 41, HYPER_FANG
	db 43, BODY_SLAM
	db 45, ACID_ARMOR
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

OddishEvosAttacks:
	db EVOLVE_LEVEL, 25, GLOOM
	db 0 ; no more evolutions
	db 1, VINE_WHIP
	db 1, POISON_STING
	db 1, PSYWAVE
	db 1, THIEF
	db 3, SUPERSONIC
	db 5, DEFENSE_CURL
	db 7, ABSORB
	db 9, BITE
	db 11, CONFUSION
	db 13, SMOG
	db 15, POUND
	db 17, GROWTH
	db 19, SWIFT
	db 21, FOCUS_ENERGY
	db 23, MEGA_DRAIN
	db 25, CRUNCH
	db 27, PSYBEAM
	db 29, ACID
	db 31, SLASH
	db 33, SCREECH
	db 35, RAZOR_LEAF
	db 37, FAINT_ATTACK
	db 39, PSYCHIC_M
	db 41, GIGA_DRAIN
	db 43, SLUDGE
	db 45, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

GloomEvosAttacks:
	db EVOLVE_GENDER, 45, EVO_MALE, VILEPLUME
	db EVOLVE_GENDER, 45, EVO_FEMALE, BELLOSSOM
	db 0 ; no more evolutions
	db 3, SUPERSONIC
	db 5, DEFENSE_CURL
	db 7, ABSORB
	db 9, BITE
	db 11, CONFUSION
	db 13, SMOG
	db 15, POUND
	db 17, GROWTH
	db 19, SWIFT
	db 21, FOCUS_ENERGY
	db 23, MEGA_DRAIN
	db 25, CRUNCH
	db 27, PSYBEAM
	db 29, ACID
	db 31, SLASH
	db 33, SCREECH
	db 35, RAZOR_LEAF
	db 37, FAINT_ATTACK
	db 39, PSYCHIC_M
	db 41, GIGA_DRAIN
	db 43, SLUDGE
	db 45, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

VileplumeEvosAttacks:
	db 0 ; no more evolutions
	db 3, SUPERSONIC
	db 5, DEFENSE_CURL
	db 7, ABSORB
	db 9, BITE
	db 13, SMOG
	db 15, POUND
	db 17, GROWTH
	db 19, SWIFT
	db 21, FOCUS_ENERGY
	db 23, MEGA_DRAIN
	db 25, CRUNCH
	db 29, ACID
	db 31, SLASH
	db 33, SCREECH
	db 35, RAZOR_LEAF
	db 37, FAINT_ATTACK
	db 41, GIGA_DRAIN
	db 43, SLUDGE
	db 45, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

ParasEvosAttacks:
	db EVOLVE_LEVEL, 24, PARASECT
	db 0 ; no more evolutions
	db 1, FURY_CUTTER
	db 1, VINE_WHIP
	db 1, FALSE_SWIPE
	db 1, POISON_STING
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, PIN_MISSILE
	db 9, ABSORB
	db 11, LICK
	db 13, SMOG
	db 15, RAGE
	db 17, GROWTH
	db 19, POISON_GAS
	db 21, CONFUSE_RAY
	db 23, SPORE
	db 25, LEECH_LIFE
	db 27, MEGA_DRAIN
	db 29, SHADOW_BALL
	db 31, ACID
	db 33, SLASH
	db 35, TWINEEDLE
	db 37, RAZOR_LEAF
	db 39, NIGHT_SHADE
	db 41, SLUDGE
	db 43, GIGA_DRAIN
	db 45, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

ParasectEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, PIN_MISSILE
	db 9, ABSORB
	db 11, LICK
	db 13, SMOG
	db 15, RAGE
	db 17, GROWTH
	db 19, POISON_GAS
	db 21, CONFUSE_RAY
	db 23, SPORE
	db 25, LEECH_LIFE
	db 27, MEGA_DRAIN
	db 29, SHADOW_BALL
	db 31, ACID
	db 33, SLASH
	db 35, RAZOR_LEAF
	db 37, NIGHT_SHADE
	db 39, TWINEEDLE
	db 41, SLUDGE
	db 43, GIGA_DRAIN
	db 45, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

VenonatEvosAttacks:
	db EVOLVE_LEVEL, 31, VENOMOTH
	db 0 ; no more evolutions
	db 1, FURY_CUTTER
	db 1, STRING_SHOT
	db 1, PSYWAVE
	db 1, POISON_STING
	db 3, LEER
	db 5, SUPERSONIC
	db 7, SMOG
	db 9, CONFUSION
	db 11, PIN_MISSILE
	db 13, RAGE
	db 15, QUICK_ATTACK
	db 17, BITE
	db 19, POISON_GAS
	db 21, REFLECT
	db 23, ACID
	db 25, PSYBEAM
	db 27, LEECH_LIFE
	db 29, MEGA_DRAIN
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, SLUDGE
	db 37, PSYCHIC_M
	db 39, TWINEEDLE
	db 41, GIGA_DRAIN
	db 43, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

VenomothEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, SUPERSONIC
	db 7, SMOG
	db 9, CONFUSION
	db 11, PIN_MISSILE
	db 13, RAGE
	db 15, QUICK_ATTACK
	db 17, BITE
	db 19, POISON_GAS
	db 21, REFLECT
	db 23, ACID
	db 25, PSYBEAM
	db 27, LEECH_LIFE
	db 29, MEGA_DRAIN
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, SLUDGE
	db 37, PSYCHIC_M
	db 39, TWINEEDLE
	db 41, GIGA_DRAIN
	db 43, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

DiglettEvosAttacks:
	db EVOLVE_LEVEL, 26, DUGTRIO
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, SAND_ATTACK
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, ROCK_THROW
	db 9, MUD_SLAP
	db 11, FOCUS_ENERGY
	db 13, DOUBLESLAP
	db 15, FURY_SWIPES
	db 17, RAGE
	db 19, DIG
	db 21, SWIFT
	db 23, REFLECT
	db 25, ROCK_SLIDE
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, AGILITY
	db 33, SCREECH
	db 35, EARTHQUAKE
	db 37, ANCIENTPOWER
	db 39, TRI_ATTACK
	db 41, BODY_SLAM
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

DugtrioEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, ROCK_THROW
	db 9, MUD_SLAP
	db 11, FOCUS_ENERGY
	db 13, DOUBLESLAP
	db 15, FURY_SWIPES
	db 17, RAGE
	db 19, DIG
	db 21, SWIFT
	db 23, REFLECT
	db 25, ROCK_SLIDE
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, AGILITY
	db 33, SCREECH
	db 35, EARTHQUAKE
	db 37, ANCIENTPOWER
	db 39, TRI_ATTACK
	db 41, BODY_SLAM
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

MeowthEvosAttacks:
	db EVOLVE_LEVEL, 28, PERSIAN
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, TACKLE
	db 1, SAND_ATTACK
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, PAY_DAY
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, FURY_SWIPES
	db 19, RAGE
	db 21, SHARPEN
	db 23, DIG
	db 25, SWAGGER
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, LIGHT_SCREEN
	db 35, SCREECH
	db 37, EARTHQUAKE
	db 39, BODY_SLAM
	db 41, ANCIENTPOWER
	db 50, THRASH
	db 0 ; no more level-up moves

PersianEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, PAY_DAY
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, FURY_SWIPES
	db 19, RAGE
	db 21, SHARPEN
	db 23, DIG
	db 25, SWAGGER
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, LIGHT_SCREEN
	db 35, SCREECH
	db 37, EARTHQUAKE
	db 39, BODY_SLAM
	db 41, ANCIENTPOWER
	db 50, THRASH
	db 0 ; no more level-up moves

PsyduckEvosAttacks:
	db EVOLVE_LEVEL, 33, GOLDUCK
	db 0 ; no more evolutions
	db 1, POWDER_SNOW
	db 1, BUBBLE
	db 1, PSYWAVE
	db 1, PECK
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, WATER_GUN
	db 9, CONFUSION
	db 11, POUND
	db 13, AURORA_BEAM
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, FURY_SWIPES
	db 21, SWIFT
	db 23, BUBBLEBEAM
	db 25, PSYBEAM
	db 27, ICE_PUNCH
	db 29, ICY_WIND
	db 31, SLASH
	db 33, SCREECH
	db 35, WATERFALL
	db 37, PSYCHIC_M
	db 39, ICE_BEAM
	db 41, DRILL_PECK
	db 43, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

GolduckEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, WATER_GUN
	db 9, CONFUSION
	db 11, POUND
	db 13, AURORA_BEAM
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, FURY_SWIPES
	db 21, SWIFT
	db 23, BUBBLEBEAM
	db 25, PSYBEAM
	db 27, ICE_PUNCH
	db 29, ICY_WIND
	db 31, SLASH
	db 33, SCREECH
	db 35, ICE_BEAM
	db 37, PSYCHIC_M
	db 39, WATERFALL
	db 41, DRILL_PECK
	db 43, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

MankeyEvosAttacks:
	db EVOLVE_LEVEL, 28, PRIMEAPE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SAND_ATTACK
	db 1, DOUBLE_KICK
	db 1, FALSE_SWIPE
	db 3, LEER
	db 5, COMET_PUNCH
	db 7, KARATE_CHOP
	db 9, LICK
	db 11, ROCK_THROW
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, FURY_SWIPES
	db 21, SHADOW_BALL
	db 23, VITAL_THROW
	db 25, ICE_PUNCH
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, ROCK_SLIDE
	db 35, SUBMISSION
	db 37, NIGHT_SHADE
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

PrimeapeEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, COMET_PUNCH
	db 7, KARATE_CHOP
	db 9, LICK
	db 11, ROCK_THROW
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, FURY_SWIPES
	db 21, SHADOW_BALL
	db 23, VITAL_THROW
	db 25, ICE_PUNCH
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, ROCK_SLIDE
	db 35, SUBMISSION
	db 37, NIGHT_SHADE
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

GrowlitheEvosAttacks:
	db EVOLVE_LEVEL, 35, ARCANINE
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, SAND_ATTACK
	db 1, FIRE_SPIN
	db 1, DRAGONBREATH
	db 3, GROWL
	db 5, LEER
	db 7, EMBER
	db 9, TWISTER
	db 11, ROCK_THROW
	db 13, MUD_SLAP
	db 15, BITE
	db 17, RAGE
	db 19, SWIFT
	db 21, DIG
	db 23, FLAME_WHEEL
	db 25, SLAM
	db 27, ROCK_SLIDE
	db 29, CRUNCH
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, FLAMETHROWER
	db 37, DRAGON_RAGE
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 43, EARTHQUAKE
	db 45, SWORDS_DANCE
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

ArcanineEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, EMBER
	db 9, TWISTER
	db 11, ROCK_THROW
	db 13, MUD_SLAP
	db 15, BITE
	db 17, RAGE
	db 19, SWIFT
	db 21, DIG
	db 23, FLAME_WHEEL
	db 25, SLAM
	db 27, ROCK_SLIDE
	db 29, CRUNCH
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, FLAMETHROWER
	db 37, DRAGON_RAGE
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 43, EARTHQUAKE
	db 45, SWORDS_DANCE
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

PoliwagEvosAttacks:
	db EVOLVE_LEVEL, 25, POLIWHIRL
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, BUBBLE
	db 1, PSYWAVE
	db 1, DOUBLE_KICK
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 9, LOW_KICK
	db 11, CONFUSION
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, SWIFT
	db 21, CONFUSE_RAY
	db 23, BUBBLEBEAM
	db 25, VITAL_THROW
	db 27, PSYBEAM
	db 29, ICE_PUNCH
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, WATERFALL
	db 37, AMNESIA
	db 39, PSYCHIC_M
	db 41, BODY_SLAM
	db 43, ICE_BEAM
	db 45, SUBMISSION
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

PoliwhirlEvosAttacks:
	db EVOLVE_STAT, 45, ATK_GT_SAT, POLIWRATH
	db EVOLVE_STAT, 45, ATK_LT_SAT, POLITOED
	db EVOLVE_STAT, 45, ATK_EQ_SAT, POLIWRATH
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 9, LOW_KICK
	db 11, CONFUSION
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, SWIFT
	db 21, CONFUSE_RAY
	db 23, BUBBLEBEAM
	db 25, VITAL_THROW
	db 27, PSYBEAM
	db 29, ICE_PUNCH
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, WATERFALL
	db 37, AMNESIA
	db 39, PSYCHIC_M
	db 41, BODY_SLAM
	db 43, ICE_BEAM
	db 45, SUBMISSION
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

PoliwrathEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 9, LOW_KICK
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, SWIFT
	db 21, CONFUSE_RAY
	db 23, BUBBLEBEAM
	db 25, VITAL_THROW
	db 29, ICE_PUNCH
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, WATERFALL
	db 37, SUBMISSION
	db 39, AMNESIA
	db 41, BODY_SLAM
	db 43, ICE_BEAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

AbraEvosAttacks:
	db EVOLVE_LEVEL, 25, KADABRA
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, PSYWAVE
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, CONFUSION
	db 9, QUICK_ATTACK
	db 11, FOCUS_ENERGY
	db 13, DOUBLESLAP
	db 15, FURY_SWIPES
	db 17, RECOVER
	db 19, KINESIS
	db 21, SWIFT
	db 23, REFLECT
	db 25, PSYBEAM
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, LIGHT_SCREEN
	db 35, PSYCHIC_M
	db 37, TRI_ATTACK
	db 39, BODY_SLAM
	db 0 ; no more level-up moves

KadabraEvosAttacks:
	db EVOLVE_LEVEL, 45, ALAKAZAM
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, CONFUSION
	db 9, QUICK_ATTACK
	db 11, FOCUS_ENERGY
	db 13, DOUBLESLAP
	db 15, FURY_SWIPES
	db 17, RECOVER
	db 19, KINESIS
	db 21, SWIFT
	db 23, REFLECT
	db 25, PSYBEAM
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, LIGHT_SCREEN
	db 35, PSYCHIC_M
	db 37, TRI_ATTACK
	db 39, BODY_SLAM
	db 0 ; no more level-up moves

AlakazamEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, CONFUSION
	db 9, QUICK_ATTACK
	db 11, FOCUS_ENERGY
	db 13, DOUBLESLAP
	db 15, FURY_SWIPES
	db 17, RECOVER
	db 19, KINESIS
	db 21, SWIFT
	db 23, REFLECT
	db 25, PSYBEAM
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, LIGHT_SCREEN
	db 35, PSYCHIC_M
	db 37, TRI_ATTACK
	db 39, BODY_SLAM
	db 0 ; no more level-up moves

MachopEvosAttacks:
	db EVOLVE_LEVEL, 25, MACHOKE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, DOUBLE_KICK
	db 1, SAND_ATTACK
	db 3, GROWL
	db 5, LEER
	db 7, COMET_PUNCH
	db 9, KARATE_CHOP
	db 11, ROCK_THROW
	db 13, SONICBOOM
	db 15, FOCUS_ENERGY
	db 17, DOUBLESLAP
	db 19, RAGE
	db 21, SWIFT
	db 23, STOMP
	db 25, VITAL_THROW
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, SUBMISSION
	db 37, DIZZY_PUNCH
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

MachokeEvosAttacks:
	db EVOLVE_LEVEL, 45, MACHAMP
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, COMET_PUNCH
	db 9, KARATE_CHOP
	db 11, ROCK_THROW
	db 13, SONICBOOM
	db 15, FOCUS_ENERGY
	db 17, DOUBLESLAP
	db 19, RAGE
	db 21, SWIFT
	db 23, STOMP
	db 25, VITAL_THROW
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, SUBMISSION
	db 37, DIZZY_PUNCH
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

MachampEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, COMET_PUNCH
	db 9, KARATE_CHOP
	db 11, ROCK_THROW
	db 13, SONICBOOM
	db 15, FOCUS_ENERGY
	db 17, DOUBLESLAP
	db 19, RAGE
	db 21, SWIFT
	db 23, STOMP
	db 25, VITAL_THROW
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, SUBMISSION
	db 37, DIZZY_PUNCH
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

BellsproutEvosAttacks:
	db EVOLVE_LEVEL, 25, WEEPINBELL
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, VINE_WHIP
	db 1, POISON_STING
	db 3, LEER
	db 5, DEFENSE_CURL
	db 7, ABSORB
	db 9, SMOG
	db 11, POUND
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, GROWTH
	db 21, FURY_SWIPES
	db 23, SWIFT
	db 25, MEGA_DRAIN
	db 27, ACID
	db 29, LEECH_LIFE
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, RAZOR_LEAF
	db 37, SLUDGE
	db 39, BODY_SLAM
	db 41, GIGA_DRAIN
	db 43, SWORDS_DANCE
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

WeepinbellEvosAttacks:
	db EVOLVE_LEVEL, 45, VICTREEBEL
	db 0 ; no more evolutions
	db 3, LEER
	db 5, DEFENSE_CURL
	db 7, ABSORB
	db 9, SMOG
	db 11, POUND
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, GROWTH
	db 21, FURY_SWIPES
	db 23, SWIFT
	db 25, MEGA_DRAIN
	db 27, ACID
	db 29, LEECH_LIFE
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, RAZOR_LEAF
	db 37, SLUDGE
	db 39, BODY_SLAM
	db 41, GIGA_DRAIN
	db 43, SWORDS_DANCE
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

VictreebelEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, DEFENSE_CURL
	db 7, ABSORB
	db 9, SMOG
	db 11, POUND
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, GROWTH
	db 21, FURY_SWIPES
	db 23, SWIFT
	db 25, MEGA_DRAIN
	db 27, ACID
	db 29, LEECH_LIFE
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, RAZOR_LEAF
	db 37, SLUDGE
	db 39, BODY_SLAM
	db 41, GIGA_DRAIN
	db 43, SWORDS_DANCE
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

TentacoolEvosAttacks:
	db EVOLVE_LEVEL, 30, TENTACRUEL
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, VINE_WHIP
	db 1, BUBBLE
	db 1, POISON_STING
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, WATER_GUN
	db 9, SMOG
	db 11, AURORA_BEAM
	db 13, ABSORB
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, FURY_ATTACK
	db 21, BUBBLEBEAM
	db 23, ACID
	db 25, ICE_PUNCH
	db 27, VICEGRIP
	db 29, MEGA_DRAIN
	db 31, LEECH_LIFE
	db 33, SCREECH
	db 35, WATERFALL
	db 37, SLUDGE
	db 39, ICE_BEAM
	db 41, GIGA_DRAIN
	db 43, BODY_SLAM
	db 45, ACID_ARMOR
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

TentacruelEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, WATER_GUN
	db 9, SMOG
	db 11, AURORA_BEAM
	db 13, ABSORB
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, FURY_ATTACK
	db 21, BUBBLEBEAM
	db 23, ACID
	db 25, ICE_PUNCH
	db 27, VICEGRIP
	db 29, MEGA_DRAIN
	db 31, LEECH_LIFE
	db 33, SCREECH
	db 35, WATERFALL
	db 37, SLUDGE
	db 39, ICE_BEAM
	db 41, GIGA_DRAIN
	db 43, BODY_SLAM
	db 45, ACID_ARMOR
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

GeodudeEvosAttacks:
	db EVOLVE_LEVEL, 25, GRAVELER
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SAND_ATTACK
	db 1, ROLLOUT
	db 3, LEER
	db 5, DEFENSE_CURL
	db 7, ROCK_THROW
	db 9, MUD_SLAP
	db 11, COMET_PUNCH
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, DIG
	db 21, SWIFT
	db 23, ROCK_SLIDE
	db 25, VITAL_THROW
	db 27, STOMP
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, SLASH
	db 35, EARTHQUAKE
	db 37, SUBMISSION
	db 39, DIZZY_PUNCH
	db 41, ANCIENTPOWER
	db 43, BODY_SLAM
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

GravelerEvosAttacks:
	db EVOLVE_LEVEL, 45, GOLEM
	db 0 ; no more evolutions
	db 3, LEER
	db 5, DEFENSE_CURL
	db 7, ROCK_THROW
	db 9, MUD_SLAP
	db 11, COMET_PUNCH
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, DIG
	db 21, SWIFT
	db 23, ROCK_SLIDE
	db 25, VITAL_THROW
	db 27, STOMP
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, SLASH
	db 35, EARTHQUAKE
	db 37, SUBMISSION
	db 39, DIZZY_PUNCH
	db 41, ANCIENTPOWER
	db 43, BODY_SLAM
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

GolemEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, DEFENSE_CURL
	db 7, ROCK_THROW
	db 9, MUD_SLAP
	db 11, COMET_PUNCH
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, DIG
	db 21, SWIFT
	db 23, ROCK_SLIDE
	db 25, VITAL_THROW
	db 27, STOMP
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, SLASH
	db 35, EARTHQUAKE
	db 37, SUBMISSION
	db 39, DIZZY_PUNCH
	db 41, ANCIENTPOWER
	db 43, BODY_SLAM
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

PonytaEvosAttacks:
	db EVOLVE_LEVEL, 30, RAPIDASH
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, DOUBLE_KICK
	db 1, SAND_ATTACK
	db 1, FIRE_SPIN
	db 3, LEER
	db 5, TAIL_WHIP
	db 7, EMBER
	db 9, QUICK_ATTACK
	db 11, MUD_SLAP
	db 13, LOW_KICK
	db 15, FURY_ATTACK
	db 17, RAGE
	db 19, DIG
	db 21, SWIFT
	db 23, FLAME_WHEEL
	db 25, VITAL_THROW
	db 27, STOMP
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, FLAMETHROWER
	db 37, EARTHQUAKE
	db 39, BODY_SLAM
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

RapidashEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, TAIL_WHIP
	db 7, EMBER
	db 9, QUICK_ATTACK
	db 11, MUD_SLAP
	db 13, LOW_KICK
	db 15, FURY_ATTACK
	db 17, RAGE
	db 19, DIG
	db 21, SWIFT
	db 23, FLAME_WHEEL
	db 25, VITAL_THROW
	db 27, STOMP
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, FLAMETHROWER
	db 37, EARTHQUAKE
	db 39, BODY_SLAM
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

SlowpokeEvosAttacks:
	db EVOLVE_STAT, 35, ATK_GT_SAT, SLOWBRO
	db EVOLVE_STAT, 35, ATK_LT_SAT, SLOWKING
	db EVOLVE_STAT, 35, ATK_EQ_SAT, SLOWBRO
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, BUBBLE
	db 1, PSYWAVE
	db 1, FURY_CUTTER
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 9, PIN_MISSILE
	db 11, CONFUSION
	db 13, BITE
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, FURY_SWIPES
	db 21, SWIFT
	db 23, BUBBLEBEAM
	db 25, LEECH_LIFE
	db 27, PSYBEAM
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, WATERFALL
	db 37, TWINEEDLE
	db 39, AMNESIA
	db 41, CURSE
	db 43, PSYCHIC_M
	db 45, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

SlowbroEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 9, PIN_MISSILE
	db 13, BITE
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, FURY_SWIPES
	db 21, SWIFT
	db 23, BUBBLEBEAM
	db 25, LEECH_LIFE
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, WATERFALL
	db 37, TWINEEDLE
	db 39, AMNESIA
	db 41, CURSE
	db 43, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

MagnemiteEvosAttacks:
	db EVOLVE_LEVEL, 30, MAGNETON
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, THUNDER_WAVE
	db 1, RAPID_SPIN
	db 3, SUPERSONIC
	db 5, THUNDERSHOCK
	db 7, METAL_CLAW
	db 9, DEFENSE_CURL
	db 11, QUICK_ATTACK
	db 13, SONICBOOM
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, SWIFT
	db 21, REFLECT
	db 23, SPARK
	db 25, CUT
	db 27, BARRIER
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, THUNDERBOLT
	db 37, IRON_TAIL
	db 39, TRI_ATTACK
	db 41, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

MagnetonEvosAttacks:
	db 0 ; no more evolutions
	db 3, SUPERSONIC
	db 5, THUNDERSHOCK
	db 7, METAL_CLAW
	db 9, DEFENSE_CURL
	db 11, QUICK_ATTACK
	db 13, SONICBOOM
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, SWIFT
	db 21, REFLECT
	db 23, SPARK
	db 25, CUT
	db 27, BARRIER
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, THUNDERBOLT
	db 37, IRON_TAIL
	db 39, TRI_ATTACK
	db 41, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

FarfetchDEvosAttacks:
	db 0 ; no more evolutions
	db 1, SAND_ATTACK
	db 1, VINE_WHIP
	db 1, PECK
	db 1, DOUBLE_KICK
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, KARATE_CHOP
	db 9, GUST
	db 11, QUICK_ATTACK
	db 13, LOW_KICK
	db 15, FURY_ATTACK
	db 17, RAGE
	db 19, FURY_SWIPES
	db 21, SWIFT
	db 23, WING_ATTACK
	db 25, VITAL_THROW
	db 27, CUT
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, DRILL_PECK
	db 37, SUBMISSION
	db 39, DIZZY_PUNCH
	db 41, RAZOR_LEAF
	db 43, BODY_SLAM
	db 45, SWORDS_DANCE
	db 50, RAZOR_WIND
	db 0 ; no more level-up moves

DoduoEvosAttacks:
	db EVOLVE_LEVEL, 31, DODRIO
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, DOUBLE_KICK
	db 1, PECK
	db 1, SAND_ATTACK
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, MUD_SLAP
	db 9, GUST
	db 11, QUICK_ATTACK
	db 13, LOW_KICK
	db 15, FURY_ATTACK
	db 17, RAGE
	db 19, DIG
	db 21, SWIFT
	db 23, WING_ATTACK
	db 25, VITAL_THROW
	db 27, STOMP
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, EARTHQUAKE
	db 37, DRILL_PECK
	db 39, JUMP_KICK
	db 41, BODY_SLAM
	db 43, TRI_ATTACK
	db 45, SWORDS_DANCE
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

DodrioEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, MUD_SLAP
	db 9, GUST
	db 11, QUICK_ATTACK
	db 13, LOW_KICK
	db 15, FURY_ATTACK
	db 17, RAGE
	db 19, DIG
	db 21, SWIFT
	db 23, WING_ATTACK
	db 25, VITAL_THROW
	db 27, STOMP
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, EARTHQUAKE
	db 37, DRILL_PECK
	db 39, JUMP_KICK
	db 41, BODY_SLAM
	db 43, TRI_ATTACK
	db 45, SWORDS_DANCE
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

SeelEvosAttacks:
	db EVOLVE_LEVEL, 34, DEWGONG
	db 0 ; no more evolutions
	db 1, PECK
	db 1, TACKLE
	db 1, BUBBLE
	db 1, POWDER_SNOW
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, WATER_GUN
	db 9, AURORA_BEAM
	db 11, LICK
	db 13, BITE
	db 15, DOUBLESLAP
	db 17, FURY_ATTACK
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, BUBBLEBEAM
	db 25, HEADBUTT
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, ICY_WIND
	db 35, WATERFALL
	db 37, ICE_BEAM
	db 39, DRILL_PECK
	db 41, EARTHQUAKE
	db 43, NIGHT_SHADE
	db 45, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

DewgongEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, WATER_GUN
	db 9, AURORA_BEAM
	db 11, LICK
	db 13, BITE
	db 15, DOUBLESLAP
	db 17, FURY_ATTACK
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, BUBBLEBEAM
	db 25, HEADBUTT
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, ICY_WIND
	db 35, WATERFALL
	db 37, ICE_BEAM
	db 39, DRILL_PECK
	db 41, EARTHQUAKE
	db 43, NIGHT_SHADE
	db 45, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

GrimerEvosAttacks:
	db EVOLVE_LEVEL, 38, MUK
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, POISON_STING
	db 1, SAND_ATTACK
	db 3, GROWL
	db 5, HARDEN
	db 7, SMOG
	db 9, MUD_SLAP
	db 11, LICK
	db 13, ROCK_THROW
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, CONFUSE_RAY
	db 21, POISON_GAS
	db 23, ACID
	db 25, DIG
	db 27, ROCK_SLIDE
	db 29, BARRIER
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, SLUDGE
	db 37, EARTHQUAKE
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 43, ACID_ARMOR
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

MukEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, HARDEN
	db 7, SMOG
	db 9, MUD_SLAP
	db 11, LICK
	db 13, ROCK_THROW
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, CONFUSE_RAY
	db 21, POISON_GAS
	db 23, ACID
	db 25, DIG
	db 27, ROCK_SLIDE
	db 29, BARRIER
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, SLUDGE
	db 37, EARTHQUAKE
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 43, ACID_ARMOR
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

ShellderEvosAttacks:
	db EVOLVE_LEVEL, 35, CLOYSTER
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, BUBBLE
	db 1, FURY_CUTTER
	db 1, POWDER_SNOW
	db 3, LEER
	db 5, DEFENSE_CURL
	db 7, PIN_MISSILE
	db 9, WATER_GUN
	db 11, AURORA_BEAM
	db 13, WITHDRAW
	db 15, SPIKE_CANNON
	db 17, RAGE
	db 19, BITE
	db 21, FURY_ATTACK
	db 23, LEECH_LIFE
	db 25, BUBBLEBEAM
	db 27, ICY_WIND
	db 29, VICEGRIP
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, TWINEEDLE
	db 37, WATERFALL
	db 39, ICE_BEAM
	db 41, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

CloysterEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, DEFENSE_CURL
	db 7, PIN_MISSILE
	db 9, WATER_GUN
	db 11, AURORA_BEAM
	db 13, WITHDRAW
	db 15, SPIKE_CANNON
	db 17, RAGE
	db 19, BITE
	db 21, FURY_ATTACK
	db 23, LEECH_LIFE
	db 25, BUBBLEBEAM
	db 27, ICY_WIND
	db 29, VICEGRIP
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, TWINEEDLE
	db 37, ICE_BEAM
	db 39, WATERFALL
	db 41, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

GastlyEvosAttacks:
	db EVOLVE_LEVEL, 25, HAUNTER
	db 0 ; no more evolutions
	db 1, PSYWAVE
	db 1, POISON_STING
	db 1, FALSE_SWIPE
	db 3, GROWL
	db 5, LICK
	db 7, SMOG
	db 9, AURORA_BEAM
	db 11, QUICK_ATTACK
	db 13, SMOKESCREEN
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, POISON_GAS
	db 23, CONFUSE_RAY
	db 25, SHADOW_BALL
	db 27, ACID
	db 29, ICY_WIND
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, NIGHT_SHADE
	db 37, SLUDGE
	db 39, ICE_BEAM
	db 41, CURSE
	db 43, ACID_ARMOR
	db 45, DESTINY_BOND
	db 50, THRASH
	db 0 ; no more level-up moves

HaunterEvosAttacks:
	db EVOLVE_LEVEL, 45, GENGAR
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LICK
	db 7, SMOG
	db 9, AURORA_BEAM
	db 11, QUICK_ATTACK
	db 13, SMOKESCREEN
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, POISON_GAS
	db 23, CONFUSE_RAY
	db 25, SHADOW_BALL
	db 27, ACID
	db 29, ICY_WIND
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, NIGHT_SHADE
	db 37, SLUDGE
	db 39, ICE_BEAM
	db 41, CURSE
	db 43, ACID_ARMOR
	db 45, DESTINY_BOND
	db 50, THRASH
	db 0 ; no more level-up moves

GengarEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LICK
	db 7, SMOG
	db 9, AURORA_BEAM
	db 11, QUICK_ATTACK
	db 13, SMOKESCREEN
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, POISON_GAS
	db 23, CONFUSE_RAY
	db 25, SHADOW_BALL
	db 27, ACID
	db 29, ICY_WIND
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, NIGHT_SHADE
	db 37, SLUDGE
	db 39, ICE_BEAM
	db 41, CURSE
	db 43, ACID_ARMOR
	db 45, DESTINY_BOND
	db 50, THRASH
	db 0 ; no more level-up moves

OnixEvosAttacks:
	db EVOLVE_LEVEL, 35, STEELIX
	db 0 ; no more evolutions
	db 1, SAND_ATTACK
	db 1, ROLLOUT
	db 1, DRAGONBREATH
	db 1, RAPID_SPIN
	db 3, SUPERSONIC
	db 5, DEFENSE_CURL
	db 7, ROCK_THROW
	db 9, TWISTER
	db 11, METAL_CLAW
	db 13, MUD_SLAP
	db 15, BITE
	db 17, RAGE
	db 19, DIG
	db 21, SWIFT
	db 23, ROCK_SLIDE
	db 25, SLAM
	db 27, HORN_ATTACK
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, ANCIENTPOWER
	db 37, DRAGON_RAGE
	db 39, IRON_TAIL
	db 41, EARTHQUAKE
	db 43, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

DrowzeeEvosAttacks:
	db EVOLVE_LEVEL, 26, HYPNO
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, PSYWAVE
	db 1, FALSE_SWIPE
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, CONFUSION
	db 9, LICK
	db 11, AURORA_BEAM
	db 13, POUND
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, FURY_SWIPES
	db 21, CONFUSE_RAY
	db 23, PSYBEAM
	db 25, SHADOW_BALL
	db 27, ICE_PUNCH
	db 29, BARRIER
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, PSYCHIC_M
	db 37, NIGHT_SHADE
	db 39, ICE_BEAM
	db 41, AMNESIA
	db 50, THRASH
	db 0 ; no more level-up moves

HypnoEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, CONFUSION
	db 9, LICK
	db 11, AURORA_BEAM
	db 13, POUND
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, FURY_SWIPES
	db 21, CONFUSE_RAY
	db 23, PSYBEAM
	db 25, SHADOW_BALL
	db 27, ICE_PUNCH
	db 29, BARRIER
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, PSYCHIC_M
	db 37, NIGHT_SHADE
	db 39, ICE_BEAM
	db 41, AMNESIA
	db 50, THRASH
	db 0 ; no more level-up moves

KrabbyEvosAttacks:
	db EVOLVE_LEVEL, 28, KINGLER
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, SAND_ATTACK
	db 1, FURY_CUTTER
	db 1, BUBBLE
	db 3, LEER
	db 5, HARDEN
	db 7, PIN_MISSILE
	db 9, WATER_GUN
	db 11, MUD_SLAP
	db 13, FURY_SWIPES
	db 15, RAGE
	db 17, FURY_ATTACK
	db 19, DIG
	db 21, SWIFT
	db 23, LEECH_LIFE
	db 25, BUBBLEBEAM
	db 27, VICEGRIP
	db 29, SLASH
	db 31, TAKE_DOWN
	db 33, AGILITY
	db 35, TWINEEDLE
	db 37, WATERFALL
	db 39, EARTHQUAKE
	db 41, BODY_SLAM
	db 50, CRABHAMMER
	db 0 ; no more level-up moves

KinglerEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, HARDEN
	db 7, PIN_MISSILE
	db 9, WATER_GUN
	db 11, MUD_SLAP
	db 13, FURY_SWIPES
	db 15, RAGE
	db 17, FURY_ATTACK
	db 19, DIG
	db 21, SWIFT
	db 23, LEECH_LIFE
	db 25, BUBBLEBEAM
	db 27, VICEGRIP
	db 29, SLASH
	db 31, TAKE_DOWN
	db 33, AGILITY
	db 35, TWINEEDLE
	db 37, WATERFALL
	db 39, EARTHQUAKE
	db 41, BODY_SLAM
	db 50, CRABHAMMER
	db 0 ; no more level-up moves

VoltorbEvosAttacks:
	db EVOLVE_LEVEL, 30, ELECTRODE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, THUNDER_WAVE
	db 1, RAPID_SPIN
	db 3, DEFENSE_CURL
	db 5, SUPERSONIC
	db 7, THUNDERSHOCK
	db 9, METAL_CLAW
	db 11, ROCK_THROW
	db 13, SONICBOOM
	db 15, RAGE
	db 17, SWIFT
	db 19, REFLECT
	db 21, SPARK
	db 23, CUT
	db 25, ROCK_SLIDE
	db 27, BARRIER
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, THUNDERBOLT
	db 37, IRON_TAIL
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

ElectrodeEvosAttacks:
	db 0 ; no more evolutions
	db 3, DEFENSE_CURL
	db 5, SUPERSONIC
	db 7, THUNDERSHOCK
	db 9, METAL_CLAW
	db 11, ROCK_THROW
	db 13, SONICBOOM
	db 15, RAGE
	db 17, SWIFT
	db 19, REFLECT
	db 21, SPARK
	db 23, CUT
	db 25, ROCK_SLIDE
	db 27, BARRIER
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, THUNDERBOLT
	db 37, IRON_TAIL
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

ExeggcuteEvosAttacks:
	db EVOLVE_LEVEL, 35, EXEGGUTOR
	db 0 ; no more evolutions
	db 1, VINE_WHIP
	db 1, ROLLOUT
	db 1, TACKLE
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, ABSORB
	db 9, SUPERSONIC
	db 11, POUND
	db 13, MEDITATE
	db 15, FOCUS_ENERGY
	db 17, RECOVER
	db 19, GROWTH
	db 21, SWIFT
	db 23, REFLECT
	db 25, MEGA_DRAIN
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, LIGHT_SCREEN
	db 33, SLASH
	db 35, RAZOR_LEAF
	db 37, BARRAGE
	db 39, EARTHQUAKE
	db 41, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

ExeggutorEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, ABSORB
	db 9, SUPERSONIC
	db 11, POUND
	db 13, MEDITATE
	db 15, FOCUS_ENERGY
	db 17, RECOVER
	db 19, GROWTH
	db 21, SWIFT
	db 23, REFLECT
	db 25, MEGA_DRAIN
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, LIGHT_SCREEN
	db 33, SLASH
	db 35, RAZOR_LEAF
	db 37, BARRAGE
	db 39, EARTHQUAKE
	db 41, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

CuboneEvosAttacks:
	db EVOLVE_LEVEL, 28, MAROWAK
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SCRATCH
	db 1, SAND_ATTACK
	db 1, FALSE_SWIPE
	db 3, GROWL
	db 5, LEER
	db 7, MUD_SLAP
	db 9, LICK
	db 11, ROCK_THROW
	db 13, POUND
	db 15, FOCUS_ENERGY
	db 17, FURY_ATTACK
	db 19, RAGE
	db 21, DIG
	db 23, FURY_SWIPES
	db 25, BONE_CLUB
	db 27, SHADOW_BALL
	db 29, ROCK_SLIDE
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, BONE_RUSH
	db 37, NIGHT_SHADE
	db 39, EARTHQUAKE
	db 41, ANCIENTPOWER
	db 43, BODY_SLAM
	db 45, SWORDS_DANCE
	db 50, BONEMERANG
	db 0 ; no more level-up moves

MarowakEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, MUD_SLAP
	db 9, LICK
	db 11, ROCK_THROW
	db 13, POUND
	db 15, FOCUS_ENERGY
	db 17, FURY_ATTACK
	db 19, RAGE
	db 21, DIG
	db 23, FURY_SWIPES
	db 25, BONE_CLUB
	db 27, SHADOW_BALL
	db 29, ROCK_SLIDE
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, BONE_RUSH
	db 37, NIGHT_SHADE
	db 39, EARTHQUAKE
	db 41, ANCIENTPOWER
	db 43, BODY_SLAM
	db 45, SWORDS_DANCE
	db 50, BONEMERANG
	db 0 ; no more level-up moves

HitmonleeEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, DOUBLE_KICK
	db 9, LOW_KICK
	db 11, SONICBOOM
	db 13, MEDITATE
	db 15, TRIPLE_KICK
	db 17, FOCUS_ENERGY
	db 19, DOUBLESLAP
	db 21, RAGE
	db 23, VITAL_THROW
	db 25, ROLLING_KICK
	db 27, STOMP
	db 29, HEADBUTT
	db 31, AGILITY
	db 33, SCREECH
	db 35, SUBMISSION
	db 37, JUMP_KICK
	db 39, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

HitmonchanEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, COMET_PUNCH
	db 9, MACH_PUNCH
	db 11, SONICBOOM
	db 13, MEDITATE
	db 15, DOUBLESLAP
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, VITAL_THROW
	db 25, HEADBUTT
	db 27, FIRE_PUNCH
	db 29, THUNDERPUNCH
	db 31, ICE_PUNCH
	db 33, AGILITY
	db 35, SUBMISSION
	db 37, DIZZY_PUNCH
	db 39, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

LickitungEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SAND_ATTACK
	db 1, VINE_WHIP
	db 1, FALSE_SWIPE
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, LICK
	db 9, AURORA_BEAM
	db 11, SUPERSONIC
	db 13, POUND
	db 15, ROCK_THROW
	db 17, FOCUS_ENERGY
	db 19, DOUBLESLAP
	db 21, FURY_SWIPES
	db 23, SWIFT
	db 25, STOMP
	db 27, ICE_PUNCH
	db 29, ROCK_SLIDE
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, BODY_SLAM
	db 37, NIGHT_SHADE
	db 39, ICE_BEAM
	db 41, EARTHQUAKE
	db 43, ANCIENTPOWER
	db 50, THRASH
	db 0 ; no more level-up moves

KoffingEvosAttacks:
	db EVOLVE_LEVEL, 35, WEEZING
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, POISON_STING
	db 1, FIRE_SPIN
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, SMOG
	db 9, EMBER
	db 11, SMOKESCREEN
	db 13, SONICBOOM
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, SWIFT
	db 21, POISON_GAS
	db 23, FLAME_WHEEL
	db 25, PSYBEAM
	db 27, ACID
	db 29, CONFUSE_RAY
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, SLUDGE
	db 37, FLAMETHROWER
	db 39, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

WeezingEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, SMOG
	db 9, EMBER
	db 11, SMOKESCREEN
	db 13, SONICBOOM
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, SWIFT
	db 21, POISON_GAS
	db 23, FLAME_WHEEL
	db 25, PSYBEAM
	db 27, ACID
	db 29, CONFUSE_RAY
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, FLAMETHROWER
	db 37, SLUDGE
	db 39, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

RhyhornEvosAttacks:
	db EVOLVE_LEVEL, 42, RHYDON
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, TACKLE
	db 1, SAND_ATTACK
	db 1, ROLLOUT
	db 3, TAIL_WHIP
	db 5, HARDEN
	db 7, ROCK_THROW
	db 9, MUD_SLAP
	db 11, POUND
	db 13, BITE
	db 15, FURY_ATTACK
	db 17, RAGE
	db 19, CRUNCH
	db 21, DIG
	db 23, FURY_SWIPES
	db 25, HORN_ATTACK
	db 27, STOMP
	db 29, ROCK_SLIDE
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, ANCIENTPOWER
	db 37, EARTHQUAKE
	db 39, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

RhydonEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, HARDEN
	db 7, ROCK_THROW
	db 9, MUD_SLAP
	db 11, POUND
	db 13, BITE
	db 15, FURY_ATTACK
	db 17, RAGE
	db 19, CRUNCH
	db 21, DIG
	db 23, FURY_SWIPES
	db 25, HORN_ATTACK
	db 27, STOMP
	db 29, ROCK_SLIDE
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, ANCIENTPOWER
	db 37, EARTHQUAKE
	db 39, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

ChanseyEvosAttacks:
	db EVOLVE_LEVEL, 35, BLISSEY
	db 0 ; no more evolutions
	db 1, TACKLE
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, POUND
	db 9, CONFUSION
	db 11, FOCUS_ENERGY
	db 13, DOUBLESLAP
	db 15, SING
	db 17, SOFTBOILED
	db 19, SWIFT
	db 21, CONFUSE_RAY
	db 23, REFLECT
	db 25, PSYBEAM
	db 27, HEADBUTT
	db 29, BARRIER
	db 31, TAKE_DOWN
	db 33, LIGHT_SCREEN
	db 35, BODY_SLAM
	db 37, PSYCHIC_M
	db 50, THRASH
	db 0 ; no more level-up moves

TangelaEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, VINE_WHIP
	db 1, ROLLOUT
	db 3, DEFENSE_CURL
	db 5, LEER
	db 7, ABSORB
	db 9, ROCK_THROW
	db 11, POUND
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, FURY_ATTACK
	db 19, RAGE
	db 21, GROWTH
	db 23, FURY_SWIPES
	db 25, MEGA_DRAIN
	db 27, HEADBUTT
	db 29, ROCK_SLIDE
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, RAZOR_LEAF
	db 37, ANCIENTPOWER
	db 39, BODY_SLAM
	db 41, GIGA_DRAIN
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

KangaskhanEvosAttacks:
	db 0 ; no more evolutions
	db 1, DOUBLE_KICK
	db 1, TACKLE
	db 1, SAND_ATTACK
	db 1, ROCK_SMASH
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, COMET_PUNCH
	db 9, KARATE_CHOP
	db 11, ROCK_THROW
	db 13, LOW_KICK
	db 15, FOCUS_ENERGY
	db 17, FURY_SWIPES
	db 19, RAGE
	db 21, DIG
	db 23, STOMP
	db 25, VITAL_THROW
	db 27, HEADBUTT
	db 29, ROCK_SLIDE
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, EARTHQUAKE
	db 37, SUBMISSION
	db 39, DIZZY_PUNCH
	db 41, ANCIENTPOWER
	db 43, BODY_SLAM
	db 45, SWORDS_DANCE
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

HorseaEvosAttacks:
	db EVOLVE_LEVEL, 25, SEADRA
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, BUBBLE
	db 1, POWDER_SNOW
	db 1, DRAGONBREATH
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, WATER_GUN
	db 9, TWISTER
	db 11, AURORA_BEAM
	db 13, SONICBOOM
	db 15, SMOKESCREEN
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, SWIFT
	db 23, BUBBLEBEAM
	db 25, ICY_WIND
	db 27, SLAM
	db 29, TAKE_DOWN
	db 31, AGILITY
	db 33, SLASH
	db 35, WATERFALL
	db 37, DRAGON_RAGE
	db 39, ICE_BEAM
	db 41, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

SeadraEvosAttacks:
	db EVOLVE_LEVEL, 45, KINGDRA
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, WATER_GUN
	db 9, TWISTER
	db 11, AURORA_BEAM
	db 13, SONICBOOM
	db 15, SMOKESCREEN
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, SWIFT
	db 23, BUBBLEBEAM
	db 25, ICY_WIND
	db 27, SLAM
	db 29, TAKE_DOWN
	db 31, AGILITY
	db 33, SLASH
	db 35, WATERFALL
	db 37, ICE_BEAM
	db 39, DRAGON_RAGE
	db 41, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

GoldeenEvosAttacks:
	db EVOLVE_LEVEL, 33, SEAKING
	db 0 ; no more evolutions
	db 1, PECK
	db 1, BUBBLE
	db 1, TACKLE
	db 3, TAIL_WHIP
	db 5, SUPERSONIC
	db 7, WATER_GUN
	db 9, QUICK_ATTACK
	db 11, FOCUS_ENERGY
	db 13, FURY_ATTACK
	db 15, RAGE
	db 17, SWIFT
	db 19, HORN_ATTACK
	db 21, FLAIL
	db 23, BUBBLEBEAM
	db 25, HEADBUTT
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, AGILITY
	db 33, SCREECH
	db 35, WATERFALL
	db 37, BODY_SLAM
	db 39, DRILL_PECK
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

SeakingEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, SUPERSONIC
	db 7, WATER_GUN
	db 9, QUICK_ATTACK
	db 11, FOCUS_ENERGY
	db 13, FURY_ATTACK
	db 15, RAGE
	db 17, SWIFT
	db 19, HORN_ATTACK
	db 21, FLAIL
	db 23, BUBBLEBEAM
	db 25, HEADBUTT
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, AGILITY
	db 33, SCREECH
	db 35, WATERFALL
	db 37, BODY_SLAM
	db 39, DRILL_PECK
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

StaryuEvosAttacks:
	db EVOLVE_LEVEL, 35, STARMIE
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, BUBBLE
	db 1, PSYWAVE
	db 3, HARDEN
	db 5, SUPERSONIC
	db 7, WATER_GUN
	db 9, CONFUSION
	db 11, AURORA_BEAM
	db 13, FOCUS_ENERGY
	db 15, RAGE
	db 17, RECOVER
	db 19, SWIFT
	db 21, CONFUSE_RAY
	db 23, BUBBLEBEAM
	db 25, PSYBEAM
	db 27, ICY_WIND
	db 29, BARRIER
	db 31, TAKE_DOWN
	db 33, LIGHT_SCREEN
	db 35, WATERFALL
	db 37, PSYCHIC_M
	db 39, ICE_BEAM
	db 41, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

StarmieEvosAttacks:
	db 0 ; no more evolutions
	db 3, HARDEN
	db 5, SUPERSONIC
	db 7, WATER_GUN
	db 9, CONFUSION
	db 11, AURORA_BEAM
	db 13, FOCUS_ENERGY
	db 15, RAGE
	db 17, RECOVER
	db 19, SWIFT
	db 21, CONFUSE_RAY
	db 23, BUBBLEBEAM
	db 25, PSYBEAM
	db 27, ICY_WIND
	db 29, BARRIER
	db 31, TAKE_DOWN
	db 33, LIGHT_SCREEN
	db 35, WATERFALL
	db 37, PSYCHIC_M
	db 39, ICE_BEAM
	db 41, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

MrMimeEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, PSYWAVE
	db 1, DOUBLESLAP
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, CONFUSION
	db 9, FOCUS_ENERGY
	db 11, POUND
	db 13, QUICK_ATTACK
	db 15, MEDITATE
	db 17, SWIFT
	db 19, BATON_PASS
	db 21, CONFUSE_RAY
	db 23, REFLECT
	db 25, PSYBEAM
	db 27, HEADBUTT
	db 29, BARRIER
	db 31, TAKE_DOWN
	db 33, LIGHT_SCREEN
	db 35, PSYCHIC_M
	db 37, AMNESIA
	db 39, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

ScytherEvosAttacks:
	db EVOLVE_LEVEL, 35, SCIZOR
	db 0 ; no more evolutions
	db 1, FURY_CUTTER
	db 1, PECK
	db 1, DOUBLE_KICK
	db 1, RAPID_SPIN
	db 3, LEER
	db 5, HARDEN
	db 7, PIN_MISSILE
	db 9, METAL_CLAW
	db 11, GUST
	db 13, KARATE_CHOP
	db 15, ROCK_THROW
	db 17, FOCUS_ENERGY
	db 19, FURY_SWIPES
	db 21, SWIFT
	db 23, LEECH_LIFE
	db 25, WING_ATTACK
	db 27, STEEL_WING
	db 29, CUT
	db 31, SHARPEN
	db 33, ROCK_SLIDE
	db 35, TWINEEDLE
	db 37, AGILITY
	db 39, IRON_TAIL
	db 41, DRILL_PECK
	db 43, ANCIENTPOWER
	db 45, BODY_SLAM
	db 47, SWORDS_DANCE
	db 50, RAZOR_WIND
	db 0 ; no more level-up moves

JynxEvosAttacks:
	db 0 ; no more evolutions
	db 3, SWEET_KISS
	db 5, LOVELY_KISS
	db 7, AURORA_BEAM
	db 9, CONFUSION
	db 11, QUICK_ATTACK
	db 13, MEDITATE
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, CONFUSE_RAY
	db 21, ATTRACT
	db 23, ICE_PUNCH
	db 25, ICY_WIND
	db 27, PSYBEAM
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, LIGHT_SCREEN
	db 35, ICE_BEAM
	db 37, PSYCHIC_M
	db 39, BODY_SLAM
	db 41, AMNESIA
	db 43, BARRIER
	db 45, PERISH_SONG
	db 50, THRASH
	db 0 ; no more level-up moves

ElectabuzzEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, THUNDERSHOCK
	db 9, COMET_PUNCH
	db 11, LOW_KICK
	db 13, KARATE_CHOP
	db 15, QUICK_ATTACK
	db 17, FOCUS_ENERGY
	db 19, FURY_SWIPES
	db 21, SWIFT
	db 23, THUNDERPUNCH
	db 25, SPARK
	db 27, VITAL_THROW
	db 29, HEADBUTT
	db 31, TAKE_DOWN
	db 33, LIGHT_SCREEN
	db 35, THUNDERBOLT
	db 37, SUBMISSION
	db 39, DIZZY_PUNCH
	db 41, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

MagmarEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, EMBER
	db 9, SMOG
	db 11, SMOKESCREEN
	db 13, MEDITATE
	db 15, BITE
	db 17, FURY_ATTACK
	db 19, POISON_GAS
	db 21, SWIFT
	db 23, CONFUSE_RAY
	db 25, FLAME_WHEEL
	db 27, FIRE_PUNCH
	db 29, ACID
	db 31, HEADBUTT
	db 33, LIGHT_SCREEN
	db 35, FLAMETHROWER
	db 37, SLUDGE
	db 39, BODY_SLAM
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

PinsirEvosAttacks:
	db 0 ; no more evolutions
	db 1, FURY_CUTTER
	db 1, DOUBLE_KICK
	db 1, TACKLE
	db 1, ROCK_SMASH
	db 3, LEER
	db 5, HARDEN
	db 7, PIN_MISSILE
	db 9, COMET_PUNCH
	db 11, KARATE_CHOP
	db 13, ROCK_THROW
	db 15, LOW_KICK
	db 17, FOCUS_ENERGY
	db 19, FURY_ATTACK
	db 21, HORN_ATTACK
	db 23, LEECH_LIFE
	db 25, VITAL_THROW
	db 27, HEADBUTT
	db 29, ROCK_SLIDE
	db 31, SLASH
	db 33, TAKE_DOWN
	db 35, TWINEEDLE
	db 37, SUBMISSION
	db 39, BODY_SLAM
	db 41, ANCIENTPOWER
	db 43, SWORDS_DANCE
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

TaurosEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SAND_ATTACK
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, QUICK_ATTACK
	db 9, ROCK_THROW
	db 11, LOW_KICK
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, DIG
	db 21, HORN_ATTACK
	db 23, HEADBUTT
	db 25, STOMP
	db 27, ROCK_SLIDE
	db 29, SLASH
	db 31, TAKE_DOWN
	db 33, AGILITY
	db 35, BODY_SLAM
	db 37, EARTHQUAKE
	db 39, ANCIENTPOWER
	db 41, SWORDS_DANCE
	db 50, THRASH
	db 0 ; no more level-up moves

MagikarpEvosAttacks:
	db EVOLVE_LEVEL, 20, GYARADOS
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, BUBBLE
	db 1, DRAGONBREATH
	db 3, LEER
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 9, TWISTER
	db 11, QUICK_ATTACK
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, DOUBLESLAP
	db 19, RAGE
	db 21, FLAIL
	db 23, BUBBLEBEAM
	db 25, HEADBUTT
	db 27, SLAM
	db 29, ROCK_SLIDE
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, WATERFALL
	db 37, DRAGON_RAGE
	db 39, BODY_SLAM
	db 41, ANCIENTPOWER
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

GyaradosEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 9, TWISTER
	db 11, QUICK_ATTACK
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, DOUBLESLAP
	db 19, RAGE
	db 21, FLAIL
	db 23, BUBBLEBEAM
	db 25, HEADBUTT
	db 27, SHARPEN
	db 29, SLAM
	db 31, ROCK_SLIDE
	db 33, TAKE_DOWN
	db 35, SCREECH
	db 37, WATERFALL
	db 39, DRAGON_RAGE
	db 41, BODY_SLAM
	db 43, ANCIENTPOWER
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

LaprasEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, PECK
	db 1, BUBBLE
	db 1, POWDER_SNOW
	db 3, DEFENSE_CURL
	db 5, SUPERSONIC
	db 7, WATER_GUN
	db 9, AURORA_BEAM
	db 11, SING
	db 13, FURY_ATTACK
	db 15, RAGE
	db 17, SWIFT
	db 19, HORN_ATTACK
	db 21, CONFUSE_RAY
	db 23, BUBBLEBEAM
	db 25, ICY_WIND
	db 27, HEADBUTT
	db 29, ROCK_SLIDE
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, WATERFALL
	db 37, ICE_BEAM
	db 39, BODY_SLAM
	db 41, ANCIENTPOWER
	db 43, SWORDS_DANCE
	db 45, PERISH_SONG
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

DittoEvosAttacks:
	db 0 ; no more evolutions
	db 1, TRANSFORM
	db 0 ; no more level-up moves

EeveeEvosAttacks:
	db EVOLVE_ITEM, THUNDERSTONE, JOLTEON
	db EVOLVE_ITEM, WATER_STONE, VAPOREON
	db EVOLVE_ITEM, FIRE_STONE, FLAREON
	db EVOLVE_ITEM, SUN_STONE, ESPEON
	db EVOLVE_ITEM, MOON_STONE, UMBREON
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SCRATCH
	db 1, DOUBLE_KICK
	db 1, SAND_ATTACK
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, QUICK_ATTACK
	db 9, LOW_KICK
	db 11, BITE
	db 13, FOCUS_ENERGY
	db 15, CHARM
	db 17, RAGE
	db 19, FURY_SWIPES
	db 21, SWIFT
	db 23, REFLECT
	db 25, HEADBUTT
	db 27, BATON_PASS
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, BODY_SLAM
	db 37, JUMP_KICK
	db 50, THRASH
	db 0 ; no more level-up moves

VaporeonEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 9, POISON_STING
	db 11, SMOG
	db 13, AURORA_BEAM
	db 15, QUICK_ATTACK
	db 17, BITE
	db 19, RAGE
	db 21, BUBBLEBEAM
	db 23, FURY_SWIPES
	db 25, ICY_WIND
	db 27, HEADBUTT
	db 29, ACID
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, WATERFALL
	db 37, ICE_BEAM
	db 39, BODY_SLAM
	db 41, ACID_ARMOR
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

JolteonEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, THUNDERSHOCK
	db 9, KARATE_CHOP
	db 11, PIN_MISSILE
	db 13, QUICK_ATTACK
	db 15, BITE
	db 17, FOCUS_ENERGY
	db 19, SPARK
	db 21, RAGE
	db 23, FURY_SWIPES
	db 25, SWIFT
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, THUNDERBOLT
	db 37, JUMP_KICK
	db 39, TWINEEDLE
	db 41, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

FlareonEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, EMBER
	db 9, ROCK_THROW
	db 11, QUICK_ATTACK
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, FLAME_WHEEL
	db 21, DIG
	db 23, FURY_SWIPES
	db 25, SWIFT
	db 27, HEADBUTT
	db 29, ROCK_SLIDE
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, FLAMETHROWER
	db 37, EARTHQUAKE
	db 39, ANCIENTPOWER
	db 41, BODY_SLAM
	db 43, SWORDS_DANCE
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

PorygonEvosAttacks:
	db EVOLVE_LEVEL, 35, PORYGON2
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, PSYWAVE
	db 1, THUNDER_WAVE
	db 3, HARDEN
	db 5, THUNDERSHOCK
	db 7, CONFUSION
	db 9, QUICK_ATTACK
	db 11, SONICBOOM
	db 13, FOCUS_ENERGY
	db 15, RECOVER
	db 17, REFLECT
	db 19, SWIFT
	db 21, SPARK
	db 23, PSYBEAM
	db 25, HEADBUTT
	db 27, BARRIER
	db 29, TAKE_DOWN
	db 31, AGILITY
	db 33, LIGHT_SCREEN
	db 35, THUNDERBOLT
	db 37, PSYCHIC_M
	db 39, TRI_ATTACK
	db 41, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

OmanyteEvosAttacks:
	db EVOLVE_LEVEL, 40, OMASTAR
	db 0 ; no more evolutions
	db 1, SAND_ATTACK
	db 1, ROLLOUT
	db 1, PECK
	db 1, BUBBLE
	db 3, LEER
	db 5, DEFENSE_CURL
	db 7, ROCK_THROW
	db 9, WATER_GUN
	db 11, WITHDRAW
	db 13, MUD_SLAP
	db 15, SPIKE_CANNON
	db 17, BITE
	db 19, ROCK_SLIDE
	db 21, BUBBLEBEAM
	db 23, CRUNCH
	db 25, DIG
	db 27, HORN_ATTACK
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, ANCIENTPOWER
	db 37, WATERFALL
	db 39, DRILL_PECK
	db 41, EARTHQUAKE
	db 43, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

OmastarEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, DEFENSE_CURL
	db 7, ROCK_THROW
	db 9, WATER_GUN
	db 11, WITHDRAW
	db 13, MUD_SLAP
	db 15, SPIKE_CANNON
	db 17, BITE
	db 19, ROCK_SLIDE
	db 21, BUBBLEBEAM
	db 23, CRUNCH
	db 25, DIG
	db 27, HORN_ATTACK
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, ANCIENTPOWER
	db 37, WATERFALL
	db 39, DRILL_PECK
	db 41, EARTHQUAKE
	db 43, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

KabutoEvosAttacks:
	db EVOLVE_LEVEL, 40, KABUTOPS
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, SAND_ATTACK
	db 1, ROLLOUT
	db 1, FURY_CUTTER
	db 3, LEER
	db 5, HARDEN
	db 7, ROCK_THROW
	db 9, PIN_MISSILE
	db 11, ABSORB
	db 13, RAGE
	db 15, MUD_SLAP
	db 17, ENDURE
	db 19, ROCK_SLIDE
	db 21, LEECH_LIFE
	db 23, DIG
	db 25, MEGA_DRAIN
	db 27, HEADBUTT
	db 29, FURY_SWIPES
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, ANCIENTPOWER
	db 37, TWINEEDLE
	db 39, GIGA_DRAIN
	db 41, EARTHQUAKE
	db 43, BODY_SLAM
	db 45, SWORDS_DANCE
	db 50, THRASH
	db 0 ; no more level-up moves

KabutopsEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, HARDEN
	db 7, ROCK_THROW
	db 9, PIN_MISSILE
	db 11, ABSORB
	db 13, RAGE
	db 15, MUD_SLAP
	db 17, ENDURE
	db 19, ROCK_SLIDE
	db 21, LEECH_LIFE
	db 23, DIG
	db 25, MEGA_DRAIN
	db 27, HEADBUTT
	db 29, FURY_SWIPES
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, ANCIENTPOWER
	db 37, TWINEEDLE
	db 39, GIGA_DRAIN
	db 41, EARTHQUAKE
	db 43, BODY_SLAM
	db 45, SWORDS_DANCE
	db 50, THRASH
	db 0 ; no more level-up moves

AerodactylEvosAttacks:
	db 0 ; no more evolutions
	db 1, PECK
	db 1, SCRATCH
	db 1, ROLLOUT
	db 1, DRAGONBREATH
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, ROCK_THROW
	db 9, TWISTER
	db 11, GUST
	db 13, SONICBOOM
	db 15, BITE
	db 17, RAGE
	db 19, ROCK_SLIDE
	db 21, SLAM
	db 23, CRUNCH
	db 25, WING_ATTACK
	db 27, HORN_ATTACK
	db 29, TAKE_DOWN
	db 31, AGILITY
	db 33, SCREECH
	db 35, ANCIENTPOWER
	db 37, DRAGON_RAGE
	db 39, DRILL_PECK
	db 41, FLAMETHROWER
	db 43, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

SnorlaxEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SCRATCH
	db 1, SAND_ATTACK
	db 3, DEFENSE_CURL
	db 5, POUND
	db 7, LICK
	db 9, FOCUS_ENERGY
	db 11, DOUBLESLAP
	db 13, RAGE
	db 15, BELLY_DRUM
	db 17, SLEEP_TALK
	db 19, FURY_SWIPES
	db 21, HEADBUTT
	db 23, STOMP
	db 25, ROCK_SLIDE
	db 27, REST
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, BODY_SLAM
	db 37, EARTHQUAKE
	db 39, SNORE
	db 41, AMNESIA
	db 50, THRASH
	db 0 ; no more level-up moves

ArticunoEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, PECK
	db 1, POWDER_SNOW
	db 3, LEER
	db 5, GROWL
	db 7, AURORA_BEAM
	db 9, GUST
	db 11, QUICK_ATTACK
	db 13, SONICBOOM
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, ICY_WIND
	db 21, WING_ATTACK
	db 23, FURY_ATTACK
	db 25, SWIFT
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, AGILITY
	db 35, ICE_BEAM
	db 37, DRILL_PECK
	db 39, BODY_SLAM
	db 41, TRI_ATTACK
	db 50, BLIZZARD
	db 0 ; no more level-up moves

ZapdosEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, PECK
	db 1, THUNDER_WAVE
	db 3, LEER
	db 5, GROWL
	db 7, THUNDERSHOCK
	db 9, GUST
	db 11, QUICK_ATTACK
	db 13, SONICBOOM
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, SPARK
	db 21, WING_ATTACK
	db 23, FURY_ATTACK
	db 25, SWIFT
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, AGILITY
	db 35, THUNDERBOLT
	db 37, DRILL_PECK
	db 39, BODY_SLAM
	db 41, TRI_ATTACK
	db 50, THUNDER
	db 0 ; no more level-up moves

MoltresEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, PECK
	db 1, FIRE_SPIN
	db 3, LEER
	db 5, GROWL
	db 7, EMBER
	db 9, GUST
	db 11, QUICK_ATTACK
	db 13, SONICBOOM
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, FLAME_WHEEL
	db 21, WING_ATTACK
	db 23, FURY_ATTACK
	db 25, SWIFT
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, AGILITY
	db 35, FLAMETHROWER
	db 37, DRILL_PECK
	db 39, BODY_SLAM
	db 41, TRI_ATTACK
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

DratiniEvosAttacks:
	db EVOLVE_LEVEL, 30, DRAGONAIR
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, THUNDER_WAVE
	db 1, BUBBLE
	db 1, DRAGONBREATH
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, TWISTER
	db 9, WATER_GUN
	db 11, THUNDERSHOCK
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, SLAM
	db 21, BUBBLEBEAM
	db 23, CRUNCH
	db 25, HORN_ATTACK
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, AGILITY
	db 33, SCREECH
	db 35, DRAGON_RAGE
	db 37, WATERFALL
	db 39, THUNDERBOLT
	db 41, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

DragonairEvosAttacks:
	db EVOLVE_LEVEL, 55, DRAGONITE
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, TWISTER
	db 9, WATER_GUN
	db 11, THUNDERSHOCK
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, SLAM
	db 21, BUBBLEBEAM
	db 23, CRUNCH
	db 25, HORN_ATTACK
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, AGILITY
	db 33, SCREECH
	db 35, DRAGON_RAGE
	db 37, WATERFALL
	db 39, THUNDERBOLT
	db 41, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

DragoniteEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, GUST
	db 7, TWISTER
	db 9, WATER_GUN
	db 11, THUNDERSHOCK
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, SLAM
	db 21, BUBBLEBEAM
	db 23, CRUNCH
	db 25, HORN_ATTACK
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, AGILITY
	db 33, WING_ATTACK
	db 35, DRAGON_RAGE
	db 37, WATERFALL
	db 39, THUNDERBOLT
	db 41, DRILL_PECK
	db 43, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

MewtwoEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, TACKLE
	db 1, PSYWAVE
	db 1, DOUBLE_KICK
	db 3, GROWL
	db 5, LEER
	db 7, CONFUSION
	db 9, COMET_PUNCH
	db 11, KARATE_CHOP
	db 13, LOW_KICK
	db 15, RECOVER
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, PSYBEAM
	db 23, VITAL_THROW
	db 25, FURY_SWIPES
	db 27, SWIFT
	db 29, BARRIER
	db 31, TAKE_DOWN
	db 33, LIGHT_SCREEN
	db 35, PSYCHIC_M
	db 37, SUBMISSION
	db 39, SCREECH
	db 41, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

MewEvosAttacks:
	db 0 ; no more evolutions
	db 1, TRANSFORM
	db 1, SCRATCH
	db 1, PSYWAVE
	db 1, FALSE_SWIPE
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, LICK
	db 9, QUICK_ATTACK
	db 11, MEDITATE
	db 13, FOCUS_ENERGY
	db 15, RECOVER
	db 17, FURY_SWIPES
	db 19, SHADOW_BALL
	db 21, SWIFT
	db 23, CONFUSE_RAY
	db 25, REFLECT
	db 27, BARRIER
	db 29, TAKE_DOWN
	db 31, AGILITY
	db 33, SLASH
	db 35, NIGHT_SHADE
	db 37, BODY_SLAM
	db 39, LIGHT_SCREEN
	db 50, THRASH
	db 0 ; no more level-up moves

ChikoritaEvosAttacks:
	db EVOLVE_LEVEL, 16, BAYLEEF
	db 0 ; no more evolutions
	db 1, VINE_WHIP
	db 1, TACKLE
	db 1, PSYWAVE
	db 3, GROWL
	db 5, LEECH_SEED
	db 7, ABSORB
	db 9, CONFUSION
	db 11, METAL_CLAW
	db 13, REFLECT
	db 15, SYNTHESIS
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, MEGA_DRAIN
	db 25, PSYBEAM
	db 27, CUT
	db 29, TAKE_DOWN
	db 31, LIGHT_SCREEN
	db 33, SLASH
	db 35, RAZOR_LEAF
	db 37, SCREECH
	db 39, PSYCHIC_M
	db 41, IRON_TAIL
	db 43, GIGA_DRAIN
	db 45, BODY_SLAM
	db 47, SAFEGUARD
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

BayleefEvosAttacks:
	db EVOLVE_LEVEL, 36, MEGANIUM
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEECH_SEED
	db 7, ABSORB
	db 9, CONFUSION
	db 11, METAL_CLAW
	db 13, REFLECT
	db 15, SYNTHESIS
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, MEGA_DRAIN
	db 25, PSYBEAM
	db 27, CUT
	db 29, TAKE_DOWN
	db 31, LIGHT_SCREEN
	db 33, SLASH
	db 35, RAZOR_LEAF
	db 37, PSYCHIC_M
	db 39, SCREECH
	db 41, IRON_TAIL
	db 43, GIGA_DRAIN
	db 45, BODY_SLAM
	db 47, SAFEGUARD
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

MeganiumEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEECH_SEED
	db 7, ABSORB
	db 9, CONFUSION
	db 11, METAL_CLAW
	db 13, REFLECT
	db 15, SYNTHESIS
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, MEGA_DRAIN
	db 25, PSYBEAM
	db 27, CUT
	db 29, TAKE_DOWN
	db 31, LIGHT_SCREEN
	db 33, SLASH
	db 35, RAZOR_LEAF
	db 37, PSYCHIC_M
	db 39, SCREECH
	db 41, IRON_TAIL
	db 43, ANCIENTPOWER
	db 45, GIGA_DRAIN
	db 47, BODY_SLAM
	db 49, SAFEGUARD
	db 51, PETAL_DANCE
	db 0 ; no more level-up moves

CyndaquilEvosAttacks:
	db EVOLVE_LEVEL, 14, QUILAVA
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, FIRE_SPIN
	db 1, THIEF
	db 3, LEER
	db 5, GROWL
	db 7, EMBER
	db 9, BITE
	db 11, SMOG
	db 13, SMOKESCREEN
	db 15, QUICK_ATTACK
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, FLAME_WHEEL
	db 25, CRUNCH
	db 27, ACID
	db 29, TAKE_DOWN
	db 31, SWIFT
	db 33, SLASH
	db 35, FLAMETHROWER
	db 37, SCREECH
	db 39, SLUDGE
	db 41, DIZZY_PUNCH
	db 43, BODY_SLAM
	db 45, AMNESIA
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

QuilavaEvosAttacks:
	db EVOLVE_LEVEL, 34, TYPHLOSION
	db 0 ; no more evolutions
	db 3, LEER
	db 5, GROWL
	db 7, EMBER
	db 9, BITE
	db 11, SMOG
	db 13, SMOKESCREEN
	db 15, QUICK_ATTACK
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, FLAME_WHEEL
	db 25, HEADBUTT
	db 27, ACID
	db 29, TAKE_DOWN
	db 31, SWIFT
	db 33, SLASH
	db 35, FLAMETHROWER
	db 37, CRUNCH
	db 39, SLUDGE
	db 41, DIZZY_PUNCH
	db 43, FAINT_ATTACK
	db 45, BODY_SLAM
	db 47, AMNESIA
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

TyphlosionEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, GROWL
	db 7, EMBER
	db 9, BITE
	db 11, SMOG
	db 13, SMOKESCREEN
	db 15, QUICK_ATTACK
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, FLAME_WHEEL
	db 25, HEADBUTT
	db 27, ACID
	db 29, TAKE_DOWN
	db 31, SWIFT
	db 33, SLASH
	db 35, FLAMETHROWER
	db 37, CRUNCH
	db 39, SLUDGE
	db 41, DIZZY_PUNCH
	db 43, NIGHT_SHADE
	db 45, FAINT_ATTACK
	db 47, BODY_SLAM
	db 49, AMNESIA
	db 51, FIRE_BLAST
	db 0 ; no more level-up moves

TotodileEvosAttacks:
	db EVOLVE_LEVEL, 18, CROCONAW
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, BUBBLE
	db 1, DOUBLE_KICK
	db 3, LEER
	db 5, GROWL
	db 7, WATER_GUN
	db 9, LOW_KICK
	db 11, BITE
	db 13, SCARY_FACE
	db 15, QUICK_ATTACK
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, BUBBLEBEAM
	db 25, VITAL_THROW
	db 27, CRUNCH
	db 29, TAKE_DOWN
	db 31, SHARPEN
	db 33, SWIFT
	db 35, WATERFALL
	db 37, SUBMISSION
	db 39, SLASH
	db 41, HEADBUTT
	db 43, FAINT_ATTACK
	db 45, BODY_SLAM
	db 47, SWORDS_DANCE
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

CroconawEvosAttacks:
	db EVOLVE_LEVEL, 38, FERALIGATR
	db 0 ; no more evolutions
	db 3, LEER
	db 5, GROWL
	db 7, WATER_GUN
	db 9, LOW_KICK
	db 11, BITE
	db 13, SCARY_FACE
	db 15, QUICK_ATTACK
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, BUBBLEBEAM
	db 25, VITAL_THROW
	db 27, CRUNCH
	db 29, TAKE_DOWN
	db 31, SHARPEN
	db 33, SWIFT
	db 35, WATERFALL
	db 37, SUBMISSION
	db 39, SLASH
	db 41, HEADBUTT
	db 43, FAINT_ATTACK
	db 45, BODY_SLAM
	db 47, SWORDS_DANCE
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

FeraligatrEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, GROWL
	db 7, WATER_GUN
	db 9, LOW_KICK
	db 11, BITE
	db 13, SCARY_FACE
	db 15, QUICK_ATTACK
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_SWIPES
	db 23, BUBBLEBEAM
	db 25, VITAL_THROW
	db 27, CRUNCH
	db 29, TAKE_DOWN
	db 31, SHARPEN
	db 33, SWIFT
	db 35, WATERFALL
	db 37, SUBMISSION
	db 39, SLASH
	db 41, HEADBUTT
	db 43, DRAGON_RAGE
	db 45, FAINT_ATTACK
	db 47, BODY_SLAM
	db 49, SWORDS_DANCE
	db 51, HYDRO_PUMP
	db 0 ; no more level-up moves
SentretEvosAttacks:
	db EVOLVE_LEVEL, 15, FURRET
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SCRATCH
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, QUICK_ATTACK
	db 9, TAIL_WHIP
	db 11, BITE
	db 13, FOCUS_ENERGY
	db 15, FURY_SWIPES
	db 17, RAGE
	db 19, SWIFT
	db 21, CRUNCH
	db 23, TAKE_DOWN
	db 25, SLASH
	db 27, SCREECH
	db 29, HEADBUTT
	db 31, SLEEP_TALK
	db 33, AGILITY
	db 35, REST
	db 37, BODY_SLAM
	db 39, SNORE
	db 41, AMNESIA
	db 50, THRASH
	db 0 ; no more level-up moves

FurretEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, QUICK_ATTACK
	db 9, TAIL_WHIP
	db 11, BITE
	db 13, FOCUS_ENERGY
	db 15, FURY_SWIPES
	db 17, RAGE
	db 19, SWIFT
	db 21, CRUNCH
	db 23, TAKE_DOWN
	db 25, SLASH
	db 27, SCREECH
	db 29, HEADBUTT
	db 31, SLEEP_TALK
	db 33, AGILITY
	db 35, REST
	db 37, BODY_SLAM
	db 39, SNORE
	db 41, AMNESIA
	db 50, THRASH
	db 0 ; no more level-up moves

HoothootEvosAttacks:
	db EVOLVE_LEVEL, 20, NOCTOWL
	db 0 ; no more evolutions
	db 1, PECK
	db 1, SAND_ATTACK
	db 1, FALSE_SWIPE
	db 1, PSYWAVE
	db 3, GROWL
	db 5, GUST
	db 7, LICK
	db 9, CONFUSION
	db 11, MUD_SLAP
	db 13, REFLECT
	db 15, HYPNOSIS
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_ATTACK
	db 23, WING_ATTACK
	db 25, SHADOW_BALL
	db 27, PSYBEAM
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, SCREECH
	db 37, DRILL_PECK
	db 39, NIGHT_SHADE
	db 41, PSYCHIC_M
	db 43, FAINT_ATTACK
	db 45, BODY_SLAM
	db 50, SKY_ATTACK
	db 0 ; no more level-up moves

NoctowlEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, GUST
	db 7, LICK
	db 9, CONFUSION
	db 11, MUD_SLAP
	db 13, REFLECT
	db 15, HYPNOSIS
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, FURY_ATTACK
	db 23, WING_ATTACK
	db 25, SHADOW_BALL
	db 27, PSYBEAM
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, SCREECH
	db 37, DRILL_PECK
	db 39, NIGHT_SHADE
	db 41, PSYCHIC_M
	db 43, FAINT_ATTACK
	db 45, BODY_SLAM
	db 50, SKY_ATTACK
	db 0 ; no more level-up moves

LedybaEvosAttacks:
	db EVOLVE_LEVEL, 18, LEDIAN
	db 0 ; no more evolutions
	db 1, FURY_CUTTER
	db 1, PSYWAVE
	db 1, DOUBLE_KICK
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, PIN_MISSILE
	db 9, CONFUSION
	db 11, COMET_PUNCH
	db 13, REFLECT
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, LEECH_LIFE
	db 21, PSYBEAM
	db 23, VITAL_THROW
	db 25, BATON_PASS
	db 27, SWIFT
	db 29, TAKE_DOWN
	db 31, LIGHT_SCREEN
	db 33, AGILITY
	db 35, TWINEEDLE
	db 37, PSYCHIC_M
	db 39, SUBMISSION
	db 41, SAFEGUARD
	db 43, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

LedianEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, PIN_MISSILE
	db 9, CONFUSION
	db 11, COMET_PUNCH
	db 13, REFLECT
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, LEECH_LIFE
	db 21, PSYBEAM
	db 23, VITAL_THROW
	db 25, BATON_PASS
	db 27, SWIFT
	db 29, TAKE_DOWN
	db 31, LIGHT_SCREEN
	db 33, AGILITY
	db 35, TWINEEDLE
	db 37, PSYCHIC_M
	db 39, SUBMISSION
	db 41, SAFEGUARD
	db 43, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves
	
SpinarakEvosAttacks:
	db EVOLVE_LEVEL, 22, ARIADOS
	db 0 ; no more evolutions
	db 1, FURY_CUTTER
	db 1, STRING_SHOT
	db 1, THIEF
	db 1, POISON_STING
	db 3, GROWL
	db 5, SCARY_FACE
	db 7, PIN_MISSILE
	db 9, SMOG
	db 11, BITE
	db 13, FOCUS_ENERGY
	db 15, RAGE
	db 17, FURY_SWIPES
	db 19, LEECH_LIFE
	db 21, CRUNCH
	db 23, ACID
	db 25, SPIDER_WEB
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, AGILITY
	db 35, TWINEEDLE
	db 37, FAINT_ATTACK
	db 39, SLUDGE
	db 41, NIGHT_SHADE
	db 43, PSYCHIC_M
	db 45, BODY_SLAM
	db 50, PURSUIT
	db 0 ; no more level-up moves

AriadosEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, SCARY_FACE
	db 7, PIN_MISSILE
	db 9, SMOG
	db 11, BITE
	db 13, FOCUS_ENERGY
	db 15, RAGE
	db 17, FURY_SWIPES
	db 19, LEECH_LIFE
	db 21, CRUNCH
	db 23, ACID
	db 25, SPIDER_WEB
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, AGILITY
	db 35, TWINEEDLE
	db 37, FAINT_ATTACK
	db 39, SLUDGE
	db 41, NIGHT_SHADE
	db 43, PSYCHIC_M
	db 45, BODY_SLAM
	db 50, PURSUIT
	db 0 ; no more level-up moves

CrobatEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, SMOG
	db 9, GUST
	db 11, ABSORB
	db 13, BITE
	db 15, QUICK_ATTACK
	db 17, FURY_SWIPES
	db 19, POISON_GAS
	db 21, CRUNCH
	db 23, ACID
	db 25, WING_ATTACK
	db 27, LEECH_LIFE
	db 29, MEGA_DRAIN
	db 31, SUPER_FANG
	db 33, SCREECH
	db 35, SLUDGE
	db 37, DRILL_PECK
	db 39, GIGA_DRAIN
	db 41, HYPER_FANG
	db 43, BODY_SLAM
	db 45, ACID_ARMOR
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

ChinchouEvosAttacks:
	db EVOLVE_LEVEL, 27, LANTURN
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, THUNDER_WAVE
	db 1, FALSE_SWIPE
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, WATER_GUN
	db 9, THUNDERSHOCK
	db 11, LICK
	db 13, FLAIL
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, BUBBLEBEAM
	db 21, SPARK
	db 23, SHADOW_BALL
	db 25, CONFUSE_RAY
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, AGILITY
	db 35, WATERFALL
	db 37, THUNDERBOLT
	db 39, NIGHT_SHADE
	db 41, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

LanturnEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, SUPERSONIC
	db 7, WATER_GUN
	db 9, THUNDERSHOCK
	db 11, LICK
	db 13, FLAIL
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, BUBBLEBEAM
	db 21, SPARK
	db 23, SHADOW_BALL
	db 25, CONFUSE_RAY
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, AGILITY
	db 35, WATERFALL
	db 37, THUNDERBOLT
	db 39, NIGHT_SHADE
	db 41, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

PichuEvosAttacks:
	db EVOLVE_LEVEL, 25, PIKACHU
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, TACKLE
	db 1, DOUBLE_KICK
	db 1, THUNDER_WAVE
	db 3, CHARM
	db 5, TAIL_WHIP
	db 7, THUNDERSHOCK
	db 9, QUICK_ATTACK
	db 11, KARATE_CHOP
	db 13, SONICBOOM
	db 15, DOUBLE_TEAM
	db 17, FURY_SWIPES
	db 19, SWIFT
	db 21, SPARK
	db 23, THUNDERPUNCH
	db 25, VITAL_THROW
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, THUNDERBOLT
	db 37, DIZZY_PUNCH
	db 39, BODY_SLAM
	db 41, LIGHT_SCREEN
	db 50, THUNDER
	db 0 ; no more level-up moves

CleffaEvosAttacks:
	db EVOLVE_LEVEL, 25, CLEFAIRY
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, ROCK_SMASH
	db 1, PSYWAVE
	db 3, CHARM
	db 5, DEFENSE_CURL
	db 7, CONFUSION
	db 9, SING
	db 11, COMET_PUNCH
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, FURY_SWIPES
	db 19, RECOVER
	db 21, SWIFT
	db 23, REFLECT
	db 25, PSYBEAM
	db 27, VITAL_THROW
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, LIGHT_SCREEN
	db 35, PSYCHIC_M
	db 37, DIZZY_PUNCH
	db 39, BODY_SLAM
	db 41, MOONLIGHT
	db 50, THRASH
	db 0 ; no more level-up moves

IgglybuffEvosAttacks:
	db EVOLVE_LEVEL, 25, JIGGLYPUFF
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SING
	db 3, CHARM
	db 5, DEFENSE_CURL
	db 7, POUND
	db 9, SONICBOOM
	db 11, FOCUS_ENERGY
	db 13, DOUBLESLAP
	db 15, RAGE
	db 17, SWIFT
	db 19, CONFUSE_RAY
	db 21, REFLECT
	db 23, HEADBUTT
	db 25, TAKE_DOWN
	db 27, BARRIER
	db 29, AGILITY
	db 31, LIGHT_SCREEN
	db 33, BODY_SLAM
	db 35, SWORDS_DANCE
	db 37, ACID_ARMOR
	db 50, THRASH
	db 0 ; no more level-up moves

TogepiEvosAttacks:
	db EVOLVE_LEVEL, 35, TOGETIC
	db 0 ; no more evolutions
	db 1, PSYWAVE
	db 1, PECK
	db 1, GROWL
	db 3, CHARM
	db 5, DEFENSE_CURL
	db 7, CONFUSION
	db 9, GUST
	db 11, FOCUS_ENERGY
	db 13, RAGE
	db 15, FURY_ATTACK
	db 17, PSYBEAM
	db 19, WING_ATTACK
	db 21, SWIFT
	db 23, SAFEGUARD
	db 25, TAKE_DOWN
	db 27, SLASH
	db 29, LIGHT_SCREEN
	db 31, AGILITY
	db 33, SCREECH
	db 35, PSYCHIC_M
	db 37, DRILL_PECK
	db 39, BODY_SLAM
	db 50, RAZOR_WIND
	db 0 ; no more level-up moves

TogeticEvosAttacks:
	db 0 ; no more evolutions
	db 3, CHARM
	db 5, DEFENSE_CURL
	db 7, CONFUSION
	db 9, GUST
	db 11, FOCUS_ENERGY
	db 13, RAGE
	db 15, FURY_ATTACK
	db 17, PSYBEAM
	db 19, WING_ATTACK
	db 21, SWIFT
	db 23, SAFEGUARD
	db 25, TAKE_DOWN
	db 27, SLASH
	db 29, LIGHT_SCREEN
	db 31, AGILITY
	db 33, SCREECH
	db 35, PSYCHIC_M
	db 37, DRILL_PECK
	db 39, BODY_SLAM
	db 50, RAZOR_WIND
	db 0 ; no more level-up moves

NatuEvosAttacks:
	db EVOLVE_LEVEL, 25, XATU
	db 0 ; no more evolutions
	db 1, PECK
	db 1, PSYWAVE
	db 1, TACKLE
	db 3, LEER
	db 5, GROWL
	db 7, GUST
	db 9, CONFUSION
	db 11, POUND
	db 13, FOCUS_ENERGY
	db 15, RAGE
	db 17, FURY_ATTACK
	db 19, SWIFT
	db 21, WING_ATTACK
	db 23, PSYBEAM
	db 25, CONFUSE_RAY
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, AGILITY
	db 35, DRILL_PECK
	db 37, PSYCHIC_M
	db 39, NIGHT_SHADE
	db 41, FUTURE_SIGHT
	db 43, BODY_SLAM
	db 50, RAZOR_WIND
	db 0 ; no more level-up moves

XatuEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, GROWL
	db 7, GUST
	db 9, CONFUSION
	db 11, POUND
	db 13, FOCUS_ENERGY
	db 15, RAGE
	db 17, FURY_ATTACK
	db 19, SWIFT
	db 21, WING_ATTACK
	db 23, PSYBEAM
	db 25, CONFUSE_RAY
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, AGILITY
	db 35, DRILL_PECK
	db 37, PSYCHIC_M
	db 39, NIGHT_SHADE
	db 41, FUTURE_SIGHT
	db 43, BODY_SLAM
	db 50, RAZOR_WIND
	db 0 ; no more level-up moves

MareepEvosAttacks:
	db EVOLVE_LEVEL, 16, FLAAFFY
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, THUNDER_WAVE
	db 1, DRAGONBREATH
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, THUNDERSHOCK
	db 9, TWISTER
	db 11, FOCUS_ENERGY
	db 13, RAGE
	db 15, SWIFT
	db 17, SPARK
	db 19, SLAM
	db 21, TAKE_DOWN
	db 23, COTTON_SPORE
	db 25, SLASH
	db 27, SCREECH
	db 29, LIGHT_SCREEN
	db 31, AGILITY
	db 33, HEADBUTT
	db 35, THUNDERBOLT
	db 37, DRAGON_RAGE
	db 39, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

FlaaffyEvosAttacks:
	db EVOLVE_LEVEL, 36, AMPHAROS
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, THUNDERSHOCK
	db 9, TWISTER
	db 11, FOCUS_ENERGY
	db 13, RAGE
	db 15, SWIFT
	db 17, SPARK
	db 19, SLAM
	db 21, TAKE_DOWN
	db 23, COTTON_SPORE
	db 25, SLASH
	db 27, SCREECH
	db 29, LIGHT_SCREEN
	db 31, AGILITY
	db 33, HEADBUTT
	db 35, THUNDERBOLT
	db 37, DRAGON_RAGE
	db 39, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

AmpharosEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, THUNDERSHOCK
	db 9, TWISTER
	db 11, FOCUS_ENERGY
	db 13, RAGE
	db 15, SWIFT
	db 17, SPARK
	db 19, SLAM
	db 21, TAKE_DOWN
	db 23, COTTON_SPORE
	db 25, SLASH
	db 27, SCREECH
	db 29, LIGHT_SCREEN
	db 31, AGILITY
	db 33, HEADBUTT
	db 35, THUNDERBOLT
	db 37, DRAGON_RAGE
	db 39, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

BellossomEvosAttacks:
	db 0 ; no more evolutions
	db 3, SUPERSONIC
	db 5, DEFENSE_CURL
	db 7, ABSORB
	db 11, CONFUSION
	db 13, SMOG
	db 15, POUND
	db 17, GROWTH
	db 19, SWIFT
	db 21, FOCUS_ENERGY
	db 23, MEGA_DRAIN
	db 27, PSYBEAM
	db 29, ACID
	db 31, SLASH
	db 33, SCREECH
	db 35, RAZOR_LEAF
	db 39, PSYCHIC_M
	db 41, GIGA_DRAIN
	db 43, SLUDGE
	db 45, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

MarillEvosAttacks:
	db EVOLVE_LEVEL, 18, AZUMARILL
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, TACKLE
	db 1, ROLLOUT
	db 1, POWDER_SNOW
	db 3, DEFENSE_CURL
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 9, POUND
	db 11, AURORA_BEAM
	db 13, ROCK_THROW
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, DOUBLESLAP
	db 21, BUBBLEBEAM
	db 23, SWIFT
	db 25, ICE_PUNCH
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, WATERFALL
	db 37, BODY_SLAM
	db 39, ICE_BEAM
	db 41, ANCIENTPOWER
	db 43, RAIN_DANCE
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

AzumarillEvosAttacks:
	db 0 ; no more evolutions
	db 3, DEFENSE_CURL
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 9, POUND
	db 11, AURORA_BEAM
	db 13, ROCK_THROW
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, DOUBLESLAP
	db 21, BUBBLEBEAM
	db 23, SWIFT
	db 25, ICE_PUNCH
	db 27, ROCK_SLIDE
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, WATERFALL
	db 37, BODY_SLAM
	db 39, ICE_BEAM
	db 41, ANCIENTPOWER
	db 43, RAIN_DANCE
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

SudowoodoEvosAttacks:
	db 0 ; no more evolutions
	db 1, ROLLOUT
	db 1, ROCK_SMASH
	db 1, TACKLE
	db 1, SAND_ATTACK
	db 3, FLAIL
	db 5, DEFENSE_CURL
	db 7, ROCK_THROW
	db 9, LOW_KICK
	db 11, MUD_SLAP
	db 13, COMET_PUNCH
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, DOUBLESLAP
	db 21, ROCK_SLIDE
	db 23, VITAL_THROW
	db 25, DIG
	db 27, SWIFT
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, ANCIENTPOWER
	db 37, SUBMISSION
	db 39, DIZZY_PUNCH
	db 41, EARTHQUAKE
	db 43, FAINT_ATTACK
	db 45, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

PolitoedEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 11, CONFUSION
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, SWIFT
	db 21, CONFUSE_RAY
	db 23, BUBBLEBEAM
	db 27, PSYBEAM
	db 29, ICE_PUNCH
	db 31, TAKE_DOWN
	db 33, SCREECH
	db 35, WATERFALL
	db 37, AMNESIA
	db 39, PSYCHIC_M
	db 41, BODY_SLAM
	db 43, ICE_BEAM
	db 45, PERISH_SONG
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

HoppipEvosAttacks:
	db EVOLVE_LEVEL, 16, SKIPLOOM
	db 0 ; no more evolutions
	db 1, SPLASH
	db 1, VINE_WHIP
	db 1, PECK
	db 1, SYNTHESIS
	db 3, TAIL_WHIP
	db 5, LEECH_SEED
	db 7, ABSORB
	db 9, GUST
	db 11, FOCUS_ENERGY
	db 13, POUND
	db 15, COTTON_SPORE
	db 17, SWIFT
	db 19, MEGA_DRAIN
	db 21, WING_ATTACK
	db 23, TAKE_DOWN
	db 25, SCREECH
	db 27, SUNNY_DAY
	db 29, SWEET_SCENT
	db 31, BATON_PASS
	db 33, AGILITY
	db 35, RAZOR_LEAF
	db 37, DRILL_PECK
	db 39, GIGA_DRAIN
	db 41, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

SkiploomEvosAttacks:
	db EVOLVE_LEVEL, 36, JUMPLUFF
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, LEECH_SEED
	db 7, ABSORB
	db 9, GUST
	db 11, FOCUS_ENERGY
	db 13, POUND
	db 15, COTTON_SPORE
	db 17, SWIFT
	db 19, MEGA_DRAIN
	db 21, WING_ATTACK
	db 23, TAKE_DOWN
	db 25, SCREECH
	db 27, SUNNY_DAY
	db 29, SWEET_SCENT
	db 31, BATON_PASS
	db 33, AGILITY
	db 35, RAZOR_LEAF
	db 37, DRILL_PECK
	db 39, GIGA_DRAIN
	db 41, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

JumpluffEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, LEECH_SEED
	db 7, ABSORB
	db 9, GUST
	db 11, FOCUS_ENERGY
	db 13, POUND
	db 15, COTTON_SPORE
	db 17, SWIFT
	db 19, MEGA_DRAIN
	db 21, WING_ATTACK
	db 23, TAKE_DOWN
	db 25, SCREECH
	db 27, SUNNY_DAY
	db 29, SWEET_SCENT
	db 31, BATON_PASS
	db 33, AGILITY
	db 35, RAZOR_LEAF
	db 37, DRILL_PECK
	db 39, GIGA_DRAIN
	db 41, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

AipomEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, ROCK_SMASH
	db 1, SAND_ATTACK
	db 1, THIEF
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, QUICK_ATTACK
	db 9, MACH_PUNCH
	db 11, MUD_SLAP
	db 13, BITE
	db 15, BEAT_UP
	db 17, BATON_PASS
	db 19, FOCUS_ENERGY
	db 21, FURY_SWIPES
	db 23, VITAL_THROW
	db 25, CRUNCH
	db 27, SWIFT
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, AGILITY
	db 37, BODY_SLAM
	db 39, DIZZY_PUNCH
	db 41, FAINT_ATTACK
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

SunkernEvosAttacks:
	db EVOLVE_LEVEL, 35, SUNFLORA
	db 0 ; no more evolutions
	db 1, VINE_WHIP
	db 1, FIRE_SPIN
	db 1, SAND_ATTACK
	db 1, PSYWAVE
	db 3, GROWTH
	db 5, LEECH_SEED
	db 7, ABSORB
	db 9, EMBER
	db 11, CONFUSION
	db 13, MUD_SLAP
	db 15, FOCUS_ENERGY
	db 17, SWEET_SCENT
	db 19, SUNNY_DAY
	db 21, MEGA_DRAIN
	db 23, FLAME_WHEEL
	db 25, PSYBEAM
	db 27, TAKE_DOWN
	db 29, SCREECH
	db 31, SYNTHESIS
	db 33, SAFEGUARD
	db 35, RAZOR_LEAF
	db 37, FLAMETHROWER
	db 39, PSYCHIC_M
	db 41, GIGA_DRAIN
	db 43, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

SunfloraEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWTH
	db 5, LEECH_SEED
	db 7, ABSORB
	db 9, EMBER
	db 11, CONFUSION
	db 13, MUD_SLAP
	db 15, FOCUS_ENERGY
	db 17, SWEET_SCENT
	db 19, SUNNY_DAY
	db 21, MEGA_DRAIN
	db 23, FLAME_WHEEL
	db 25, PSYBEAM
	db 27, TAKE_DOWN
	db 29, SCREECH
	db 31, SYNTHESIS
	db 33, SAFEGUARD
	db 35, RAZOR_LEAF
	db 37, FLAMETHROWER
	db 39, PSYCHIC_M
	db 41, GIGA_DRAIN
	db 43, BODY_SLAM
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves

YanmaEvosAttacks:
	db 0 ; no more evolutions
	db 1, FURY_CUTTER
	db 1, DRAGONBREATH
	db 1, PECK
	db 1, TACKLE
	db 3, FORESIGHT
	db 5, QUICK_ATTACK
	db 7, PIN_MISSILE
	db 9, TWISTER
	db 11, GUST
	db 13, SONICBOOM
	db 15, DOUBLE_TEAM
	db 17, SUPERSONIC
	db 19, LEECH_LIFE
	db 21, SLAM
	db 23, WING_ATTACK
	db 25, SWIFT
	db 27, STEEL_WING
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, AGILITY
	db 35, TWINEEDLE
	db 37, DRAGON_RAGE
	db 39, DRILL_PECK
	db 41, IRON_TAIL
	db 43, LIGHT_SCREEN
	db 45, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

WooperEvosAttacks:
	db EVOLVE_LEVEL, 20, QUAGSIRE
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, SAND_ATTACK
	db 1, ROLLOUT
	db 1, TACKLE
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, WATER_GUN
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, FOCUS_ENERGY
	db 15, FURY_SWIPES
	db 17, SWIFT
	db 19, BUBBLEBEAM
	db 21, DIG
	db 23, ROCK_SLIDE
	db 25, DOUBLE_TEAM
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, SAFEGUARD
	db 35, WATERFALL
	db 37, EARTHQUAKE
	db 39, AMNESIA
	db 41, ANCIENTPOWER
	db 43, RAIN_DANCE
	db 45, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

QuagsireEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, WATER_GUN
	db 9, MUD_SLAP
	db 11, ROCK_THROW
	db 13, FOCUS_ENERGY
	db 15, FURY_SWIPES
	db 17, SWIFT
	db 19, BUBBLEBEAM
	db 21, DIG
	db 23, ROCK_SLIDE
	db 25, DOUBLE_TEAM
	db 27, TAKE_DOWN
	db 29, SLASH
	db 31, SCREECH
	db 33, SAFEGUARD
	db 35, WATERFALL
	db 37, EARTHQUAKE
	db 39, AMNESIA
	db 41, ANCIENTPOWER
	db 43, RAIN_DANCE
	db 45, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

EspeonEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, CONFUSION
	db 9, ABSORB
	db 11, PIN_MISSILE
	db 13, QUICK_ATTACK
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, PSYBEAM
	db 21, MEGA_DRAIN
	db 23, LEECH_LIFE
	db 25, FURY_SWIPES
	db 27, HEADBUTT
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, PSYCHIC_M
	db 37, RAZOR_LEAF
	db 39, TWINEEDLE
	db 41, BODY_SLAM
	db 43, MORNING_SUN
	db 50, THRASH
	db 0 ; no more level-up moves

UmbreonEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, BITE
	db 9, SMOG
	db 11, LICK
	db 13, QUICK_ATTACK
	db 15, FOCUS_ENERGY
	db 17, RAGE
	db 19, CRUNCH
	db 21, ACID
	db 23, SHADOW_BALL
	db 25, FURY_SWIPES
	db 27, HEADBUTT
	db 29, SWAGGER
	db 31, TAKE_DOWN
	db 33, SLASH
	db 35, SCREECH
	db 37, FAINT_ATTACK
	db 39, SLUDGE
	db 41, NIGHT_SHADE
	db 43, BODY_SLAM
	db 45, MOONLIGHT
	db 50, PURSUIT
	db 0 ; no more level-up moves

MurkrowEvosAttacks:
	db 0 ; no more evolutions
	db 1, PECK
	db 1, THIEF
	db 1, SCRATCH
	db 1, SAND_ATTACK
	db 3, GROWL
	db 5, LEER
	db 7, BITE
	db 9, QUICK_ATTACK
	db 11, GUST
	db 13, FOCUS_ENERGY
	db 15, FURY_SWIPES
	db 17, FURY_ATTACK
	db 19, CRUNCH
	db 21, WING_ATTACK
	db 23, SWIFT
	db 25, MEAN_LOOK
	db 27, SWAGGER
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, AGILITY
	db 37, FAINT_ATTACK
	db 39, DRILL_PECK
	db 41, NIGHT_SHADE
	db 43, BODY_SLAM
	db 50, PURSUIT
	db 0 ; no more level-up moves

SlowkingEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, WATER_GUN
	db 11, CONFUSION
	db 13, BITE
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, FURY_SWIPES
	db 21, SWIFT
	db 23, BUBBLEBEAM
	db 27, PSYBEAM
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, WATERFALL
	db 37, PSYCHIC_M
	db 39, AMNESIA
	db 41, CURSE
	db 43, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

MisdreavusEvosAttacks:
	db 0 ; no more evolutions
	db 1, FALSE_SWIPE
	db 1, THIEF
	db 1, TACKLE
	db 1, LEER
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, LICK
	db 9, BITE
	db 11, QUICK_ATTACK
	db 13, SWIFT
	db 15, RECOVER
	db 17, HEADBUTT
	db 19, CONFUSE_RAY
	db 21, DOUBLE_TEAM
	db 23, SHADOW_BALL
	db 25, MEAN_LOOK
	db 27, CRUNCH
	db 29, LIGHT_SCREEN
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, NIGHT_SHADE
	db 37, PAIN_SPLIT
	db 39, FAINT_ATTACK
	db 41, CURSE
	db 43, BODY_SLAM
	db 45, PERISH_SONG
	db 50, THRASH
	db 0 ; no more level-up moves

UnownEvosAttacks:
	db 0 ; no more evolutions
	db 1, HIDDEN_POWER
	db 1, PSYWAVE
	db 1, TACKLE
	db 1, FALSE_SWIPE
	db 3, HARDEN
	db 5, LEER
	db 7, CONFUSION
	db 9, LICK
	db 11, SONICBOOM
	db 13, KINESIS
	db 15, RECOVER
	db 17, REFLECT
	db 19, SWIFT
	db 21, CONFUSE_RAY
	db 23, PSYBEAM
	db 25, SHADOW_BALL
	db 27, DOUBLE_TEAM
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, PSYCHIC_M
	db 37, NIGHT_SHADE
	db 39, AMNESIA
	db 41, FUTURE_SIGHT
	db 43, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

WobbuffetEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, FALSE_SWIPE
	db 1, DOUBLE_KICK
	db 3, GROWL
	db 5, LEER
	db 7, LICK
	db 9, MACH_PUNCH
	db 11, POUND
	db 13, FOCUS_ENERGY
	db 15, DOUBLESLAP
	db 17, SWIFT
	db 19, SHADOW_BALL
	db 21, CONFUSE_RAY
	db 23, VITAL_THROW
	db 25, DOUBLE_TEAM
	db 27, COMET_PUNCH
	db 29, TAKE_DOWN
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, NIGHT_SHADE
	db 37, PAIN_SPLIT
	db 39, SUBMISSION
	db 41, CURSE
	db 43, BODY_SLAM
	db 45, DESTINY_BOND
	db 47, SAFEGUARD
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

GirafarigEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, DRAGONBREATH
	db 1, THIEF
	db 3, GROWL
	db 5, TAIL_WHIP
	db 7, TWISTER
	db 9, BITE
	db 11, QUICK_ATTACK
	db 13, FOCUS_ENERGY
	db 15, STOMP
	db 17, SWIFT
	db 19, SLAM
	db 21, CRUNCH
	db 23, HEADBUTT
	db 25, DOUBLE_TEAM
	db 27, SCREECH
	db 29, TAKE_DOWN
	db 31, BATON_PASS
	db 33, AGILITY
	db 35, DRAGON_RAGE
	db 37, FAINT_ATTACK
	db 39, SWORDS_DANCE
	db 41, BODY_SLAM
	db 50, PURSUIT
	db 0 ; no more level-up moves

PinecoEvosAttacks:
	db EVOLVE_LEVEL, 31, FORRETRESS
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, FURY_CUTTER
	db 1, VINE_WHIP
	db 1, RAPID_SPIN
	db 3, HARDEN
	db 5, DEFENSE_CURL
	db 7, PIN_MISSILE
	db 9, ABSORB
	db 11, METAL_CLAW
	db 13, FOCUS_ENERGY
	db 15, TAKE_DOWN
	db 17, SWIFT
	db 19, LEECH_LIFE
	db 21, MEGA_DRAIN
	db 23, CUT
	db 25, DOUBLE_TEAM
	db 27, BIDE
	db 29, SCREECH
	db 31, SLASH
	db 33, LIGHT_SCREEN
	db 35, TWINEEDLE
	db 37, RAZOR_LEAF
	db 39, IRON_TAIL
	db 41, CURSE
	db 43, SPIKES
	db 45, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

ForretressEvosAttacks:
	db 0 ; no more evolutions
	db 3, HARDEN
	db 5, DEFENSE_CURL
	db 7, PIN_MISSILE
	db 9, ABSORB
	db 11, METAL_CLAW
	db 13, FOCUS_ENERGY
	db 15, TAKE_DOWN
	db 17, SWIFT
	db 19, LEECH_LIFE
	db 21, MEGA_DRAIN
	db 23, CUT
	db 25, DOUBLE_TEAM
	db 27, BIDE
	db 29, SCREECH
	db 31, SLASH
	db 33, LIGHT_SCREEN
	db 35, TWINEEDLE
	db 37, RAZOR_LEAF
	db 39, IRON_TAIL
	db 41, CURSE
	db 43, SPIKES
	db 45, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

DunsparceEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SAND_ATTACK
	db 1, DRAGONBREATH
	db 1, ROLLOUT
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, MUD_SLAP
	db 9, TWISTER
	db 11, ROCK_THROW
	db 13, BITE
	db 15, GLARE
	db 17, SWIFT
	db 19, DIG
	db 21, SLAM
	db 23, CRUNCH
	db 25, ROCK_SLIDE
	db 27, DOUBLE_TEAM
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, EARTHQUAKE
	db 37, DRAGON_RAGE
	db 39, ANCIENTPOWER
	db 41, CURSE
	db 43, BODY_SLAM
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

GligarEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, POISON_STING
	db 1, PECK
	db 1, SAND_ATTACK
	db 3, LEER
	db 5, HARDEN
	db 7, SMOG
	db 9, GUST
	db 11, MUD_SLAP
	db 13, BITE
	db 15, QUICK_ATTACK
	db 17, SWIFT
	db 19, ACID
	db 21, WING_ATTACK
	db 23, DIG
	db 25, CRUNCH
	db 27, DOUBLE_TEAM
	db 29, SLASH
	db 31, AGILITY
	db 33, SCREECH
	db 35, SLUDGE
	db 37, DRILL_PECK
	db 39, EARTHQUAKE
	db 41, CURSE
	db 43, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

SteelixEvosAttacks:
	db 0 ; no more evolutions
	db 3, SUPERSONIC
	db 5, DEFENSE_CURL
	db 7, ROCK_THROW
	db 9, TWISTER
	db 11, METAL_CLAW
	db 13, MUD_SLAP
	db 15, BITE
	db 17, RAGE
	db 19, DIG
	db 21, SWIFT
	db 23, ROCK_SLIDE
	db 25, SLAM
	db 27, HORN_ATTACK
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, ANCIENTPOWER
	db 37, DRAGON_RAGE
	db 39, IRON_TAIL
	db 41, EARTHQUAKE
	db 43, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

SnubbullEvosAttacks:
	db EVOLVE_LEVEL, 23, GRANBULL
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, THIEF
	db 1, DOUBLE_KICK
	db 1, SCARY_FACE
	db 3, CHARM
	db 5, TAIL_WHIP
	db 7, LOW_KICK
	db 9, BITE
	db 11, LICK
	db 13, POUND
	db 15, FOCUS_ENERGY
	db 17, SWIFT
	db 19, HEADBUTT
	db 21, VITAL_THROW
	db 23, CRUNCH
	db 25, FURY_SWIPES
	db 27, DOUBLE_TEAM
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SCREECH
	db 35, SUBMISSION
	db 37, FAINT_ATTACK
	db 39, STRENGTH
	db 41, CURSE
	db 43, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

GranbullEvosAttacks:
	db 0 ; no more evolutions
	db 3, CHARM
	db 5, TAIL_WHIP
	db 7, LOW_KICK
	db 9, BITE
	db 11, LICK
	db 13, POUND
	db 15, FOCUS_ENERGY
	db 17, SWIFT
	db 19, HEADBUTT
	db 21, VITAL_THROW
	db 23, CRUNCH
	db 25, FURY_SWIPES
	db 27, SHARPEN
	db 29, DOUBLE_TEAM
	db 31, SWAGGER
	db 33, TAKE_DOWN
	db 35, SLASH
	db 37, SCREECH
	db 39, SUBMISSION
	db 41, FAINT_ATTACK
	db 43, STRENGTH
	db 45, CURSE
	db 47, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

QwilfishEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, BUBBLE
	db 1, POISON_STING
	db 1, THIEF
	db 3, MINIMIZE
	db 5, HARDEN
	db 7, WATER_GUN
	db 9, SMOG
	db 11, PIN_MISSILE
	db 13, BITE
	db 15, FOCUS_ENERGY
	db 17, SWIFT
	db 19, BUBBLEBEAM
	db 21, ACID
	db 23, CRUNCH
	db 25, DOUBLE_TEAM
	db 27, TAKE_DOWN
	db 29, SCREECH
	db 31, AGILITY
	db 33, LIGHT_SCREEN
	db 35, WATERFALL
	db 37, SLUDGE
	db 39, FAINT_ATTACK
	db 41, CURSE
	db 43, SPIKES
	db 45, BODY_SLAM
	db 50, SLUDGE_BOMB
	db 0 ; no more level-up moves

ScizorEvosAttacks:
	db 0 ; no more evolutions
	db 3, LEER
	db 5, HARDEN
	db 7, PIN_MISSILE
	db 9, METAL_CLAW
	db 11, GUST
	db 13, KARATE_CHOP
	db 15, ROCK_THROW
	db 17, FOCUS_ENERGY
	db 19, FURY_SWIPES
	db 21, SWIFT
	db 23, LEECH_LIFE
	db 25, WING_ATTACK
	db 27, STEEL_WING
	db 29, CUT
	db 31, SHARPEN
	db 33, ROCK_SLIDE
	db 35, TWINEEDLE
	db 37, IRON_TAIL
	db 39, DRILL_PECK
	db 41, ANCIENTPOWER
	db 43, BODY_SLAM
	db 45, SWORDS_DANCE
	db 50, RAZOR_WIND
	db 0 ; no more level-up moves

ShuckleEvosAttacks:
	db 0 ; no more evolutions
	db 1, FURY_CUTTER
	db 1, ROLLOUT
	db 1, SAND_ATTACK
	db 1, WITHDRAW
	db 3, HARDEN
	db 5, DEFENSE_CURL
	db 7, PIN_MISSILE
	db 9, ROCK_THROW
	db 11, MUD_SLAP
	db 13, SWEET_SCENT
	db 15, FOCUS_ENERGY
	db 17, SWIFT
	db 19, LEECH_LIFE
	db 21, BIDE
	db 23, ROCK_SLIDE
	db 25, DIG
	db 27, DOUBLE_TEAM
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, SLEEP_TALK
	db 35, REST
	db 37, ANCIENTPOWER
	db 39, EARTHQUAKE
	db 41, CURSE
	db 43, ACID_ARMOR
	db 45, BODY_SLAM
	db 47, SNORE
	db 50, THRASH
	db 0 ; no more level-up moves

HeracrossEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, FURY_CUTTER
	db 1, DOUBLE_KICK
	db 1, PECK
	db 3, LEER
	db 5, HARDEN
	db 7, PIN_MISSILE
	db 9, LOW_KICK
	db 11, GUST
	db 13, ENDURE
	db 15, FOCUS_ENERGY
	db 17, SWIFT
	db 19, LEECH_LIFE
	db 21, VITAL_THROW
	db 23, WING_ATTACK
	db 25, HORN_ATTACK
	db 27, BIDE
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, AGILITY
	db 35, SUBMISSION
	db 37, TWINEEDLE
	db 39, DRILL_PECK
	db 41, CURSE
	db 43, BODY_SLAM
	db 50, MEGAHORN
	db 0 ; no more level-up moves

SneaselEvosAttacks:
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, THIEF
	db 1, POWDER_SNOW
	db 1, RAPID_SPIN
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, BITE
	db 9, AURORA_BEAM
	db 11, METAL_CLAW
	db 13, QUICK_ATTACK
	db 15, BEAT_UP
	db 17, SWIFT
	db 19, CRUNCH
	db 21, ICE_PUNCH
	db 23, CUT
	db 25, FURY_SWIPES
	db 27, SHARPEN
	db 29, SLASH
	db 31, SCREECH
	db 33, SWAGGER
	db 35, AGILITY
	db 37, TAKE_DOWN
	db 39, ICE_BEAM
	db 41, FAINT_ATTACK
	db 43, IRON_TAIL
	db 45, CURSE
	db 47, BODY_SLAM
	db 50, PURSUIT
	db 0 ; no more level-up moves

TeddiursaEvosAttacks:
	db EVOLVE_LEVEL, 30, URSARING
	db 0 ; no more evolutions
	db 1, SCRATCH
	db 1, DOUBLE_KICK
	db 1, THIEF
	db 1, LEER
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, LOW_KICK
	db 9, BITE
	db 11, LICK
	db 13, FURY_SWIPES
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, VITAL_THROW
	db 21, CRUNCH
	db 23, TAKE_DOWN
	db 25, SLASH
	db 27, SLEEP_TALK
	db 29, REST
	db 31, SCREECH
	db 33, SUBMISSION
	db 35, FAINT_ATTACK
	db 37, STRENGTH
	db 39, BODY_SLAM
	db 41, CURSE
	db 43, SNORE
	db 50, THRASH
	db 0 ; no more level-up moves

UrsaringEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, LOW_KICK
	db 9, BITE
	db 11, LICK
	db 13, FURY_SWIPES
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, VITAL_THROW
	db 21, CRUNCH
	db 23, TAKE_DOWN
	db 25, SLASH
	db 27, SLEEP_TALK
	db 29, REST
	db 31, SCREECH
	db 33, SUBMISSION
	db 35, FAINT_ATTACK
	db 37, STRENGTH
	db 39, BODY_SLAM
	db 41, CURSE
	db 43, SNORE
	db 50, THRASH
	db 0 ; no more level-up moves

SlugmaEvosAttacks:
	db EVOLVE_LEVEL, 22, MAGCARGO
	db 0 ; no more evolutions
	db 1, FIRE_SPIN
	db 1, ROLLOUT
	db 1, SAND_ATTACK
	db 1, HARDEN
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, EMBER
	db 9, ROCK_THROW
	db 11, SMOG
	db 13, MUD_SLAP
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, FLAME_WHEEL
	db 21, SLASH
	db 23, ROCK_SLIDE
	db 25, DIG
	db 27, SUNNY_DAY
	db 29, DOUBLE_TEAM
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, FLAMETHROWER
	db 37, ANCIENTPOWER
	db 39, AMNESIA
	db 41, CURSE
	db 43, ACID_ARMOR
	db 45, BODY_SLAM
	db 47, EARTHQUAKE
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

MagcargoEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, EMBER
	db 9, ROCK_THROW
	db 11, SMOG
	db 13, MUD_SLAP
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, FLAME_WHEEL
	db 21, SLASH
	db 23, ROCK_SLIDE
	db 25, DIG
	db 27, SUNNY_DAY
	db 29, DOUBLE_TEAM
	db 31, SCREECH
	db 33, LIGHT_SCREEN
	db 35, FLAMETHROWER
	db 37, ANCIENTPOWER
	db 39, AMNESIA
	db 41, CURSE
	db 43, ACID_ARMOR
	db 45, BODY_SLAM
	db 47, EARTHQUAKE
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

SwinubEvosAttacks:
	db EVOLVE_LEVEL, 33, PILOSWINE
	db 0 ; no more evolutions
	db 1, POWDER_SNOW
	db 1, SAND_ATTACK
	db 1, DOUBLE_KICK
	db 1, ENDURE
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, AURORA_BEAM
	db 9, MUD_SLAP
	db 11, LOW_KICK
	db 13, FOCUS_ENERGY
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, ICY_WIND
	db 21, DIG
	db 23, VITAL_THROW
	db 25, SLASH
	db 27, DOUBLE_TEAM
	db 29, LIGHT_SCREEN
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, ICE_BEAM
	db 37, EARTHQUAKE
	db 39, SWORDS_DANCE
	db 41, CURSE
	db 43, SUBMISSION
	db 45, BODY_SLAM
	db 47, DRILL_PECK
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

PiloswineEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, AURORA_BEAM
	db 9, MUD_SLAP
	db 11, LOW_KICK
	db 13, FOCUS_ENERGY
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, ICY_WIND
	db 21, DIG
	db 23, VITAL_THROW
	db 25, SLASH
	db 27, DOUBLE_TEAM
	db 29, LIGHT_SCREEN
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, ICE_BEAM
	db 37, EARTHQUAKE
	db 39, SWORDS_DANCE
	db 41, CURSE
	db 43, SUBMISSION
	db 45, BODY_SLAM
	db 47, DRILL_PECK
	db 50, MAGNITUDE
	db 0 ; no more level-up moves

CorsolaEvosAttacks:
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, ROLLOUT
	db 1, POWDER_SNOW
	db 1, HARDEN
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, WATER_GUN
	db 9, ROCK_THROW
	db 11, AURORA_BEAM
	db 13, SPIKE_CANNON
	db 15, RECOVER
	db 17, SWIFT
	db 19, BUBBLEBEAM
	db 21, ROCK_SLIDE
	db 23, ICY_WIND
	db 25, HEADBUTT
	db 27, RAIN_DANCE
	db 29, DOUBLE_TEAM
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, WATERFALL
	db 37, ANCIENTPOWER
	db 39, AMNESIA
	db 41, CURSE
	db 43, ICE_BEAM
	db 45, BODY_SLAM
	db 47, SAFEGUARD
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

RemoraidEvosAttacks:
	db EVOLVE_LEVEL, 25, OCTILLERY
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, RAPID_SPIN
	db 1, TACKLE
	db 1, LOCK_ON
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, WATER_GUN
	db 9, METAL_CLAW
	db 11, AURORA_BEAM
	db 13, SUPERSONIC
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, DOUBLE_TEAM
	db 23, BUBBLEBEAM
	db 25, CUT
	db 27, ICY_WIND
	db 29, RAIN_DANCE
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, OCTAZOOKA
	db 37, IRON_TAIL
	db 39, ICE_BEAM
	db 41, CURSE
	db 43, FAINT_ATTACK
	db 45, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

OctilleryEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, WATER_GUN
	db 9, METAL_CLAW
	db 11, AURORA_BEAM
	db 13, SUPERSONIC
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, DOUBLE_TEAM
	db 23, BUBBLEBEAM
	db 25, CUT
	db 27, ICY_WIND
	db 29, RAIN_DANCE
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, OCTAZOOKA
	db 37, IRON_TAIL
	db 39, ICE_BEAM
	db 41, CURSE
	db 43, FAINT_ATTACK
	db 45, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

DelibirdEvosAttacks:
	db 0 ; no more evolutions
	db 1, PRESENT
	db 1, POWDER_SNOW
	db 1, PECK
	db 1, ROLLOUT
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, AURORA_BEAM
	db 9, GUST
	db 11, ROCK_THROW
	db 13, QUICK_ATTACK
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, DOUBLE_TEAM
	db 23, ICY_WIND
	db 25, WING_ATTACK
	db 27, ROCK_SLIDE
	db 29, LIGHT_SCREEN
	db 31, AGILITY
	db 33, TAKE_DOWN
	db 35, ICE_BEAM
	db 37, DRILL_PECK
	db 39, SWORDS_DANCE
	db 41, CURSE
	db 43, ANCIENTPOWER
	db 45, BODY_SLAM
	db 50, RAZOR_WIND
	db 0 ; no more level-up moves

MantineEvosAttacks:
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, PECK
	db 1, DRAGONBREATH
	db 1, SUPERSONIC
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, WATER_GUN
	db 9, GUST
	db 11, TWISTER
	db 13, SWIFT
	db 15, HEADBUTT
	db 17, SLASH
	db 19, DOUBLE_TEAM
	db 21, LIGHT_SCREEN
	db 23, BUBBLEBEAM
	db 25, WING_ATTACK
	db 27, SLAM
	db 29, RAIN_DANCE
	db 31, AGILITY
	db 33, TAKE_DOWN
	db 35, WATERFALL
	db 37, DRILL_PECK
	db 39, DRAGON_RAGE
	db 41, CURSE
	db 43, AMNESIA
	db 45, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

SkarmoryEvosAttacks:
	db 0 ; no more evolutions
	db 1, PECK
	db 1, RAPID_SPIN
	db 1, SAND_ATTACK
	db 1, THIEF
	db 3, LEER
	db 5, FOCUS_ENERGY
	db 7, METAL_CLAW
	db 9, GUST
	db 11, BITE
	db 13, MUD_SLAP
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, DOUBLE_TEAM
	db 23, STEEL_WING
	db 25, WING_ATTACK
	db 27, CRUNCH
	db 29, LIGHT_SCREEN
	db 31, AGILITY
	db 33, TAKE_DOWN
	db 35, IRON_TAIL
	db 37, DRILL_PECK
	db 39, SWORDS_DANCE
	db 41, CURSE
	db 43, SPIKES
	db 45, BODY_SLAM
	db 47, FAINT_ATTACK
	db 50, RAZOR_WIND
	db 0 ; no more level-up moves

HoundourEvosAttacks:
	db EVOLVE_LEVEL, 24, HOUNDOOM
	db 0 ; no more evolutions
	db 1, FIRE_SPIN
	db 1, THIEF
	db 1, SAND_ATTACK
	db 1, LEER
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, EMBER
	db 9, BITE
	db 11, SMOKESCREEN
	db 13, MUD_SLAP
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, DOUBLE_TEAM
	db 23, CRUNCH
	db 25, FLAME_WHEEL
	db 27, DIG
	db 29, SWAGGER
	db 31, SUNNY_DAY
	db 33, AGILITY
	db 35, TAKE_DOWN
	db 37, FAINT_ATTACK
	db 39, FLAMETHROWER
	db 41, AMNESIA
	db 43, CURSE
	db 45, EARTHQUAKE
	db 47, BODY_SLAM
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

HoundoomEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, EMBER
	db 9, BITE
	db 11, SMOKESCREEN
	db 13, MUD_SLAP
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, DOUBLE_TEAM
	db 23, CRUNCH
	db 25, FLAME_WHEEL
	db 27, DIG
	db 29, SWAGGER
	db 31, SUNNY_DAY
	db 33, AGILITY
	db 35, TAKE_DOWN
	db 37, FAINT_ATTACK
	db 39, FLAMETHROWER
	db 41, AMNESIA
	db 43, CURSE
	db 45, EARTHQUAKE
	db 47, BODY_SLAM
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

KingdraEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, WATER_GUN
	db 9, TWISTER
	db 11, AURORA_BEAM
	db 13, SONICBOOM
	db 15, SMOKESCREEN
	db 17, FOCUS_ENERGY
	db 19, RAGE
	db 21, SWIFT
	db 23, BUBBLEBEAM
	db 25, ICY_WIND
	db 27, SLAM
	db 29, TAKE_DOWN
	db 31, AGILITY
	db 33, SLASH
	db 35, ICE_BEAM
	db 37, DRAGON_RAGE
	db 39, WATERFALL
	db 41, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

PhanpyEvosAttacks:
	db EVOLVE_LEVEL, 25, DONPHAN
	db 0 ; no more evolutions
	db 1, SAND_ATTACK
	db 1, RAPID_SPIN
	db 1, ROLLOUT
	db 1, DOUBLE_KICK
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, MUD_SLAP
	db 9, METAL_CLAW
	db 11, LOW_KICK
	db 13, ENDURE
	db 15, FOCUS_ENERGY
	db 17, FLAIL
	db 19, HEADBUTT
	db 21, SLASH
	db 23, DIG
	db 25, CUT
	db 27, VITAL_THROW
	db 29, DOUBLE_TEAM
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, EARTHQUAKE
	db 37, IRON_TAIL
	db 39, SWORDS_DANCE
	db 41, CURSE
	db 43, SUBMISSION
	db 45, DRILL_PECK
	db 47, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

DonphanEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, DEFENSE_CURL
	db 7, MUD_SLAP
	db 9, METAL_CLAW
	db 11, LOW_KICK
	db 13, ENDURE
	db 15, FOCUS_ENERGY
	db 17, FLAIL
	db 19, HEADBUTT
	db 21, SLASH
	db 23, DIG
	db 25, CUT
	db 27, VITAL_THROW
	db 29, DOUBLE_TEAM
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, EARTHQUAKE
	db 37, IRON_TAIL
	db 39, SWORDS_DANCE
	db 41, CURSE
	db 43, SUBMISSION
	db 45, DRILL_PECK
	db 47, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

Porygon2EvosAttacks:
	db 0 ; no more evolutions
	db 3, HARDEN
	db 5, THUNDERSHOCK
	db 7, CONFUSION
	db 9, QUICK_ATTACK
	db 11, SONICBOOM
	db 13, FOCUS_ENERGY
	db 15, RECOVER
	db 17, REFLECT
	db 19, SWIFT
	db 21, SPARK
	db 23, PSYBEAM
	db 25, HEADBUTT
	db 27, BARRIER
	db 29, TAKE_DOWN
	db 31, AGILITY
	db 33, LIGHT_SCREEN
	db 35, THUNDERBOLT
	db 37, PSYCHIC_M
	db 39, TRI_ATTACK
	db 41, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

StantlerEvosAttacks:
	db 0 ; no more evolutions
	db 1, FALSE_SWIPE
	db 1, PSYWAVE
	db 1, TACKLE
	db 1, SAND_ATTACK
	db 3, GROWL
	db 5, HYPNOSIS
	db 7, LICK
	db 9, CONFUSION
	db 11, MUD_SLAP
	db 13, STOMP
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, LIGHT_SCREEN
	db 23, SHADOW_BALL
	db 25, PSYBEAM
	db 27, DOUBLE_TEAM
	db 29, REFLECT
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, NIGHT_SHADE
	db 37, PSYCHIC_M
	db 39, AMNESIA
	db 41, CURSE
	db 43, BODY_SLAM
	db 45, DESTINY_BOND
	db 50, THRASH
	db 0 ; no more level-up moves

SmeargleEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, VINE_WHIP
	db 1, SAND_ATTACK
	db 1, TAIL_WHIP
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, POUND
	db 9, ABSORB
	db 11, MUD_SLAP
	db 13, QUICK_ATTACK
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, LIGHT_SCREEN
	db 23, MEGA_DRAIN
	db 25, DIG
	db 27, DOUBLE_TEAM
	db 29, REFLECT
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, RAZOR_LEAF
	db 37, EARTHQUAKE
	db 39, SWORDS_DANCE
	db 41, CURSE
	db 43, ACID_ARMOR
	db 45, BODY_SLAM
	db 50, THRASH
	db 0 ; no more level-up moves

TyrogueEvosAttacks:
	db EVOLVE_STAT, 35, ATK_LT_DEF, HITMONCHAN
	db EVOLVE_STAT, 35, ATK_GT_DEF, HITMONLEE
	db EVOLVE_STAT, 35, ATK_EQ_DEF, HITMONTOP
	db 0 ; no more evolutions
	db 1, RAPID_SPIN
	db 1, DOUBLE_KICK
	db 1, TACKLE
	db 1, ROCK_SMASH
	db 3, GROWL
	db 5, LEER
	db 7, COMET_PUNCH
	db 9, LOW_KICK
	db 11, MACH_PUNCH
	db 13, MEDITATE
	db 15, TRIPLE_KICK
	db 17, FOCUS_ENERGY
	db 19, DOUBLESLAP
	db 21, RAGE
	db 23, VITAL_THROW
	db 25, ROLLING_KICK
	db 27, FIRE_PUNCH
	db 29, THUNDERPUNCH
	db 31, ICE_PUNCH
	db 33, AGILITY
	db 35, SUBMISSION
	db 37, JUMP_KICK
	db 39, DIZZY_PUNCH
	db 41, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

HitmontopEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, LEER
	db 7, COMET_PUNCH
	db 9, LOW_KICK
	db 11, MACH_PUNCH
	db 13, MEDITATE
	db 15, TRIPLE_KICK
	db 17, FOCUS_ENERGY
	db 19, DOUBLESLAP
	db 21, RAGE
	db 23, VITAL_THROW
	db 25, ROLLING_KICK
	db 27, FIRE_PUNCH
	db 29, THUNDERPUNCH
	db 31, ICE_PUNCH
	db 33, AGILITY
	db 35, SUBMISSION
	db 37, JUMP_KICK
	db 39, DIZZY_PUNCH
	db 41, BODY_SLAM
	db 50, SEISMIC_TOSS
	db 0 ; no more level-up moves

SmoochumEvosAttacks:
	db EVOLVE_LEVEL, 35, JYNX
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, PSYWAVE
	db 1, POWDER_SNOW
	db 3, SWEET_KISS
	db 5, LOVELY_KISS
	db 7, AURORA_BEAM
	db 9, CONFUSION
	db 11, QUICK_ATTACK
	db 13, MEDITATE
	db 15, DOUBLESLAP
	db 17, RAGE
	db 19, CONFUSE_RAY
	db 21, ATTRACT
	db 23, ICE_PUNCH
	db 25, ICY_WIND
	db 27, PSYBEAM
	db 29, TAKE_DOWN
	db 31, SLASH
	db 33, LIGHT_SCREEN
	db 35, ICE_BEAM
	db 37, PSYCHIC_M
	db 39, BODY_SLAM
	db 41, AMNESIA
	db 43, BARRIER
	db 45, PERISH_SONG
	db 50, THRASH
	db 0 ; no more level-up moves

ElekidEvosAttacks:
	db EVOLVE_LEVEL, 35, ELECTABUZZ
	db 0 ; no more evolutions
	db 1, DOUBLE_KICK
	db 1, TACKLE
	db 1, THUNDER_WAVE
	db 1, ROCK_SMASH
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, THUNDERSHOCK
	db 9, COMET_PUNCH
	db 11, LOW_KICK
	db 13, KARATE_CHOP
	db 15, QUICK_ATTACK
	db 17, FOCUS_ENERGY
	db 19, FURY_SWIPES
	db 21, SWIFT
	db 23, THUNDERPUNCH
	db 25, SPARK
	db 27, VITAL_THROW
	db 29, HEADBUTT
	db 31, TAKE_DOWN
	db 33, LIGHT_SCREEN
	db 35, THUNDERBOLT
	db 37, SUBMISSION
	db 39, DIZZY_PUNCH
	db 41, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

MagbyEvosAttacks:
	db EVOLVE_LEVEL, 35, MAGMAR
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, SCRATCH
	db 1, FIRE_SPIN
	db 1, POISON_STING
	db 3, TAIL_WHIP
	db 5, LEER
	db 7, EMBER
	db 9, SMOG
	db 11, SMOKESCREEN
	db 13, MEDITATE
	db 15, BITE
	db 17, FURY_ATTACK
	db 19, POISON_GAS
	db 21, SWIFT
	db 23, CONFUSE_RAY
	db 25, FLAME_WHEEL
	db 27, FIRE_PUNCH
	db 29, ACID
	db 31, HEADBUTT
	db 33, LIGHT_SCREEN
	db 35, FLAMETHROWER
	db 37, SLUDGE
	db 39, BODY_SLAM
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

MiltankEvosAttacks:
	db 0 ; no more evolutions
	db 1, TACKLE
	db 1, ROLLOUT
	db 1, ROCK_SMASH
	db 1, TAIL_WHIP
	db 3, DEFENSE_CURL
	db 5, FOCUS_ENERGY
	db 7, POUND
	db 9, ROCK_THROW
	db 11, LOW_KICK
	db 13, SLASH
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, MILK_DRINK
	db 21, LIGHT_SCREEN
	db 23, STOMP
	db 25, ROCK_SLIDE
	db 27, VITAL_THROW
	db 29, DOUBLE_TEAM
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, BODY_SLAM
	db 37, ANCIENTPOWER
	db 39, SWORDS_DANCE
	db 41, CURSE
	db 43, HEAL_BELL
	db 45, SUBMISSION
	db 50, THRASH
	db 0 ; no more level-up moves

BlisseyEvosAttacks:
	db 0 ; no more evolutions
	db 3, TAIL_WHIP
	db 5, DEFENSE_CURL
	db 7, POUND
	db 9, CONFUSION
	db 11, FOCUS_ENERGY
	db 13, DOUBLESLAP
	db 15, SING
	db 17, SOFTBOILED
	db 19, SWIFT
	db 21, CONFUSE_RAY
	db 23, REFLECT
	db 25, PSYBEAM
	db 27, HEADBUTT
	db 29, BARRIER
	db 31, TAKE_DOWN
	db 33, LIGHT_SCREEN
	db 35, BODY_SLAM
	db 37, PSYCHIC_M
	db 50, THRASH
	db 0 ; no more level-up moves

RaikouEvosAttacks:
	db 0 ; no more evolutions
	db 1, THUNDER_WAVE
	db 1, THIEF
	db 1, DRAGONBREATH
	db 1, LEER
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, THUNDERSHOCK
	db 9, BITE
	db 11, TWISTER
	db 13, QUICK_ATTACK
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, REFLECT
	db 23, SPARK
	db 25, CRUNCH
	db 27, SLAM
	db 29, LIGHT_SCREEN
	db 31, SWAGGER
	db 33, TAKE_DOWN
	db 35, THUNDERBOLT
	db 37, FAINT_ATTACK
	db 39, SWORDS_DANCE
	db 41, CURSE
	db 43, DRAGON_RAGE
	db 45, BODY_SLAM
	db 50, THUNDER
	db 0 ; no more level-up moves

EnteiEvosAttacks:
	db 0 ; no more evolutions
	db 1, FIRE_SPIN
	db 1, SAND_ATTACK
	db 1, ROCK_SMASH
	db 1, LEER
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, EMBER
	db 9, MUD_SLAP
	db 11, LOW_KICK
	db 13, BITE
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, STOMP
	db 21, LIGHT_SCREEN
	db 23, FLAME_WHEEL
	db 25, DIG
	db 27, VITAL_THROW
	db 29, SUNNY_DAY
	db 31, SCARY_FACE
	db 33, TAKE_DOWN
	db 35, FLAMETHROWER
	db 37, EARTHQUAKE
	db 39, AMNESIA
	db 41, CURSE
	db 43, SUBMISSION
	db 45, BODY_SLAM
	db 50, FIRE_BLAST
	db 0 ; no more level-up moves

SuicuneEvosAttacks:
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, FALSE_SWIPE
	db 1, RAPID_SPIN
	db 1, LEER
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, WATER_GUN
	db 9, METAL_CLAW
	db 11, GUST
	db 13, LICK
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, LIGHT_SCREEN
	db 23, BUBBLEBEAM
	db 25, CUT
	db 27, SHADOW_BALL
	db 29, RAIN_DANCE
	db 31, AGILITY
	db 33, TAKE_DOWN
	db 35, WATERFALL
	db 37, IRON_TAIL
	db 39, SAFEGUARD
	db 41, CURSE
	db 43, NIGHT_SHADE
	db 45, BODY_SLAM
	db 50, HYDRO_PUMP
	db 0 ; no more level-up moves

LarvitarEvosAttacks:
	db EVOLVE_LEVEL, 30, PUPITAR
	db 0 ; no more evolutions
	db 1, ROLLOUT
	db 1, SAND_ATTACK
	db 1, THIEF
	db 1, LEER
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, ROCK_THROW
	db 9, MUD_SLAP
	db 11, BITE
	db 13, SCARY_FACE
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, LIGHT_SCREEN
	db 23, ROCK_SLIDE
	db 25, DIG
	db 27, CRUNCH
	db 29, SANDSTORM
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, ANCIENTPOWER
	db 37, EARTHQUAKE
	db 39, SWORDS_DANCE
	db 41, CURSE
	db 43, FAINT_ATTACK
	db 45, BODY_SLAM
	db 50, PURSUIT
	db 0 ; no more level-up moves

PupitarEvosAttacks:
	db EVOLVE_LEVEL, 55, TYRANITAR
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, ROCK_THROW
	db 9, MUD_SLAP
	db 11, BITE
	db 13, SCARY_FACE
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, LIGHT_SCREEN
	db 23, ROCK_SLIDE
	db 25, DIG
	db 27, CRUNCH
	db 29, SANDSTORM
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, SWAGGER
	db 37, ANCIENTPOWER
	db 39, EARTHQUAKE
	db 41, SWORDS_DANCE
	db 43, CURSE
	db 45, FAINT_ATTACK
	db 47, BODY_SLAM
	db 50, PURSUIT
	db 0 ; no more level-up moves

TyranitarEvosAttacks:
	db 0 ; no more evolutions
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, ROCK_THROW
	db 9, MUD_SLAP
	db 11, BITE
	db 13, SCARY_FACE
	db 15, SWIFT
	db 17, HEADBUTT
	db 19, SLASH
	db 21, LIGHT_SCREEN
	db 23, ROCK_SLIDE
	db 25, DIG
	db 27, CRUNCH
	db 29, SANDSTORM
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, ANCIENTPOWER
	db 37, SWAGGER
	db 39, EARTHQUAKE
	db 41, SWORDS_DANCE
	db 43, CURSE
	db 45, FAINT_ATTACK
	db 47, BODY_SLAM
	db 50, PURSUIT
	db 0 ; no more level-up moves

LugiaEvosAttacks:
	db 0 ; no more evolutions
	db 1, BUBBLE
	db 1, THIEF
	db 1, PECK
	db 1, LEER
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, WATER_GUN
	db 9, BITE
	db 11, GUST
	db 13, QUICK_ATTACK
	db 15, RECOVER
	db 17, SWIFT
	db 19, HEADBUTT
	db 21, SLASH
	db 23, BUBBLEBEAM
	db 25, WING_ATTACK
	db 27, CRUNCH
	db 29, RAIN_DANCE
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, WATERFALL
	db 37, FAINT_ATTACK
	db 39, ACID_ARMOR
	db 41, CURSE
	db 43, SAFEGUARD
	db 45, BODY_SLAM
	db 50, AEROBLAST
	db 0 ; no more level-up moves

HoOhEvosAttacks:
	db 0 ; no more evolutions
	db 1, FIRE_SPIN
	db 1, PSYWAVE
	db 1, PECK
	db 1, LEER
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, EMBER
	db 9, CONFUSION
	db 11, GUST
	db 13, QUICK_ATTACK
	db 15, RECOVER
	db 17, SWIFT
	db 19, HEADBUTT
	db 21, LIGHT_SCREEN
	db 23, FLAME_WHEEL
	db 25, PSYBEAM
	db 27, WING_ATTACK
	db 29, SUNNY_DAY
	db 31, AGILITY
	db 33, TAKE_DOWN
	db 35, FLAMETHROWER
	db 37, PSYCHIC_M
	db 39, AMNESIA
	db 41, CURSE
	db 43, DRILL_PECK
	db 45, BODY_SLAM
	db 50, SACRED_FIRE
	db 0 ; no more level-up moves

CelebiEvosAttacks:
	db 0 ; no more evolutions
	db 1, VINE_WHIP
	db 1, FALSE_SWIPE
	db 1, PSYWAVE
	db 1, LEECH_SEED
	db 3, GROWL
	db 5, FOCUS_ENERGY
	db 7, ABSORB
	db 9, CONFUSION
	db 11, LICK
	db 13, QUICK_ATTACK
	db 15, RECOVER
	db 17, SWIFT
	db 19, HEADBUTT
	db 21, LIGHT_SCREEN
	db 23, MEGA_DRAIN
	db 25, PSYBEAM
	db 27, SHADOW_BALL
	db 29, BATON_PASS
	db 31, SCREECH
	db 33, TAKE_DOWN
	db 35, RAZOR_LEAF
	db 37, FUTURE_SIGHT
	db 39, SWORDS_DANCE
	db 41, CURSE
	db 43, HEAL_BELL
	db 45, PERISH_SONG
	db 47, NIGHT_SHADE
	db 50, PETAL_DANCE
	db 0 ; no more level-up moves
