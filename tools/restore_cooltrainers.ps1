$root = Split-Path $PSScriptRoot -Parent
$bakPath = Join-Path $root 'data\trainers\parties.asm.bak'
$partiesPath = Join-Path $root 'data\trainers\parties.asm'
$bak = Get-Content $bakPath -Raw
$cur = Get-Content $partiesPath -Raw
foreach ($g in @('CooltrainerMGroup','CooltrainerFGroup')) {
    $pat = "(?ms)($([regex]::Escape($g)):.*?)(?=^\w+Group:|\Z)"
    if ($bak -match $pat) { $block = $Matches[1] } else { throw "Missing $g in backup" }
    if ($cur -match $pat) {
        $cur = $cur.Replace($Matches[1], $block)
        Write-Host "Restored $g"
    }
}
Set-Content -Path $partiesPath -Value $cur -NoNewline
Write-Host 'Done.'
