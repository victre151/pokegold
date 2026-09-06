# Habitat-driven generator for data/wild/johto_grass.asm
# Sources: FireRed habitat list (Grassland/Forest/Cave/Mountain/Urban/Water's-edge/Sea/Rough)
#          + pokered wild style (diverse slots; Rattata where scavengers belong, never a wall)
# Locked rares kept as previously agreed.
$ErrorActionPreference = 'Stop'
$root = 'C:\Users\Victre\Desktop\pokegold'
$out = Join-Path $root 'data\wild\johto_grass.asm'

function Spread-Levels([int]$lo, [int]$hi) {
    if ($hi -le $lo) { return @($lo) * 7 }
    $step = [double]($hi - $lo) / 6.0
    0..6 | ForEach-Object { [int]($lo + [math]::Round($step * $_)) }
}

function Emit-GrassBlock([string]$name, [int]$rm, [int]$rd, [int]$rn, [int]$lo, [int]$hi, [array]$morn, [array]$day, [array]$nite) {
    $lv = Spread-Levels $lo $hi
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.AppendLine("`tdef_grass_wildmons $name")
    [void]$sb.AppendLine("`tdb $rm percent, $rd percent, $rn percent ; encounter rates: morn/day/nite")
    foreach ($period in @('morn','day','nite')) {
        $mons = switch ($period) { 'morn' { $morn } 'day' { $day } 'nite' { $nite } }
        [void]$sb.AppendLine("`t; $period")
        for ($i = 0; $i -lt 7; $i++) { [void]$sb.AppendLine("`tdb $($lv[$i]), $($mons[$i])") }
    }
    [void]$sb.AppendLine("`tend_grass_wildmons")
    [void]$sb.AppendLine()
    return $sb.ToString()
}

function Emit-GoldSilverBlock([string]$name, [int]$rm, [int]$rd, [int]$rn, [int]$lo, [int]$hi,
    [array]$goldM, [array]$goldD, [array]$goldN, [array]$silverM, [array]$silverD, [array]$silverN) {
    $lv = Spread-Levels $lo $hi
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.AppendLine("`tdef_grass_wildmons $name")
    [void]$sb.AppendLine("`tdb $rm percent, $rd percent, $rn percent ; encounter rates: morn/day/nite")
    [void]$sb.AppendLine("`tIF DEF(_GOLD)")
    foreach ($period in @(@('morn',$goldM), @('day',$goldD), @('nite',$goldN))) {
        [void]$sb.AppendLine("`t; $($period[0])")
        for ($i = 0; $i -lt 7; $i++) { [void]$sb.AppendLine("`tdb $($lv[$i]), $($period[1][$i])") }
    }
    [void]$sb.AppendLine("`tELIF DEF(_SILVER)")
    foreach ($period in @(@('morn',$silverM), @('day',$silverD), @('nite',$silverN))) {
        [void]$sb.AppendLine("`t; $($period[0])")
        for ($i = 0; $i -lt 7; $i++) { [void]$sb.AppendLine("`tdb $($lv[$i]), $($period[1][$i])") }
    }
    [void]$sb.AppendLine("`tENDC")
    [void]$sb.AppendLine("`tend_grass_wildmons")
    [void]$sb.AppendLine()
    return $sb.ToString()
}

$lines = New-Object System.Collections.Generic.List[string]
$lines.Add('; Johto Pokemon in grass')
$lines.Add('; Habitats (FR/LG Pokedex): grassland / forest / waters-edge / sea / cave / mountain / rough / urban')
$lines.Add('; Style: pokered diversity — theme commons in slots 1-3, habitat fillers mid, rares in 6-7')
$lines.Add('; Level bands (story visit order, johto_level_curve plan):')
$lines.Add(';   Act1 R29-31/Sprout 3-5 | Act2 R32/Union/Well/Ruins 7-13 | Act3 Ilex/R34-35 11-14')
$lines.Add(';   Act4 R36-37/Burned 17-21 | Act5 R38-41/Whirl 25-29 | Act6 Lighthouse 29-33')
$lines.Add(';   Act7 R43/Lake/HQ 31-34 | Act8 Ice/R42-44/Mortar/Den 41-44 | Act9 VR/Silver 45-51')
$lines.Add('')
$lines.Add('JohtoGrassWildMons:')
$lines.Add('')

