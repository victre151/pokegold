$lines = Get-Content 'C:\Users\Victre\Desktop\pokegold\data\pokemon\evos_attacks.asm'
$name = ''
$levels = @()
$moves = @()
$midGaps = [System.Collections.ArrayList]@()
$capIssues = [System.Collections.ArrayList]@()
$dupIssues = [System.Collections.ArrayList]@()

function Flush-Block {
    param([string]$n, [array]$lv, [array]$mv)
    if ($null -eq $lv -or $lv.Count -lt 2) { return }
    $last = $lv.Count - 1
    for ($i = 0; $i -lt $last; $i++) {
        $delta = [int]$lv[$i+1] - [int]$lv[$i]
        $isCapStep = ($i -eq ($last - 1))
        if ($isCapStep) {
            $prev = [int]$lv[$i]
            $cap = [int]$lv[$i+1]
            if ($prev -ge 49) {
                $expected = $prev + 2
                if ($cap -ne $expected) {
                    [void]$capIssues.Add("$n|prev $prev $($mv[$i]) -> cap $cap $($mv[$i+1])|need $expected")
                }
            }
        } else {
            if ($delta -gt 2) {
                [void]$midGaps.Add("$n|$($lv[$i])|$($mv[$i])|$($lv[$i+1])|$($mv[$i+1])|+$delta")
            }
        }
    }
    $seen = @{}
    for ($j = 0; $j -lt $lv.Count; $j++) {
        if ([int]$lv[$j] -eq 1) { continue }
        $key = "$($lv[$j])"
        if ($seen.ContainsKey($key)) {
            [void]$dupIssues.Add("$n|@$key|$($mv[$j]) (also $($seen[$key]))")
        } else { $seen[$key] = $mv[$j] }
    }
}

foreach ($line in $lines) {
    if ($line -match '^(\w+)EvosAttacks:') {
        Flush-Block $name $levels $moves
        $name = $Matches[1]
        $levels = @(); $moves = @()
    } elseif ($line -match '^\tdb (\d+), (\w+)') {
        $levels += ,([int]$Matches[1])
        $moves += ,($Matches[2])
    }
}
Flush-Block $name $levels $moves

"=== MID-CURVE GAPS (delta>2, not cap step) : $($midGaps.Count) ==="
$midGaps | ForEach-Object { $_ }
""
"=== CAP STEP ERRORS (prev>=49, cap != prev+2) : $($capIssues.Count) ==="
$capIssues | ForEach-Object { $_ }
""
"=== DUPLICATE LEVELS (excl @1) : $($dupIssues.Count) ==="
$dupIssues | ForEach-Object { $_ }
