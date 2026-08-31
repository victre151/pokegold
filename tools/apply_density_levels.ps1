# Pokered-style: flat party level = area_band - party_size + 1 (non-gym trainers only)
$Root = Split-Path -Parent $PSScriptRoot
$PartiesPath = Join-Path $Root "data\trainers\parties.asm"
$ConstantsPath = Join-Path $Root "constants\trainer_constants.asm"
$MapsPath = Join-Path $Root "maps"

$MapBand = @{
    Route30 = 5; Route31 = 5; Route46 = 5
    SproutTower1F = 5; SproutTower2F = 5; SproutTower3F = 5
    Route32 = 11; Route33 = 11
    UnionCave1F = 11; UnionCaveB1F = 11; UnionCaveB2F = 13
    SlowpokeWellB1F = 11
    Route34 = 15; Route35 = 15; NationalPark = 15; GoldenrodUnderground = 15
    Route36 = 19; Route37 = 19; BurnedTower1F = 19; DanceTheater = 19
    Route38 = 27; Route39 = 27; Route40 = 29; Route41 = 29
    OlivineLighthouse2F = 31; OlivineLighthouse3F = 31; OlivineLighthouse4F = 31; OlivineLighthouse5F = 33
    MountMortarB1F = 29
    Route42 = 37; Route43 = 37; LakeOfRage = 37
    TeamRocketBaseB1F = 35; TeamRocketBaseB2F = 35; TeamRocketBaseB3F = 37
    RadioTower1F = 39; RadioTower2F = 39; RadioTower3F = 39; RadioTower4F = 39; RadioTower5F = 41
    GoldenrodUndergroundSwitchRoomEntrances = 39; GoldenrodUndergroundWarehouse = 37
    Route44 = 48; Route45 = 48; Route27 = 53; VictoryRoad = 55; Route26 = 53
}

$BossBand = @{ "SageGroup|9" = 9 }

$SkipGroups = [System.Collections.Generic.HashSet[string]]@(
    'FalknerGroup','WhitneyGroup','BugsyGroup','MortyGroup','PryceGroup','JasmineGroup','ChuckGroup','ClairGroup',
    'BrockGroup','MistyGroup','LtSurgeGroup','ErikaGroup','SabrinaGroup','JanineGroup','BlaineGroup',
    'WillGroup','KogaGroup','BrunoGroup','KarenGroup','ChampionGroup',
    'Rival1Group','Rival2Group','RedGroup','BlueGroup','PokemonProfGroup','PKMNTrainerGroup'
)

$GymSlots = [System.Collections.Generic.HashSet[string]]@(
    'BirdKeeperGroup|1','BirdKeeperGroup|2',
    'BugCatcherGroup|5','BugCatcherGroup|6','BugCatcherGroup|7',
    'TwinsGroup|1','TwinsGroup|4',
    'LassGroup|1','LassGroup|2','LassGroup|3','LassGroup|6','LassGroup|9',
    'BeautyGroup|1','BeautyGroup|2','BeautyGroup|14',
    'SageGroup|5','SageGroup|6',
    'MediumGroup|1','MediumGroup|2','MediumGroup|6','MediumGroup|7',
    'BlackbeltGroup|2','BlackbeltGroup|4','BlackbeltGroup|5','BlackbeltGroup|7',
    'SkierGroup|1','SkierGroup|2',
    'BoarderGroup|1','BoarderGroup|2','BoarderGroup|3',
    'PsychicGroup|2','PsychicGroup|11',
    'SwimmerFGroup|18','SwimmerFGroup|19','SwimmerMGroup|21',
    'GuitaristGroup|2','GentlemanGroup|3','JugglerGroup|3',
    'PicnickerGroup|19','PicnickerGroup|5',
    'CamperGroup|18','CamperGroup|5',
    'CooltrainerMGroup|3','CooltrainerMGroup|4','CooltrainerMGroup|5',
    'CooltrainerFGroup|3','CooltrainerFGroup|4'
)

$ClassToGroup = @{
    YOUNGSTER='YoungsterGroup'; SCHOOLBOY='SchoolboyGroup'; BIRD_KEEPER='BirdKeeperGroup'; LASS='LassGroup'
    COOLTRAINERM='CooltrainerMGroup'; COOLTRAINERF='CooltrainerFGroup'; BEAUTY='BeautyGroup'; POKEMANIAC='PokemaniacGroup'
    GRUNTM='GruntMGroup'; GENTLEMAN='GentlemanGroup'; SKIER='SkierGroup'; TEACHER='TeacherGroup'
    BUG_CATCHER='BugCatcherGroup'; FISHER='FisherGroup'; SWIMMERM='SwimmerMGroup'; SWIMMERF='SwimmerFGroup'
    SAILOR='SailorGroup'; SUPER_NERD='SuperNerdGroup'; GUITARIST='GuitaristGroup'; HIKER='HikerGroup'
    BIKER='BikerGroup'; BURGLAR='BurglarGroup'; FIREBREATHER='FirebreatherGroup'; JUGGLER='JugglerGroup'
    BLACKBELT_T='BlackbeltGroup'; EXECUTIVEM='ExecutiveMGroup'; PSYCHIC_T='PsychicGroup'; PICNICKER='PicnickerGroup'
    CAMPER='CamperGroup'; EXECUTIVEF='ExecutiveFGroup'; SAGE='SageGroup'; MEDIUM='MediumGroup'; BOARDER='BoarderGroup'
    POKEFANM='PokefanMGroup'; KIMONO_GIRL='KimonoGirlGroup'; TWINS='TwinsGroup'; POKEFANF='PokefanFGroup'
    OFFICER='OfficerGroup'; GRUNTF='GruntFGroup'; SCIENTIST='ScientistGroup'
}