# =============================================================================
# SPROUT TOWER — urban/abandoned wooden tower (pokered Tower/Mansion scavengers)
# Rattata (grassland scavenger in buildings) + Bellsprout (tower theme) + Gastly nite
# =============================================================================
$stM = @('RATTATA','BELLSPROUT','RATTATA','HOOTHOOT','BELLSPROUT','HOOTHOOT','BELLSPROUT')
$stD = @('RATTATA','BELLSPROUT','RATTATA','HOOTHOOT','BELLSPROUT','HOOTHOOT','BELLSPROUT')
$stN = @('GASTLY','GASTLY','RATTATA','HOOTHOOT','GASTLY','SPINARAK','GASTLY')
$lines.Add((Emit-GrassBlock 'SPROUT_TOWER_2F' 2 2 2 3 5 $stM $stD $stN))
$lines.Add((Emit-GrassBlock 'SPROUT_TOWER_3F' 2 2 2 4 6 $stM $stD $stN))

# =============================================================================
# TIN TOWER — sacred tower @48-51: evolved ghosts/psychics (no Gastly/Natu basics)
# =============================================================================
function Emit-TinTower([int]$floor) {
    $lo = 48 + [int](($floor - 2) * 0.5)
    $hi = [Math]::Min(51, $lo + 3)
    $m = @('HAUNTER','HAUNTER','XATU','HAUNTER','MISDREAVUS','XATU','XATU')
    $d = @('HAUNTER','HAUNTER','XATU','HAUNTER','XATU','XATU','MISDREAVUS')
    $n = @('HAUNTER','MISDREAVUS','HAUNTER','MISDREAVUS','MURKROW','MURKROW','GENGAR')
    return Emit-GrassBlock "TIN_TOWER_${floor}F" 2 2 2 $lo $hi $m $d $n
}
for ($f = 2; $f -le 9; $f++) { $lines.Add((Emit-TinTower $f)) }

# =============================================================================
# BURNED TOWER — Act 4 @17-21: Raticate from lv20+; Magmar/Koffing
# =============================================================================
$bt1 = @('RATTATA','KOFFING','ZUBAT','RATTATA','KOFFING','RATICATE','MAGMAR')
$lines.Add((Emit-GrassBlock 'BURNED_TOWER_1F' 4 4 4 17 21 $bt1 $bt1 $bt1))
$btB1 = @('KOFFING','RATTATA','MAGMAR','ZUBAT','KOFFING','MAGBY','MAGBY')
$lines.Add((Emit-GrassBlock 'BURNED_TOWER_B1F' 6 6 6 17 21 $btB1 $btB1 $btB1))

# =============================================================================
# NATIONAL PARK — forest / grassland park: bugs, Sunkern, birds, Pineco
# =============================================================================
$npBlock = @"
	def_grass_wildmons NATIONAL_PARK
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	IF DEF(_GOLD)
	; morn
	db 11, CATERPIE
	db 11, METAPOD
	db 12, CATERPIE
	db 13, PIDGEY
	db 13, SUNKERN
	db 14, PARAS
	db 14, PINECO
	; day
	db 11, CATERPIE
	db 11, METAPOD
	db 12, SUNKERN
	db 13, PIDGEY
	db 13, SUNKERN
	db 14, PARAS
	db 14, PINECO
	ELIF DEF(_SILVER)
	; morn
	db 11, WEEDLE
	db 11, KAKUNA
	db 12, WEEDLE
	db 13, PIDGEY
	db 13, SUNKERN
	db 14, PARAS
	db 14, PINECO
	; day
	db 11, WEEDLE
	db 11, KAKUNA
	db 12, SUNKERN
	db 13, PIDGEY
	db 13, SUNKERN
	db 14, PARAS
	db 14, PINECO
	ENDC
	; nite
	db 11, HOOTHOOT
	db 11, SPINARAK
	db 12, HOOTHOOT
	db 13, VENONAT
	db 13, HOOTHOOT
	db 14, PARAS
	db 14, VENONAT
	end_grass_wildmons

"@
$lines.Add($npBlock)

# =============================================================================
# RUINS OF ALPH — Act 2 @7-10 (with Union Cave): Natu only; no Xatu below lv25
# =============================================================================
$ruM = @('NATU','NATU','SMEARGLE','NATU','NATU','SMEARGLE','NATU')
$ruN = @('NATU','HOOTHOOT','SMEARGLE','NATU','NATU','SMEARGLE','NATU')
$lines.Add((Emit-GrassBlock 'RUINS_OF_ALPH_OUTSIDE' 4 4 4 7 10 $ruM $ruM $ruN))

