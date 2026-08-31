# Apply Johto GUIDE levels to parties.asm and wild tables
$Root = Split-Path -Parent $PSScriptRoot
if (-not (Test-Path "$Root\data\trainers\parties.asm")) {
    $Root = "C:\Users\Victre\Desktop\pokegold"
}

$PartiesPath = Join-Path $Root "data\trainers\parties.asm"
$GrassPath = Join-Path $Root "data\wild\johto_grass.asm"
$WaterPath = Join-Path $Root "data\wild\johto_water.asm"

# Load Python script's PARTY_LEVELS as here-string parsed... embed key data
$PartyLevels = @{
    "Rival1Group|1" = @(7)
    "Rival1Group|2" = @(7)
    "Rival1Group|3" = @(7)
    "Rival1Group|4" = @(15,15,17)
    "Rival1Group|5" = @(15,15,17)
    "Rival1Group|6" = @(15,15,17)
    "Rival1Group|7" = @(25,25,25,27)
    "Rival1Group|8" = @(25,25,25,27)
    "Rival1Group|9" = @(25,25,25,27)
    "Rival1Group|10" = @(41,41,41,41,43)
    "Rival1Group|11" = @(41,41,41,41,43)
    "Rival1Group|12" = @(41,41,41,41,43)
    "Rival1Group|13" = @(51,51,51,51,53,53)
    "Rival1Group|14" = @(51,51,51,51,53,53)
    "Rival1Group|15" = @(51,51,51,51,53,53)
    "FalknerGroup|1" = @(11,13)
    "BugsyGroup|1" = @(15,15,17)
    "WhitneyGroup|1" = @(21,23)
    "MortyGroup|1" = @(25,25,27,25)
    "ChuckGroup|1" = @(31,33)
    "JasmineGroup|1" = @(33,33,35)
    "PryceGroup|1" = @(45,45,47)
    "ClairGroup|1" = @(49,49,49,51)
    "WillGroup|1" = @(55,55,55,55,57)
    "KogaGroup|1" = @(57,57,57,57,59)
    "BrunoGroup|1" = @(59,59,59,59,61)
    "KarenGroup|1" = @(61,61,61,61,63)
    "ChampionGroup|1" = @(63,63,63,63,63,65)
    "YoungsterGroup|1" = @(5)
    "YoungsterGroup|2" = @(5,5)
    "YoungsterGroup|3" = @(11,11)
    "YoungsterGroup|4" = @(11)
    "YoungsterGroup|5" = @(15,17,15,15)
    "YoungsterGroup|6" = @(15,17)
    "BugCatcherGroup|1" = @(5,5)
    "BugCatcherGroup|4" = @(5,5,5,5)
    "BugCatcherGroup|5" = @(13,13,13)
    "BugCatcherGroup|6" = @(13,13)
    "BugCatcherGroup|7" = @(13)
    "SageGroup|1" = @(5,5,5)
    "SageGroup|2" = @(5,5,5)
    "SageGroup|3" = @(5)
    "SageGroup|4" = @(5,5)
    "SageGroup|5" = @(25)
    "SageGroup|6" = @(23,23,23,23,23)
    "SageGroup|7" = @(5,5,5)
    "SageGroup|8" = @(5)
    "SageGroup|9" = @(5,5,7)
    "BirdKeeperGroup|1" = @(9,9)
    "BirdKeeperGroup|2" = @(9)
    "BirdKeeperGroup|13" = @(11,11,11)
    "CamperGroup|1" = @(11)
    "FisherGroup|1" = @(11,11,11,11)
    "FisherGroup|2" = @(11)
    "FisherGroup|5" = @(11,11)
    "PicnickerGroup|1" = @(11)
    "HikerGroup|1" = @(12,12)
    "HikerGroup|2" = @(11,11,11)
    "HikerGroup|18" = @(11)
    "PokemaniacGroup|1" = @(11)
    "FirebreatherGroup|5" = @(11,11)
    "FirebreatherGroup|7" = @(11)
    "CooltrainerMGroup|1" = @(13,13,13)
    "CooltrainerFGroup|1" = @(13,11,11,11)
    "CooltrainerFGroup|15" = @(13)
    "GruntMGroup|1" = @(13)
    "GruntMGroup|2" = @(13,13,13)
    "GruntMGroup|29" = @(13,13)
    "GruntFGroup|1" = @(13,13)
    "TwinsGroup|1" = @(13,13)
    "TwinsGroup|4" = @(13,13)
}

# Import full map from python file by parsing db lines
$PyFile = Join-Path $Root "tools\apply_johto_levels.py"
if (Test-Path $PyFile) {
    $py = Get-Content $PyFile -Raw
    $matches = [regex]::Matches($py, '\("(\w+)", (\d+)\): \[([^\]]+)\]')
    foreach ($m in $matches) {
        $key = "$($m.Groups[1].Value)|$($m.Groups[2].Value)"
        $levels = $m.Groups[3].Value -split ',\s*' | ForEach-Object { [int]$_.Trim() }
        $PartyLevels[$key] = $levels
    }
}

$lines = Get-Content $PartiesPath
$out = New-Object System.Collections.Generic.List[string]
$group = $null
$partyIdx = 0
$monIdx = 0
$levels = $null

