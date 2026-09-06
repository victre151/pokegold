# Habitat-driven generator for data/wild/johto_water.asm
# Level bands: johto_level_curve plan — story visit order, NOT Pokéarth
$ErrorActionPreference = 'Stop'
$root = 'C:\Users\Victre\Desktop\pokegold'
$out = Join-Path $root 'data\wild\johto_water.asm'

function Spread-Levels([int]$lo, [int]$hi, [int]$count = 3) {
    if ($hi -le $lo) { return @($lo) * $count }
    if ($count -eq 1) { return @([int](($lo + $hi) / 2)) }
    $step = [double]($hi - $lo) / [double]($count - 1)
    0..($count - 1) | ForEach-Object { [int]($lo + [math]::Round($step * $_)) }
}

function Emit-WaterBlock([string]$name, [int]$rate, [int]$lo, [int]$hi, [array]$mons) {
    $lv = Spread-Levels $lo $hi $mons.Count
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.AppendLine("`tdef_water_wildmons $name")
    [void]$sb.AppendLine("`tdb $rate percent ; encounter rate")
    for ($i = 0; $i -lt $mons.Count; $i++) { [void]$sb.AppendLine("`tdb $($lv[$i]), $($mons[$i])") }
    [void]$sb.AppendLine("`tend_water_wildmons")
    [void]$sb.AppendLine()
    return $sb.ToString()
}

function Emit-WaterGoldSilver([string]$name, [int]$rateG, [int]$rateS, [int]$lo, [int]$hi,
    [array]$goldMons, [array]$silverMons) {
    $lvG = Spread-Levels $lo $hi $goldMons.Count
    $lvS = Spread-Levels $lo $hi $silverMons.Count
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.AppendLine("`tdef_water_wildmons $name")
    [void]$sb.AppendLine("`tIF DEF(_GOLD)")
    [void]$sb.AppendLine("`tdb $rateG percent ; encounter rate")
    for ($i = 0; $i -lt $goldMons.Count; $i++) { [void]$sb.AppendLine("`tdb $($lvG[$i]), $($goldMons[$i])") }
    [void]$sb.AppendLine("`tELIF DEF(_SILVER)")
    [void]$sb.AppendLine("`tdb $rateS percent ; encounter rate")
    for ($i = 0; $i -lt $silverMons.Count; $i++) { [void]$sb.AppendLine("`tdb $($lvS[$i]), $($silverMons[$i])") }
    [void]$sb.AppendLine("`tENDC")
    [void]$sb.AppendLine("`tend_water_wildmons")
    [void]$sb.AppendLine()
    return $sb.ToString()
}

$lines = New-Object System.Collections.Generic.List[string]
$lines.Add('; Johto Pokemon in water')
$lines.Add('; Level bands: story-order johto_level_curve plan (Acts 1-9)')
$lines.Add('')
$lines.Add('JohtoWaterWildMons:')
$lines.Add('')

# Act 2 @7-10
$lines.Add((Emit-WaterBlock 'RUINS_OF_ALPH_OUTSIDE' 2 7 10 @('WOOPER','WOOPER','WOOPER')))
$lines.Add((Emit-WaterBlock 'UNION_CAVE_1F' 2 7 10 @('WOOPER','WOOPER','WOOPER')))
$lines.Add((Emit-WaterBlock 'UNION_CAVE_B1F' 2 8 11 @('WOOPER','TENTACOOL','WOOPER')))
$lines.Add((Emit-WaterBlock 'UNION_CAVE_B2F' 4 8 11 @('TENTACOOL','WOOPER','TENTACOOL')))

# Act 2 well
$lines.Add((Emit-WaterBlock 'SLOWPOKE_WELL_B1F' 2 7 10 @('SLOWPOKE','SLOWPOKE','SLOWPOKE')))
$lines.Add((Emit-WaterBlock 'SLOWPOKE_WELL_B2F' 4 9 13 @('SLOWPOKE','SLOWPOKE','SLOWPOKE')))

# Act 3 @11-14
$lines.Add((Emit-WaterBlock 'ILEX_FOREST' 2 11 14 @('PSYDUCK','PSYDUCK','PSYDUCK')))

# Act 8 Mount Mortar @41-44 (Seaking evo@33)
$lines.Add((Emit-WaterBlock 'MOUNT_MORTAR_1F_OUTSIDE' 4 41 44 @('GOLDEEN','GOLDEEN','SEAKING')))
$lines.Add((Emit-WaterBlock 'MOUNT_MORTAR_2F_INSIDE' 2 41 44 @('GOLDEEN','SEAKING','SEAKING')))
$lines.Add((Emit-WaterBlock 'MOUNT_MORTAR_B1F' 2 41 44 @('GOLDEEN','SEAKING','SEAKING')))

# Act 5 Whirl @25-29 — fossils stay in fish.asm; Horsea not Seadra
$lines.Add((Emit-WaterBlock 'WHIRL_ISLAND_SW' 4 25 29 @('QWILFISH','HORSEA','HORSEA')))
$lines.Add((Emit-WaterBlock 'WHIRL_ISLAND_B2F' 4 26 29 @('QWILFISH','HORSEA','HORSEA')))
$lines.Add((Emit-WaterBlock 'WHIRL_ISLAND_LUGIA_CHAMBER' 4 27 29 @('QWILFISH','HORSEA','HORSEA')))

