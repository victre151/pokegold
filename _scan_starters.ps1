$path = 'C:\Users\Victre\Desktop\pokegold\data\pokemon\evos_attacks.asm'
$lines = Get-Content $path
$blocks = @{}
$name = ''
$levels = @(); $moves = @()
foreach ($line in $lines) {
    if ($line -match '^(\w+)EvosAttacks:') {
        if ($name) { $blocks[$name] = @{ L = $levels; M = $moves } }
        $name = $Matches[1]; $levels = @(); $moves = @()
    } elseif ($line -match '^\tdb (\d+), (\w+)') {
        $levels += [int]$Matches[1]; $moves += $Matches[2]
    }
}
if ($name) { $blocks[$name] = @{ L = $levels; M = $moves } }

$starters = 'Chikorita','Bayleef','Meganium','Cyndaquil','Quilava','Typhlosion','Totodile','Croconaw','Feraligatr'
$errors = [System.Collections.ArrayList]@()

function Get-MoveAt($n, $lv) {
    $b = $blocks[$n]
    for ($i = 0; $i -lt $b.L.Count; $i++) { if ($b.L[$i] -eq $lv) { return $b.M[$i] } }
    return $null
}

foreach ($s in $starters) {
    $seen = @{}
    foreach ($m in $blocks[$s].M) {
        if ($seen.ContainsKey($m)) { [void]$errors.Add("$s duplicate move $m") }
        else { $seen[$m] = $true }
    }
}

# @35/@37 STAB slots
$stab = @{
    Chikorita = @('RAZOR_LEAF','SCREECH')
    Bayleef = @('RAZOR_LEAF','PSYCHIC_M')
    Meganium = @('RAZOR_LEAF','PSYCHIC_M')
    Cyndaquil = @('FLAMETHROWER','SCREECH')
    Quilava = @('FLAMETHROWER','CRUNCH')
    Typhlosion = @('FLAMETHROWER','CRUNCH')
    Totodile = @('WATERFALL','SUBMISSION')
    Croconaw = @('WATERFALL','SUBMISSION')
    Feraligatr = @('WATERFALL','SUBMISSION')
}
foreach ($s in $starters) {
    $m35 = Get-MoveAt $s 35; $m37 = Get-MoveAt $s 37
    if ($m35 -ne $stab[$s][0]) { [void]$errors.Add("$s @35=$m35 want $($stab[$s][0])") }
    if ($m37 -ne $stab[$s][1]) { [void]$errors.Add("$s @37=$m37 want $($stab[$s][1])") }
}

# No SWORDS_DANCE on fire line
foreach ($s in @('Cyndaquil','Quilava','Typhlosion')) {
    if ($blocks[$s].M -contains 'SWORDS_DANCE') { [void]$errors.Add("$s has SWORDS_DANCE") }
}

# SD only on water line among starters
foreach ($s in @('Chikorita','Bayleef','Meganium','Cyndaquil','Quilava','Typhlosion')) {
    if ($blocks[$s].M -contains 'SWORDS_DANCE') { [void]$errors.Add("$s wrongly has SWORDS_DANCE") }
}

# Typh AMNESIA, no SD
if ((Get-MoveAt Typhlosion 49) -ne 'AMNESIA') { [void]$errors.Add("Typh @49 not AMNESIA") }
if ((Get-MoveAt Typhlosion 51) -ne 'FIRE_BLAST') { [void]$errors.Add("Typh cap not FIRE_BLAST @51") }

# Feral tail
if ((Get-MoveAt Feraligatr 43) -ne 'DRAGON_RAGE') { [void]$errors.Add("Feral @43 not DRAGON_RAGE") }
if ((Get-MoveAt Feraligatr 49) -ne 'SWORDS_DANCE') { [void]$errors.Add("Feral @49 not SWORDS_DANCE") }
if ((Get-MoveAt Feraligatr 51) -ne 'HYDRO_PUMP') { [void]$errors.Add("Feral cap not HYDRO_PUMP @51") }

# Meg shift: final @37-41 = pre-final
foreach ($pair in @(@('Meganium','Bayleef'),@('Typhlosion','Quilava'),@('Feraligatr','Croconaw'))) {
    $fin = $pair[0]; $pre = $pair[1]
    foreach ($lv in 37,39,41) {
        if ((Get-MoveAt $fin $lv) -ne (Get-MoveAt $pre $lv)) {
            [void]$errors.Add("$fin @${lv} != $pre @${lv}")
        }
    }
}

# Totodile = Croconaw @31-50
for ($i = 0; $i -lt $blocks['Totodile'].L.Count; $i++) {
    $lv = $blocks['Totodile'].L[$i]
    if ($lv -ge 31) {
        if ((Get-MoveAt Totodile $lv) -ne (Get-MoveAt Croconaw $lv)) {
            [void]$errors.Add("Totodile/Croconaw mismatch @${lv}")
            break
        }
    }
}

# Cap rule
foreach ($s in $starters) {
    $L = $blocks[$s].L; $M = $blocks[$s].M
    $last = $L.Count - 1
    $prev = $L[$last-1]; $cap = $L[$last]
    if ($prev -ge 49 -and $cap -ne ($prev + 2)) {
        [void]$errors.Add("$s cap $cap prev $prev need $($prev+2)")
    }
}

if ($errors.Count -eq 0) { 'ALL STARTER CHECKS PASS' } else { $errors }