foreach ($line in $lines) {
    if ($line -match '^(\w+Group):') {
        $group = $Matches[1]
        $partyIdx = 0
        $monIdx = 0
        $levels = $null
        $out.Add($line)
        continue
    }
    if ($line -match '^\t; [A-Z0-9_]+ \((\d+)\)' -and $group) {
        $partyIdx = [int]$Matches[1]
        $monIdx = 0
        $key = "$group|$partyIdx"
        if ($PartyLevels.ContainsKey($key)) { $levels = $PartyLevels[$key] } else { $levels = $null }
        $out.Add($line)
        continue
    }
    if ($line -match '^(\tdb)\s+(\d+),\s+(.+)$' -and $null -ne $levels -and $monIdx -lt $levels.Count) {
        $nl = $levels[$monIdx]
        $monIdx++
        $out.Add("$($Matches[1]) $nl, $($Matches[3])")
        continue
    }
    $out.Add($line)
}

$out | ForEach-Object { $_ } | Out-File $PartiesPath -Encoding utf8
Write-Host "Updated parties.asm with $($PartyLevels.Count) mappings"

function Scale-WildBlock {
    param([string]$Block, [int]$Lo, [int]$Hi)
    $pattern = '(?m)^(\tdb)\s+(\d+),\s+(.+)$'
    $ms = [regex]::Matches($Block, $pattern)
    if ($ms.Count -eq 0) { return $Block }
    $oldLevels = $ms | ForEach-Object { [int]$_.Groups[2].Value }
    $oldLo = ($oldLevels | Measure-Object -Minimum).Minimum
    $oldHi = ($oldLevels | Measure-Object -Maximum).Maximum
    $idx = 0
    [regex]::Replace($Block, $pattern, {
        param($m)
        $lv = [int]$m.Groups[2].Value
        if ($oldHi -eq $oldLo) { $nl = $Lo + [int](($Hi - $Lo) / 2) }
        else { $nl = $Lo + [int](($lv - $oldLo) * ($Hi - $Lo) / ($oldHi - $oldLo)) }
        $script:idx++
        return "$($m.Groups[1].Value) $nl, $($m.Groups[3].Value)"
    })
}

$GrassBands = @{
    "ROUTE_29"=(2,4); "ROUTE_30"=(2,4); "ROUTE_31"=(2,4)
    "ROUTE_32"=(7,10); "ROUTE_33"=(8,11); "ROUTE_34"=(11,14); "ROUTE_35"=(11,14)
    "ROUTE_36"=(17,20); "ROUTE_37"=(18,21); "ROUTE_38"=(23,27); "ROUTE_39"=(24,28)
    "ROUTE_42"=(31,34); "ROUTE_43"=(31,34); "ROUTE_44"=(41,44); "ROUTE_45"=(41,44); "ROUTE_46"=(2,4)
    "ILEX_FOREST"=(11,14); "NATIONAL_PARK"=(11,14)
    "UNION_CAVE_1F"=(7,10); "UNION_CAVE_B1F"=(8,11); "UNION_CAVE_B2F"=(8,11)
    "LAKE_OF_RAGE"=(31,34); "MAHOGANY_TOWN"=(31,34)
    "ICE_PATH_1F"=(41,44); "ICE_PATH_B1F"=(41,44)
    "ICE_PATH_B2F_MAHOGANY_SIDE"=(41,44); "ICE_PATH_B2F_BLACKTHORN_SIDE"=(41,44); "ICE_PATH_B3F"=(41,44)
}
$WaterBands = @{
    "ROUTE_30"=(2,4); "ROUTE_31"=(2,4); "ROUTE_32"=(7,10)
    "ROUTE_34"=(11,14); "ROUTE_35"=(11,14); "ROUTE_40"=(23,27); "ROUTE_41"=(24,28)
    "ROUTE_42"=(31,34); "ROUTE_43"=(31,34); "ROUTE_44"=(41,44); "ROUTE_45"=(41,44)
    "LAKE_OF_RAGE"=(31,34)
    "UNION_CAVE_1F"=(7,10); "UNION_CAVE_B1F"=(8,11); "UNION_CAVE_B2F"=(8,11)
    "SLOWPOKE_WELL_B1F"=(7,10); "DRAGONS_DEN_B1F"=(43,47)
}

function Update-WildFile {
    param($Path, $Bands, $Marker)
    $text = Get-Content $Path -Raw
    foreach ($kv in $Bands.GetEnumerator()) {
        $name = $kv.Key; $lo,$hi = $kv.Value
        $pat = "def_${Marker}_wildmons $name[\s\S]*?end_${Marker}_wildmons"
        if ($text -notmatch $pat) { Write-Host "  skip $name"; continue }
        $block = $Matches[0]
        $newBlock = Scale-WildBlock $block $lo $hi
        $text = $text.Replace($block, $newBlock)
        Write-Host "  $($Path.Name): $name -> $lo-$hi"
    }
    Set-Content $Path $text -NoNewline -Encoding utf8
}

Write-Host "Grass:"
Update-WildFile $GrassPath $GrassBands "grass"
Write-Host "Water:"
Update-WildFile $WaterPath $WaterBands "water"
Write-Host "Done."
