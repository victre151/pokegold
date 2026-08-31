$lines = Get-Content 'C:\Users\Victre\Desktop\pokegold\data\pokemon\evos_attacks.asm'
$name = ''
$moves = @()
$levels = @()
$dups = [System.Collections.ArrayList]@()

function Flush-Block {
    param([string]$n, [array]$mv)
    if ($null -eq $mv -or $mv.Count -eq 0) { return }
    $seen = @{}
    foreach ($m in $mv) {
        if ($seen.ContainsKey($m)) {
            [void]$dups.Add("${n}|${m}")
        } else { $seen[$m] = $true }
    }
}

foreach ($line in $lines) {
    if ($line -match '^(\w+)EvosAttacks:') {
        Flush-Block $name $moves
        $name = $Matches[1]
        $moves = @()
    } elseif ($line -match '^\tdb (\d+), (\w+)') {
        $moves += ,($Matches[2])
    }
}
Flush-Block $name $moves

"=== DUPLICATE MOVES : $($dups.Count) ==="
$dups | Sort-Object