$consts = @{}
$current = $null
Get-Content $ConstantsPath | ForEach-Object {
    if ($_ -match '^\s*trainerclass\s+(\w+)') { $current = $Matches[1]; $consts[$current] = [System.Collections.Generic.List[string]]@(); return }
    if ($_ -match '^\s*const\s+(\w+)' -and $current) { [void]$consts[$current].Add($Matches[1]) }
}

$bandByKey = @{}
$trainerRe = [regex]'(?m)^\s*(?:loadtrainer|trainer)\s+(\w+)\s*,\s*(\w+)'
Get-ChildItem $MapsPath -Filter *.asm | ForEach-Object {
    $mapName = $_.BaseName
    if (-not $MapBand.ContainsKey($mapName)) { return }
    $band = $MapBand[$mapName]
    $content = Get-Content $_.FullName -Raw
    foreach ($m in $trainerRe.Matches($content)) {
        $cls = $m.Groups[1].Value
        $cname = $m.Groups[2].Value
        if (-not $ClassToGroup.ContainsKey($cls)) { continue }
        $group = $ClassToGroup[$cls]
        if ($SkipGroups.Contains($group)) { continue }
        $list = $consts[$cls]
        if (-not $list) { continue }
        $idx = $list.IndexOf($cname) + 1
        if ($idx -le 0) { continue }
        $key = "$group|$idx"
        if ($GymSlots.Contains($key)) { continue }
        if (-not $bandByKey.ContainsKey($key) -or $band -gt $bandByKey[$key]) {
            $bandByKey[$key] = $band
        }
    }
}
foreach ($k in $BossBand.Keys) { $bandByKey[$k] = $BossBand[$k] }

$lines = [System.Collections.Generic.List[string]](Get-Content $PartiesPath)
$group = $null
$partyIdx = 0
$monLineIdx = New-Object System.Collections.Generic.List[int]
$updated = 0

for ($i = 0; $i -lt $lines.Count; $i++) {
    $line = $lines[$i]

    if ($line -match '^(\w+Group):$') {
        if ($group -and $partyIdx -gt 0) {
            $key = "$group|$partyIdx"
            if (-not $SkipGroups.Contains($group) -and -not $GymSlots.Contains($key) -and $bandByKey.ContainsKey($key)) {
                $band = $bandByKey[$key]
                $size = $monLineIdx.Count
                if ($size -gt 0) {
                    $level = $band - $size + 1
                    if ($level -lt 2) { $level = 2 }
                    foreach ($li in $monLineIdx) {
                        if ($lines[$li] -match '^(\tdb)\s+\d+,(.*)$') {
                            $prefix = $Matches[1]
                            $suffix = $Matches[2]
                            $newLine = "$prefix $level,$suffix"
                            if ($lines[$li] -ne $newLine) { $updated++ }
                            $lines[$li] = $newLine
                        }
                    }
                }
            }
        }
        $group = $Matches[1]
        $partyIdx = 0
        $monLineIdx.Clear()
        continue
    }

    if ($line -match '^\t; [A-Z0-9_]+ \((\d+)\)' -and $group) {
        $nextPartyIdx = [int]$Matches[1]
        if ($partyIdx -gt 0) {
            $key = "$group|$partyIdx"
            if (-not $SkipGroups.Contains($group) -and -not $GymSlots.Contains($key) -and $bandByKey.ContainsKey($key)) {
                $band = $bandByKey[$key]
                $size = $monLineIdx.Count
                if ($size -gt 0) {
                    $level = $band - $size + 1
                    if ($level -lt 2) { $level = 2 }
                    foreach ($li in $monLineIdx) {
                        if ($lines[$li] -match '^(\tdb)\s+\d+,(.*)$') {
                            $prefix = $Matches[1]
                            $suffix = $Matches[2]
                            $newLine = "$prefix $level,$suffix"
                            if ($lines[$li] -ne $newLine) { $updated++ }
                            $lines[$li] = $newLine
                        }
                    }
                }
            }
        }
        $partyIdx = $nextPartyIdx
        $monLineIdx.Clear()
        continue
    }

    if ($partyIdx -gt 0 -and $group -and $line -match '^\tdb\s+\d+,') {
        [void]$monLineIdx.Add($i)
    }
}

if ($group -and $partyIdx -gt 0) {
    $key = "$group|$partyIdx"
    if (-not $SkipGroups.Contains($group) -and -not $GymSlots.Contains($key) -and $bandByKey.ContainsKey($key)) {
        $band = $bandByKey[$key]
        $size = $monLineIdx.Count
        if ($size -gt 0) {
            $level = $band - $size + 1
            if ($level -lt 2) { $level = 2 }
            foreach ($li in $monLineIdx) {
                if ($lines[$li] -match '^(\tdb)\s+\d+,(.*)$') {
                    $prefix = $Matches[1]
                    $suffix = $Matches[2]
                    $newLine = "$prefix $level,$suffix"
                    if ($lines[$li] -ne $newLine) { $updated++ }
                    $lines[$li] = $newLine
                }
            }
        }
    }
}

$utf8NoBom = New-Object System.Text.UTF8Encoding $false
$content = ($lines -join "`n") + "`n"
[System.IO.File]::WriteAllText($PartiesPath, $content, $utf8NoBom)
Write-Host "Density levels applied: $updated mon lines changed, $($bandByKey.Count) trainer slots mapped"