$lines.Add(@"
	def_grass_wildmons RUINS_OF_ALPH_INNER_CHAMBER
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	; day
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	; nite
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	db 5, UNOWN
	end_grass_wildmons

"@)

# =============================================================================
# UNION CAVE — cave + waters-edge: rocks, bats, Wooper; Togepi+Cyndaquil rare 1F
# =============================================================================
$ugG = @('GEODUDE','SANDSHREW','ZUBAT','WOOPER','ONIX','TOGEPI','CYNDAQUIL')
$ugS = @('GEODUDE','ZUBAT','ZUBAT','WOOPER','ONIX','TOGEPI','CYNDAQUIL')
$lines.Add((Emit-GoldSilverBlock 'UNION_CAVE_1F' 6 6 6 7 10 $ugG $ugG $ugG $ugS $ugS $ugS))
$ub1G = @('GEODUDE','SANDSHREW','ZUBAT','ONIX','WOOPER','ONIX','GLIGAR')
$ub1S = @('GEODUDE','ZUBAT','ZUBAT','ONIX','WOOPER','ONIX','GLIGAR')
$lines.Add((Emit-GoldSilverBlock 'UNION_CAVE_B1F' 6 6 6 8 11 $ub1G $ub1G $ub1G $ub1S $ub1S $ub1S))
# =============================================================================
# UNION CAVE B2F @8-11: still basic cave stage (Golbat rare only)
# SLOWPOKE WELL B2F @19-23: Slowbro appearing; Golbat over Zubat spam
# =============================================================================
$ub2 = @('ZUBAT','ZUBAT','GEODUDE','ONIX','WOOPER','ONIX','GLIGAR')
$lines.Add((Emit-GrassBlock 'UNION_CAVE_B2F' 4 4 4 8 11 $ub2 $ub2 $ub2))

$sw1 = @('ZUBAT','SLOWPOKE','ZUBAT','SLOWPOKE','ZUBAT','SLOWPOKE','WOOPER')
$lines.Add((Emit-GrassBlock 'SLOWPOKE_WELL_B1F' 2 2 2 7 10 $sw1 $sw1 $sw1))
$sw2 = @('GOLBAT','SLOWPOKE','GOLBAT','SLOWPOKE','SLOWPOKE','SLOWPOKE','SLOWKING')
$lines.Add((Emit-GrassBlock 'SLOWPOKE_WELL_B2F' 2 2 2 9 13 $sw2 $sw2 $sw2))

# =============================================================================
# ILEX FOREST — forest: bugs/plants/bats; Pichu+Chikorita rare
# =============================================================================
$ilex = @"
	def_grass_wildmons ILEX_FOREST
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	IF DEF(_GOLD)
	; morn
	db 11, CATERPIE
	db 11, METAPOD
	db 12, CATERPIE
	db 13, PARAS
	db 13, ODDISH
	db 13, PICHU
	db 14, CHIKORITA
	; day
	db 11, CATERPIE
	db 11, METAPOD
	db 12, METAPOD
	db 13, PARAS
	db 13, ODDISH
	db 13, PICHU
	db 14, CHIKORITA
	ELIF DEF(_SILVER)
	; morn
	db 11, WEEDLE
	db 11, KAKUNA
	db 12, WEEDLE
	db 13, PARAS
	db 13, ODDISH
	db 13, PICHU
	db 14, CHIKORITA
	; day
	db 11, WEEDLE
	db 11, KAKUNA
	db 12, KAKUNA
	db 13, PARAS
	db 13, ODDISH
	db 13, PICHU
	db 14, CHIKORITA
	ENDC
	; nite
	db 11, ODDISH
	db 11, ZUBAT
	db 12, ODDISH
	db 13, PARAS
	db 13, ZUBAT
	db 13, PICHU
	db 14, CHIKORITA
	end_grass_wildmons

"@
$lines.Add($ilex)

# =============================================================================
# MT. MORTAR — Act 8 @41-44 (Route 42): fully evolved cave mons
# =============================================================================
$mmO = @('GOLBAT','MACHOKE','GRAVELER','MACHOKE','GOLBAT','GRAVELER','MACHOKE')
$lines.Add((Emit-GrassBlock 'MOUNT_MORTAR_1F_OUTSIDE' 6 6 6 41 44 $mmO $mmO $mmO))
$mmI = @('GRAVELER','MACHOKE','GOLBAT','MACHOKE','GRAVELER','GOLBAT','TYROGUE')
$lines.Add((Emit-GrassBlock 'MOUNT_MORTAR_1F_INSIDE' 6 6 6 41 44 $mmI $mmI $mmI))
$mm2 = @('GRAVELER','MACHOKE','GOLBAT','MACHOKE','GRAVELER','MACHOKE','SHUCKLE')
$lines.Add((Emit-GrassBlock 'MOUNT_MORTAR_2F_INSIDE' 6 6 6 41 44 $mm2 $mm2 $mm2))
$mmB = @('GRAVELER','MACHOKE','GOLBAT','GRAVELER','MACHOKE','GOLBAT','SHUCKLE')
$lines.Add((Emit-GrassBlock 'MOUNT_MORTAR_B1F' 6 6 6 41 44 $mmB $mmB $mmB))

# =============================================================================
# ICE PATH @41-44: Piloswine (Swinub evo@33), Golbat, Jynx; Smoochum rare baby
# =============================================================================
function Emit-IcePathBlock([string]$name) {
    $igM = @('PILOSWINE','GOLBAT','PILOSWINE','JYNX','GOLBAT','SMOOCHUM','JYNX')
    $igD = @('PILOSWINE','GOLBAT','PILOSWINE','JYNX','JYNX','SMOOCHUM','JYNX')
    $igN = @('PILOSWINE','GOLBAT','PILOSWINE','JYNX','GOLBAT','SMOOCHUM','JYNX')
    $isM = @('PILOSWINE','GOLBAT','DELIBIRD','PILOSWINE','JYNX','SMOOCHUM','JYNX')
    $isD = @('PILOSWINE','GOLBAT','DELIBIRD','PILOSWINE','JYNX','SMOOCHUM','JYNX')
    $isN = @('PILOSWINE','GOLBAT','DELIBIRD','PILOSWINE','GOLBAT','SMOOCHUM','JYNX')
    return Emit-GoldSilverBlock $name 2 2 2 41 44 $igM $igD $igN $isM $isD $isN
}
foreach ($ip in @('ICE_PATH_1F','ICE_PATH_B1F','ICE_PATH_B2F_MAHOGANY_SIDE','ICE_PATH_B2F_BLACKTHORN_SIDE','ICE_PATH_B3F')) {
    $lines.Add((Emit-IcePathBlock $ip))
}

# =============================================================================
# WHIRL ISLANDS — Act 5 @25-29: Krabby/Seel/Horsea (no Kingler/Seadra/Dewgong below evo)
# =============================================================================
$wh = @('KRABBY','GOLBAT','SEEL','KRABBY','GOLBAT','SEEL','DELIBIRD')
$lines.Add((Emit-GrassBlock 'WHIRL_ISLAND_NW' 6 6 6 25 29 $wh $wh $wh))
$lines.Add((Emit-GrassBlock 'WHIRL_ISLAND_NE' 6 6 6 25 29 $wh $wh $wh))
$lines.Add((Emit-GrassBlock 'WHIRL_ISLAND_SW' 6 6 6 25 29 $wh $wh $wh))
$lines.Add((Emit-GrassBlock 'WHIRL_ISLAND_CAVE' 6 6 6 25 29 $wh $wh $wh))
$lines.Add((Emit-GrassBlock 'WHIRL_ISLAND_SE' 6 6 6 25 29 $wh $wh $wh))
$whB1 = @('KRABBY','GOLBAT','SEEL','KRABBY','GOLBAT','SEEL','HORSEA')
$lines.Add((Emit-GrassBlock 'WHIRL_ISLAND_B1F' 6 6 6 26 29 $whB1 $whB1 $whB1))
$lines.Add((Emit-GrassBlock 'WHIRL_ISLAND_B2F' 6 6 6 26 29 $whB1 $whB1 $whB1))
$whL = @('KRABBY','GOLBAT','SEEL','GOLBAT','HORSEA','SEEL','HORSEA')
$lines.Add((Emit-GrassBlock 'WHIRL_ISLAND_LUGIA_CHAMBER' 6 6 6 27 29 $whL $whL $whL))

# =============================================================================
# SILVER CAVE @45-51: late mountain/cave — Pupitar, fully evolved; Snorlax Room3
# =============================================================================
$gR1 = @('ONIX','URSARING','GOLEM','GOLBAT','GRAVELER','PUPITAR','PUPITAR')
$sR1 = @('ONIX','DONPHAN','GOLEM','GOLBAT','GRAVELER','PUPITAR','PUPITAR')
$lines.Add((Emit-GoldSilverBlock 'SILVER_CAVE_ROOM_1' 6 6 6 45 48 $gR1 $gR1 $gR1 $sR1 $sR1 $sR1))

$gR2M = @('QUAGSIRE','GOLDUCK','URSARING','GOLBAT','QUAGSIRE','PUPITAR','PUPITAR')
$gR2N = @('QUAGSIRE','GOLDUCK','URSARING','MISDREAVUS','GOLBAT','PUPITAR','PUPITAR')
$sR2M = @('QUAGSIRE','GOLDUCK','DONPHAN','GOLBAT','QUAGSIRE','PUPITAR','PUPITAR')
$sR2N = @('QUAGSIRE','GOLDUCK','DONPHAN','MISDREAVUS','GOLBAT','PUPITAR','PUPITAR')
$lines.Add((Emit-GoldSilverBlock 'SILVER_CAVE_ROOM_2' 6 6 6 45 50 $gR2M $gR2M $gR2N $sR2M $sR2M $sR2N))

$gR3 = @('GOLBAT','ONIX','URSARING','GOLDUCK','PUPITAR','SNORLAX','PUPITAR')
$sR3 = @('GOLBAT','ONIX','DONPHAN','GOLDUCK','PUPITAR','SNORLAX','PUPITAR')
$lines.Add((Emit-GoldSilverBlock 'SILVER_CAVE_ROOM_3' 6 6 6 48 51 $gR3 $gR3 $gR3 $sR3 $sR3 $sR3))

$gIR = @('QUAGSIRE','GOLDUCK','URSARING','GOLBAT','GOLEM','PUPITAR','PUPITAR')
$gIRN = @('MISDREAVUS','GOLDUCK','URSARING','GOLBAT','GOLEM','PUPITAR','PUPITAR')
$sIR = @('QUAGSIRE','GOLDUCK','DONPHAN','GOLBAT','GOLEM','PUPITAR','PUPITAR')
$sIRN = @('MISDREAVUS','GOLDUCK','DONPHAN','GOLBAT','GOLEM','PUPITAR','PUPITAR')
$lines.Add((Emit-GoldSilverBlock 'SILVER_CAVE_ITEM_ROOMS' 6 6 6 45 50 $gIR $gIR $gIRN $sIR $sIR $sIRN))

# =============================================================================
# DARK CAVE — Violet early basics; Blackthorn @41-44 Graveler/Golbat/Wobbuffet
# =============================================================================
$dcV = @('GEODUDE','ZUBAT','GEODUDE','ZUBAT','GEODUDE','DUNSPARCE','CLEFFA')
$lines.Add((Emit-GrassBlock 'DARK_CAVE_VIOLET_ENTRANCE' 4 4 4 2 4 $dcV $dcV $dcV))
$dcB = @('GRAVELER','GOLBAT','GRAVELER','WOBBUFFET','GOLBAT','WOBBUFFET','GOLEM')
$lines.Add((Emit-GrassBlock 'DARK_CAVE_BLACKTHORN_ENTRANCE' 4 4 4 41 44 $dcB $dcB $dcB))

# =============================================================================
# ROUTE 29 — grassland road (pokered Route1/22): birds + Sentret + minority Rattata
# =============================================================================
$r29M = @('PIDGEY','SENTRET','PIDGEY','SENTRET','RATTATA','PIDGEY','SENTRET')
$r29D = @('PIDGEY','SENTRET','PIDGEY','SENTRET','RATTATA','PIDGEY','SENTRET')
$r29N = @('HOOTHOOT','HOOTHOOT','HOOTHOOT','RATTATA','HOOTHOOT','SPINARAK','HOOTHOOT')
$lines.Add((Emit-GrassBlock 'ROUTE_29' 10 10 10 2 4 $r29M $r29D $r29N))

# =============================================================================
# ROUTE 30/31 — grassland + forest edge: bugs + birds + minority Rattata
# =============================================================================
$r30gM = @('PIDGEY','CATERPIE','CATERPIE','METAPOD','RATTATA','PIDGEY','LEDYBA')
$r30gD = @('PIDGEY','CATERPIE','PIDGEY','METAPOD','CATERPIE','METAPOD','LEDYBA')
$r30gN = @('SPINARAK','HOOTHOOT','HOOTHOOT','RATTATA','HOOTHOOT','SPINARAK','HOOTHOOT')
$r30sM = @('PIDGEY','WEEDLE','WEEDLE','KAKUNA','RATTATA','PIDGEY','LEDYBA')
$r30sD = @('PIDGEY','WEEDLE','PIDGEY','KAKUNA','WEEDLE','KAKUNA','LEDYBA')
$r30sN = @('HOOTHOOT','SPINARAK','HOOTHOOT','RATTATA','HOOTHOOT','SPINARAK','HOOTHOOT')
$lines.Add((Emit-GoldSilverBlock 'ROUTE_30' 10 10 10 2 4 $r30gM $r30gD $r30gN $r30sM $r30sD $r30sN))

$r31gM = @('PIDGEY','CATERPIE','BELLSPROUT','METAPOD','RATTATA','METAPOD','LEDYBA')
$r31gD = @('PIDGEY','CATERPIE','BELLSPROUT','METAPOD','CATERPIE','METAPOD','BELLSPROUT')
$r31gN = @('SPINARAK','HOOTHOOT','BELLSPROUT','RATTATA','HOOTHOOT','SPINARAK','HOOTHOOT')
$r31sM = @('PIDGEY','WEEDLE','BELLSPROUT','KAKUNA','RATTATA','KAKUNA','LEDYBA')
$r31sD = @('PIDGEY','WEEDLE','BELLSPROUT','KAKUNA','WEEDLE','KAKUNA','BELLSPROUT')
$r31sN = @('HOOTHOOT','SPINARAK','BELLSPROUT','RATTATA','HOOTHOOT','SPINARAK','HOOTHOOT')
$lines.Add((Emit-GoldSilverBlock 'ROUTE_31' 10 10 10 2 4 $r31gM $r31gD $r31gN $r31sM $r31sD $r31sN))

# =============================================================================
# ROUTE 32 — grassland + waters-edge cliffs: Mareep/Hoppip/Wooper; Marill+Totodile rare
# =============================================================================
$r32gM = @('BELLSPROUT','MAREEP','HOPPIP','RATTATA','MAREEP','MARILL','TOTODILE')
$r32gD = @('BELLSPROUT','MAREEP','HOPPIP','RATTATA','BELLSPROUT','MARILL','TOTODILE')
$r32gN = @('WOOPER','HOOTHOOT','BELLSPROUT','MAREEP','WOOPER','MARILL','TOTODILE')
$r32sM = @('BELLSPROUT','EKANS','MAREEP','HOPPIP','EKANS','MARILL','TOTODILE')
$r32sD = @('BELLSPROUT','EKANS','MAREEP','HOPPIP','RATTATA','MARILL','TOTODILE')
$r32sN = @('WOOPER','EKANS','BELLSPROUT','MAREEP','WOOPER','MARILL','TOTODILE')
$lines.Add((Emit-GoldSilverBlock 'ROUTE_32' 10 10 10 7 10 $r32gM $r32gD $r32gN $r32sM $r32sD $r32sN))

# =============================================================================
# ROUTE 33 — mountain/rough path (pokered Route3): birds + Geodude + Rattata minority
# =============================================================================
$r33gM = @('HOPPIP','SPEAROW','RATTATA','GEODUDE','HOPPIP','ZUBAT','SANDSHREW')
$r33gD = @('HOPPIP','SPEAROW','RATTATA','GEODUDE','HOPPIP','SPEAROW','MANKEY')
$r33gN = @('ZUBAT','RATTATA','GEODUDE','ZUBAT','HOOTHOOT','SANDSHREW','ZUBAT')
$r33sM = @('HOPPIP','EKANS','SPEAROW','RATTATA','HOPPIP','ZUBAT','SANDSHREW')
$r33sD = @('HOPPIP','EKANS','SPEAROW','RATTATA','HOPPIP','SPEAROW','MANKEY')
$r33sN = @('ZUBAT','EKANS','RATTATA','ZUBAT','HOOTHOOT','SANDSHREW','ZUBAT')
$lines.Add((Emit-GoldSilverBlock 'ROUTE_33' 10 10 10 8 11 $r33gM $r33gD $r33gN $r33sM $r33sD $r33sN))

# =============================================================================
# ROUTE 34 @11-14: urban — Rattata OK; Kadabra entering
# =============================================================================
$r34M = @('DROWZEE','RATTATA','DROWZEE','ABRA','SNUBBULL','DITTO','DITTO')
$r34D = @('DROWZEE','RATTATA','DROWZEE','KADABRA','JIGGLYPUFF','DITTO','DITTO')
$r34N = @('DROWZEE','HOOTHOOT','DROWZEE','ABRA','RATTATA','DITTO','DITTO')
$lines.Add((Emit-GrassBlock 'ROUTE_34' 10 10 10 11 14 $r34M $r34D $r34N))

# =============================================================================
# ROUTE 35 @11-14: grassland basics OK
# =============================================================================
$r35g = @('NIDORAN_M','NIDORAN_F','DROWZEE','ABRA','PIDGEY','DITTO','YANMA')
$r35gn = @('NIDORAN_M','NIDORAN_F','DROWZEE','ABRA','HOOTHOOT','DITTO','YANMA')
$r35s = @('NIDORAN_F','NIDORAN_M','DROWZEE','ABRA','PIDGEY','DITTO','YANMA')
$lines.Add((Emit-GoldSilverBlock 'ROUTE_35' 10 10 10 11 14 $r35g $r35g $r35gn $r35s $r35s $r35gn))

# =============================================================================
# ROUTE 36 @17-20: Pidgeotto/Noctowl entering (evo 18/20)
# =============================================================================
$r36gM = @('NIDORINO','NIDORINA','PIDGEOTTO','GROWLITHE','STANTLER','PIDGEOTTO','PIDGEOTTO')
$r36gD = @('NIDORINO','NIDORINA','PIDGEOTTO','GROWLITHE','STANTLER','GROWLITHE','GROWLITHE')
$r36gN = @('NIDORINO','NIDORINA','NOCTOWL','GROWLITHE','STANTLER','HOOTHOOT','NOCTOWL')
$r36sM = @('NIDORINA','NIDORINO','PIDGEOTTO','VULPIX','STANTLER','PIDGEOTTO','PIDGEOTTO')
$r36sD = @('NIDORINA','NIDORINO','PIDGEOTTO','VULPIX','STANTLER','VULPIX','VULPIX')
$r36sN = @('NIDORINA','NIDORINO','NOCTOWL','VULPIX','STANTLER','HOOTHOOT','NOCTOWL')
$lines.Add((Emit-GoldSilverBlock 'ROUTE_36' 10 10 10 17 20 $r36gM $r36gD $r36gN $r36sM $r36sD $r36sN))

# =============================================================================
# ROUTE 37 @18-21: Pidgeotto, Ledian, Ariados, Noctowl
# =============================================================================
$r37gM = @('PIDGEOTTO','STANTLER','PIDGEOTTO','GROWLITHE','LEDIAN','PIDGEOTTO','STANTLER')
$r37gD = @('PIDGEOTTO','STANTLER','PIDGEOTTO','GROWLITHE','PIDGEOTTO','GROWLITHE','GROWLITHE')
$r37gN = @('ARIADOS','STANTLER','NOCTOWL','GROWLITHE','ARIADOS','NOCTOWL','STANTLER')
$r37sM = @('PIDGEOTTO','STANTLER','PIDGEOTTO','VULPIX','LEDIAN','LEDIAN','STANTLER')
$r37sD = @('PIDGEOTTO','STANTLER','PIDGEOTTO','VULPIX','PIDGEOTTO','VULPIX','VULPIX')
$r37sN = @('NOCTOWL','STANTLER','NOCTOWL','VULPIX','ARIADOS','NOCTOWL','STANTLER')
$lines.Add((Emit-GoldSilverBlock 'ROUTE_37' 10 10 10 18 21 $r37gM $r37gD $r37gN $r37sM $r37sD $r37sN))

# =============================================================================
# ROUTE 38/39 @25-29 (Act 5): RATICATE, GRANBULL (evo@23), Elekid rare
# =============================================================================
$r38gM = @('RATICATE','RATICATE','MAGNEMITE','FARFETCH_D','MILTANK','ELEKID','GRANBULL')
$r38gD = @('RATICATE','RATICATE','MAGNEMITE','FARFETCH_D','MILTANK','ELEKID','GRANBULL')
$r38gN = @('RATICATE','RATICATE','MAGNEMITE','MEOWTH','MILTANK','ELEKID','GRANBULL')
$r38sM = @('MEOWTH','RATICATE','MAGNEMITE','FARFETCH_D','MILTANK','ELEKID','GRANBULL')
$r38sD = @('MEOWTH','RATICATE','MAGNEMITE','FARFETCH_D','MILTANK','ELEKID','GRANBULL')
$r38sN = @('MEOWTH','RATICATE','MAGNEMITE','NOCTOWL','MILTANK','ELEKID','GRANBULL')
$lines.Add((Emit-GoldSilverBlock 'ROUTE_38' 10 10 10 25 29 $r38gM $r38gD $r38gN $r38sM $r38sD $r38sN))

$r39Block = @"
	def_grass_wildmons ROUTE_39
	IF DEF(_GOLD)
	db 2 percent, 2 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db 25, RATICATE
	db 26, RATICATE
	db 24, MAGNEMITE
	db 27, FARFETCH_D
	db 28, MILTANK
	db 29, TAUROS
	db 29, TAUROS
	; day
	db 25, RATICATE
	db 26, RATICATE
	db 24, MAGNEMITE
	db 27, FARFETCH_D
	db 28, MILTANK
	db 29, TAUROS
	db 29, TAUROS
	; nite
	db 25, RATICATE
	db 26, RATICATE
	db 24, MAGNEMITE
	db 27, MEOWTH
	db 28, MILTANK
	db 29, TAUROS
	db 29, TAUROS
	ELIF DEF(_SILVER)
	db 2 percent, 2 percent, 2 percent ; encounter rates: morn/day/nite
	; morn
	db 25, MEOWTH
	db 26, RATICATE
	db 24, MAGNEMITE
	db 27, FARFETCH_D
	db 28, MILTANK
	db 29, TAUROS
	db 29, TAUROS
	; day
	db 25, MEOWTH
	db 26, RATICATE
	db 24, MAGNEMITE
	db 27, FARFETCH_D
	db 28, MILTANK
	db 29, TAUROS
	db 29, TAUROS
	; nite
	db 25, MEOWTH
	db 26, RATICATE
	db 24, MAGNEMITE
	db 27, NOCTOWL
	db 28, MILTANK
	db 29, TAUROS
	db 29, TAUROS
	ENDC
	end_grass_wildmons

"@
$lines.Add($r39Block)

# =============================================================================
# ROUTE 42 @41-44 (Act 8 — Ice Path / Mortar gate): fully evolved
# =============================================================================
$r42gM = @('PRIMEAPE','AMPHAROS','FEAROW','FEAROW','AMPHAROS','AMPHAROS','PRIMEAPE')
$r42gN = @('PRIMEAPE','AMPHAROS','GOLBAT','GOLBAT','AMPHAROS','AMPHAROS','PRIMEAPE')
$r42sM = @('PRIMEAPE','AMPHAROS','FEAROW','FEAROW','AMPHAROS','AMPHAROS','PRIMEAPE')
$r42sN = @('PRIMEAPE','AMPHAROS','GOLBAT','GOLBAT','AMPHAROS','AMPHAROS','PRIMEAPE')
$lines.Add((Emit-GoldSilverBlock 'ROUTE_42' 10 10 10 41 44 $r42gM $r42gM $r42gN $r42sM $r42sM $r42sN))

# =============================================================================
# ROUTE 43 @31-34: Ampharos/Flaaffy, Girafarig, Venomoth, Pidgeot; Porygon rare
# =============================================================================
$r43 = @('FLAAFFY','GIRAFARIG','PIDGEOT','AMPHAROS','VENOMOTH','PIDGEOTTO','PORYGON')
$r43D = @('FLAAFFY','GIRAFARIG','PIDGEOT','AMPHAROS','FLAAFFY','VENOMOTH','PORYGON')
$r43N = @('FLAAFFY','GIRAFARIG','NOCTOWL','VENOMOTH','AMPHAROS','VENONAT','PORYGON')
$lines.Add((Emit-GrassBlock 'ROUTE_43' 10 10 10 31 34 $r43 $r43D $r43N))

# =============================================================================
# ROUTE 44 @41-44: Weepinbell only (no Bellsprout), Tangela, Lickitung
# =============================================================================
$r44 = @('TANGELA','WEEPINBELL','WEEPINBELL','LICKITUNG','WEEPINBELL','LICKITUNG','LICKITUNG')
$lines.Add((Emit-GrassBlock 'ROUTE_44' 10 10 10 41 44 $r44 $r44 $r44))

# =============================================================================
# ROUTE 45 @41-44: Graveler/Golem, Ursaring/Donphan (no Teddiursa/Phanpy basics)
# =============================================================================
$r45g = @('GRAVELER','GOLEM','GLIGAR','URSARING','GRAVELER','URSARING','GLIGAR')
$r45s = @('GRAVELER','GOLEM','DONPHAN','DONPHAN','GRAVELER','SKARMORY','SKARMORY')
$lines.Add((Emit-GoldSilverBlock 'ROUTE_45' 10 10 10 41 44 $r45g $r45g $r45g $r45s $r45s $r45s))

# =============================================================================
# ROUTE 46 @2-4 early ledge: basics + rats + Igglybuff
# =============================================================================
$r46 = @('GEODUDE','SPEAROW','RATTATA','GEODUDE','SPEAROW','JIGGLYPUFF','IGGLYBUFF')
$lines.Add((Emit-GrassBlock 'ROUTE_46' 10 10 10 2 4 $r46 $r46 $r46))

# =============================================================================
# SILVER CAVE OUTSIDE @41-44: Rapidash/Dodrio (not Ponyta/Doduo commons)
# =============================================================================
$scgM = @('TANGELA','RAPIDASH','URSARING','RAPIDASH','DODRIO','DODRIO','DODRIO')
$scgN = @('TANGELA','RAPIDASH','URSARING','RAPIDASH','SNEASEL','SNEASEL','SNEASEL')
$scsM = @('TANGELA','RAPIDASH','DONPHAN','RAPIDASH','DODRIO','DODRIO','DODRIO')
$lines.Add((Emit-GoldSilverBlock 'SILVER_CAVE_OUTSIDE' 10 10 10 41 44 $scgM $scgM $scgN $scsM $scsM $scgN))

# =============================================================================
# VICTORY ROAD @45-48: Golem, Rhydon (evo@42), Golbat; Aerodactyl rare
# =============================================================================
$vrgM = @('GOLEM','GOLBAT','URSARING','ONIX','SKARMORY','RHYDON','AERODACTYL')
$vrgN = @('GOLEM','GOLBAT','URSARING','ONIX','MISDREAVUS','RHYDON','AERODACTYL')
$vrsM = @('GOLEM','GOLBAT','DONPHAN','ONIX','SKARMORY','RHYDON','AERODACTYL')
$vrsN = @('GOLEM','GOLBAT','DONPHAN','ONIX','HOUNDOOM','RHYDON','AERODACTYL')
$lines.Add((Emit-GoldSilverBlock 'VICTORY_ROAD' 6 6 6 45 48 $vrgM $vrgM $vrgN $vrsM $vrsM $vrsN))

$lines.Add("`tdb -1 ; end")
$lines.Add('')

$content = ($lines -join "`n") + "`n"
[System.IO.File]::WriteAllText($out, $content, (New-Object System.Text.UTF8Encoding $false))
Write-Output "Wrote $out ($($content.Length) bytes)"