# Act 9 Silver Cave @45-51
$lines.Add((Emit-WaterBlock 'SILVER_CAVE_ROOM_2' 2 45 51 @('SEAKING','SEAKING','GOLDUCK')))

# Act 1 Dark Cave Violet @2-4
$lines.Add((Emit-WaterBlock 'DARK_CAVE_VIOLET_ENTRANCE' 2 2 4 @('MAGIKARP','MAGIKARP','MAGIKARP')))
# Act 8 Dark Cave Blackthorn @41-44
$lines.Add((Emit-WaterBlock 'DARK_CAVE_BLACKTHORN_ENTRANCE' 2 41 44 @('MAGIKARP','MAGIKARP','GYARADOS')))

# Act 8 Dragon's Den — Dratini/Dragonair (Dragonair evo@30)
$lines.Add((Emit-WaterBlock 'DRAGONS_DEN_B1F' 4 43 47 @('MAGIKARP','DRATINI','DRAGONAIR')))

# Routes — story order
$lines.Add((Emit-WaterBlock 'ROUTE_30' 2 2 4 @('POLIWAG','POLIWAG','POLIWAG')))
$lines.Add((Emit-WaterBlock 'ROUTE_31' 2 2 4 @('POLIWAG','POLIWAG','POLIWAG')))
$lines.Add((Emit-WaterBlock 'ROUTE_32' 6 7 10 @('TENTACOOL','WOOPER','TENTACOOL')))
$lines.Add((Emit-WaterBlock 'ROUTE_34' 6 11 14 @('TENTACOOL','TENTACOOL','TENTACOOL')))
$lines.Add((Emit-WaterBlock 'ROUTE_35' 4 11 14 @('PSYDUCK','PSYDUCK','PSYDUCK')))

# Act 5 @25-29
$lines.Add((Emit-WaterBlock 'ROUTE_40' 6 25 29 @('TENTACOOL','TENTACOOL','TENTACOOL')))
$lines.Add((Emit-WaterGoldSilver 'ROUTE_41' 6 6 26 29 @('TENTACOOL','TENTACOOL','MANTINE') @('TENTACOOL','TENTACOOL','TENTACOOL')))

# Act 8 @41-44
$lines.Add((Emit-WaterBlock 'ROUTE_42' 4 41 44 @('GOLDEEN','SEAKING','SEAKING')))

# Act 7 @33
$lines.Add((Emit-WaterBlock 'ROUTE_43' 2 31 34 @('POLIWHIRL','GOLDEEN','QWILFISH')))

# Act 8 @41-44
$lines.Add((Emit-WaterBlock 'ROUTE_44' 2 41 44 @('POLIWHIRL','POLIWHIRL','POLIWRATH')))
$lines.Add((Emit-WaterBlock 'ROUTE_45' 2 41 44 @('MAGIKARP','MAGIKARP','GYARADOS')))

# Cities — when surf is typically used
$lines.Add((Emit-WaterBlock 'NEW_BARK_TOWN' 6 2 4 @('MAGIKARP','POLIWAG','MAGIKARP')))
$lines.Add((Emit-WaterBlock 'CHERRYGROVE_CITY' 6 2 4 @('MAGIKARP','POLIWAG','MAGIKARP')))
$lines.Add((Emit-WaterBlock 'VIOLET_CITY' 2 11 14 @('POLIWAG','POLIWAG','POLIWAG')))
$lines.Add((Emit-WaterBlock 'CIANWOOD_CITY' 6 25 29 @('TENTACOOL','TENTACOOL','TENTACOOL')))
$lines.Add((Emit-WaterBlock 'OLIVINE_CITY' 6 25 29 @('TENTACOOL','TENTACOOL','TENTACOOL')))
$lines.Add((Emit-WaterBlock 'ECRUTEAK_CITY' 2 17 21 @('POLIWAG','POLIWAG','POLIWHIRL')))

# Act 7 Lake @33
$lines.Add((Emit-WaterGoldSilver 'LAKE_OF_RAGE' 4 6 31 34 @('MAGIKARP','MAGIKARP','GYARADOS') @('MAGIKARP','MAGIKARP','GYARADOS')))

# Act 8 Blackthorn @41-44
$lines.Add((Emit-WaterBlock 'BLACKTHORN_CITY' 4 41 44 @('MAGIKARP','MAGIKARP','GYARADOS')))

# Act 8 Silver Cave outside @41-44
$lines.Add((Emit-WaterBlock 'SILVER_CAVE_OUTSIDE' 2 41 44 @('POLIWHIRL','POLIWHIRL','POLIWRATH')))

# Act 6 Olivine port @29-33
$lines.Add((Emit-WaterBlock 'OLIVINE_PORT' 2 29 33 @('TENTACOOL','TENTACOOL','TENTACOOL')))

$lines.Add("`tdb -1 ; end")
$lines.Add('')

$content = ($lines -join "`n") + "`n"
[System.IO.File]::WriteAllText($out, $content, (New-Object System.Text.UTF8Encoding $false))
Write-Output "Wrote $out ($($content.Length) bytes)"
