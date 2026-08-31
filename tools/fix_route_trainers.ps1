# Thematic route + gym trainer party fixer
# Route trainers = class species pool. Gym trainers (exact Group|Index) = that gym's type specialty.
$root = Split-Path $PSScriptRoot -Parent
$partiesPath = Join-Path $root 'data\trainers\parties.asm'
$statsDir = Join-Path $root 'data\pokemon\base_stats'
$content = Get-Content $partiesPath -Raw

$routeGroups = @(
    'YoungsterGroup','SchoolboyGroup','BirdKeeperGroup','LassGroup',
    'BeautyGroup','PokemaniacGroup','GentlemanGroup','SkierGroup',
    'TeacherGroup','BugCatcherGroup','FisherGroup','SwimmerMGroup',
    'SwimmerFGroup','SailorGroup','SuperNerdGroup','GuitaristGroup',
    'HikerGroup','BikerGroup','BurglarGroup','FirebreatherGroup',
    'JugglerGroup','BlackbeltGroup','PsychicGroup','PicnickerGroup',
    'CamperGroup','SageGroup','MediumGroup','BoarderGroup',
    'PokefanMGroup','PokefanFGroup','TwinsGroup',
    'CooltrainerMGroup','CooltrainerFGroup'
)

$speciesTypes = @{}
Get-ChildItem $statsDir -Filter '*.asm' | ForEach-Object {
    $text = Get-Content $_.FullName -Raw
    if ($text -match '(?ms)db\s+(\w+)\s*;\s*\d+\s+.*?db\s+([\w_]+),\s+([\w_]+)\s*;\s*type') {
        $speciesTypes[$Matches[1].ToUpper()] = @($Matches[2].ToUpper(), $Matches[3].ToUpper())
    }
}

function Get-Types($species) {
    $s = $species.ToUpper()
    if ($speciesTypes.ContainsKey($s)) { return $speciesTypes[$s] }
    return @('NORMAL')
}

function Has-Type($species, [string[]]$allowed) {
    if ($null -eq $allowed -or $allowed.Count -eq 0) { return $true }
    foreach ($t in (Get-Types $species)) { if ($allowed -contains $t) { return $true } }
    return $false
}

# Pokered / Crystal inspired species pools per class
$themePools = @{
    'YoungsterGroup'      = @{ early=@('RATTATA','PIDGEY','SPEAROW','WEEDLE','CATERPIE'); mid=@('RATTATA','EKANS','SPEAROW','ZUBAT','SANDSHREW','NIDORAN_M','PIDGEY'); late=@('RATICATE','FEAROW','GOLBAT','NIDORINO','RATICATE','FEAROW') }
    'SchoolboyGroup'      = @{ early=@('ODDISH','BELLSPROUT','MAGNEMITE','VOLTORB'); mid=@('GLOOM','WEEPINBELL','MAGNETON','ELECTRODE'); late=@('VILEPLUME','VICTREEBEL','MAGNETON','ELECTRODE') }
    'BirdKeeperGroup'     = @{ early=@('PIDGEY','SPEAROW','DODUO','ZUBAT'); mid=@('PIDGEOTTO','FEAROW','GOLBAT','DODUO','NOCTOWL'); late=@('PIDGEOT','FEAROW','CROBAT','DODRIO','NOCTOWL','FARFETCH_D') }
    'LassGroup'           = @{ early=@('PIDGEY','RATTATA','NIDORAN_F','NIDORAN_M','JIGGLYPUFF','ODDISH','BELLSPROUT'); mid=@('NIDORINA','CLEFAIRY','MEOWTH','PIKACHU','PARAS','GLOOM','SNUBBULL'); late=@('NIDORINA','WIGGLYTUFF','GRANBULL','BELLOSSOM','PERSIAN','FURRET') }
    'BugCatcherGroup'     = @{ early=@('CATERPIE','WEEDLE','PARAS','PINECO','SPINARAK'); mid=@('BUTTERFREE','BEEDRILL','PARAS','PINECO','LEDYBA','VENONAT'); late=@('BUTTERFREE','BEEDRILL','PARASECT','FORRETRESS','ARIADOS','LEDIAN') }
    'HikerGroup'          = @{ early=@('GEODUDE','MACHOP','ONIX','SANDSHREW','CUBONE','ZUBAT','DUNSPARCE','GLIGAR'); mid=@('GRAVELER','MACHOKE','GOLBAT','SANDSLASH','MAROWAK','DUGTRIO','DUNSPARCE','GLIGAR'); late=@('GOLEM','MACHAMP','STEELIX','CROBAT','RHYDON','DUGTRIO','MAROWAK','SANDSLASH','DUNSPARCE','GLIGAR') }
    'BlackbeltGroup'      = @{ early=@('MACHOP','MANKEY','TYROGUE'); mid=@('MACHOKE','PRIMEAPE','TYROGUE','HITMONLEE'); late=@('MACHAMP','PRIMEAPE','HITMONLEE','HITMONCHAN','HITMONTOP') }
    'FisherGroup'         = @{ early=@('MAGIKARP','GOLDEEN','PSYDUCK','POLIWAG','TENTACOOL'); mid=@('GYARADOS','SEAKING','GOLDUCK','POLIWHIRL','SHELLDER'); late=@('GYARADOS','SEAKING','KINGDRA','POLIWRATH','CLOYSTER') }
    'SwimmerMGroup'       = @{ early=@('HORSEA','GOLDEEN','PSYDUCK','SHELLDER','TENTACOOL'); mid=@('SEADRA','SEAKING','GOLDUCK','CLOYSTER','TENTACOOL'); late=@('KINGDRA','STARMIE','CLOYSTER','QUAGSIRE','TENTACRUEL') }
    'SwimmerFGroup'       = @{ early=@('HORSEA','GOLDEEN','STARYU','MARILL','PSYDUCK'); mid=@('SEADRA','SEAKING','STARYU','AZUMARILL','GOLDUCK'); late=@('KINGDRA','STARMIE','AZUMARILL','DEWGONG','LANTURN') }
    'SailorGroup'         = @{ early=@('MACHOP','POLIWAG','GOLDEEN','KRABBY','TENTACOOL'); mid=@('MACHOKE','POLIWHIRL','SEAKING','KINGLER','SHELLDER'); late=@('POLIWRATH','KINGLER','TENTACRUEL','MANTINE','CLOYSTER') }
    'GuitaristGroup'      = @{ early=@('MAGNEMITE','VOLTORB','PIKACHU','ELEKID'); mid=@('MAGNETON','ELECTRODE','PIKACHU','FLAAFFY'); late=@('MAGNETON','ELECTRODE','RAICHU','AMPHAROS','ELECTABUZZ') }
    'FirebreatherGroup'   = @{ early=@('VULPIX','GROWLITHE','MAGBY','SLUGMA'); mid=@('NINETALES','GROWLITHE','MAGCARGO','CYNDAQUIL'); late=@('NINETALES','ARCANINE','MAGMAR','TYPHLOSION','MAGCARGO') }
    'PsychicGroup'        = @{ early=@('ABRA','DROWZEE','NATU','SLOWPOKE'); mid=@('KADABRA','DROWZEE','NATU','GASTLY','MR__MIME'); late=@('ALAKAZAM','HYPNO','XATU','GENGAR','ESPEON','MR__MIME') }
    'SageGroup'           = @{ early=@('BELLSPROUT','HOOTHOOT','PIDGEY'); mid=@('WEEPINBELL','NOCTOWL','GLOOM'); late=@('VICTREEBEL','NOCTOWL','BELLOSSOM','HAUNTER','GASTLY','MISDREAVUS') }
    'MediumGroup'         = @{ early=@('GASTLY','DROWZEE','NATU'); mid=@('HAUNTER','HYPNO','NATU','MISDREAVUS'); late=@('GENGAR','HYPNO','XATU','MISDREAVUS','KADABRA') }
    'SkierGroup'          = @{ early=@('SWINUB','SHELLDER','JYNX'); mid=@('SWINUB','DEWGONG','JYNX','SNEASEL','DELIBIRD'); late=@('PILOSWINE','DEWGONG','JYNX','CLOYSTER','DELIBIRD') }
    'PicnickerGroup'      = @{ early=@('HOPPIP','ODDISH','PONYTA','PHANPY','BELLSPROUT'); mid=@('SKIPLOOM','GLOOM','RAPIDASH','PHANPY','WEEPINBELL'); late=@('JUMPLUFF','BELLOSSOM','RAPIDASH','DONPHAN','VICTREEBEL') }
    'CamperGroup'         = @{ early=@('NIDORAN_M','NIDORAN_F','BELLSPROUT','SPEAROW','DIGLETT','SANDSHREW'); mid=@('NIDORINO','NIDORINA','WEEPINBELL','FEAROW','DIGLETT','GRAVELER'); late=@('NIDOKING','NIDOQUEEN','VICTREEBEL','FEAROW','GOLEM','SANDSLASH') }
    'BeautyGroup'         = @{ early=@('SNUBBULL','MEOWTH','CLEFAIRY','JIGGLYPUFF','ODDISH','BELLSPROUT'); mid=@('GRANBULL','PERSIAN','CLEFAIRY','JIGGLYPUFF','GLOOM','WEEPINBELL'); late=@('GRANBULL','PERSIAN','CLEFABLE','WIGGLYTUFF','BELLOSSOM','JUMPLUFF') }
    'GentlemanGroup'      = @{ early=@('GROWLITHE','MEOWTH','PONYTA','NIDORAN_M'); mid=@('PERSIAN','RAPIDASH','NIDORINO','ARCANINE'); late=@('ARCANINE','PERSIAN','RAPIDASH','NIDOKING','MAGNETON','ELECTRODE') }
    'TeacherGroup'        = @{ early=@('CLEFAIRY','JIGGLYPUFF','BELLSPROUT'); mid=@('CLEFAIRY','JIGGLYPUFF','WEEPINBELL'); late=@('CLEFABLE','WIGGLYTUFF','VICTREEBEL') }
    'PokemaniacGroup'     = @{ early=@('SLOWPOKE','RHYHORN','LICKITUNG','CUBONE'); mid=@('SLOWPOKE','RHYHORN','LICKITUNG','TANGELA','CHARMANDER'); late=@('SLOWBRO','RHYDON','LICKITUNG','KANGASKHAN','CHARMELEON','URSARING') }
    'BurglarGroup'        = @{ early=@('VULPIX','GROWLITHE','KOFFING','MAGBY'); mid=@('NINETALES','GROWLITHE','WEEZING','MAGCARGO'); late=@('NINETALES','ARCANINE','WEEZING','MAGMAR','TYPHLOSION') }
    'BikerGroup'          = @{ early=@('KOFFING','GRIMER','EKANS'); mid=@('WEEZING','MUK','ARBOK','KOFFING'); late=@('WEEZING','MUK','HOUNDOOM','ARBOK') }
    'JugglerGroup'        = @{ early=@('VOLTORB','DROWZEE','ABRA'); mid=@('ELECTRODE','DROWZEE','KADABRA','MR__MIME'); late=@('ELECTRODE','HYPNO','ALAKAZAM','MR__MIME','KADABRA') }
    'SuperNerdGroup'      = @{ early=@('VOLTORB','MAGNEMITE','KOFFING'); mid=@('ELECTRODE','MAGNETON','GRIMER','KOFFING'); late=@('ELECTRODE','MAGNETON','MUK','PORYGON2','WEEZING') }
    'BoarderGroup'        = @{ early=@('SWINUB','SHELLDER','JYNX'); mid=@('SWINUB','DEWGONG','JYNX','SNEASEL','PILOSWINE'); late=@('PILOSWINE','CLOYSTER','JYNX','DEWGONG','DELIBIRD') }
    'PokefanMGroup'       = @{ early=@('PICHU','PIKACHU','MEOWTH','GROWLITHE'); mid=@('PIKACHU','PERSIAN','GROWLITHE','RAICHU'); late=@('RAICHU','PERSIAN','ARCANINE','NIDOKING') }
    'PokefanFGroup'       = @{ early=@('PIKACHU','CLEFAIRY','JIGGLYPUFF','SNUBBULL'); mid=@('PIKACHU','CLEFAIRY','SNUBBULL','GRANBULL'); late=@('RAICHU','CLEFABLE','GRANBULL','WIGGLYTUFF') }
    'TwinsGroup'          = @{ early=@('PICHU','CLEFFA','IGGLYBUFF','LEDYBA','SPINARAK','CATERPIE'); mid=@('PIKACHU','CLEFAIRY','JIGGLYPUFF','LEDIAN','ARIADOS','SKIPLOOM'); late=@('RAICHU','CLEFABLE','WIGGLYTUFF','JUMPLUFF','BELLOSSOM','GLOOM') }
    'CooltrainerMGroup'   = @{ early=@('CHARMANDER','SQUIRTLE','BULBASAUR'); mid=@('CHARMELEON','WARTORTLE','IVYSAUR','NIDORINO','GROWLITHE','WEEPINBELL','PARAS'); late=@('CHARIZARD','BLASTOISE','VENUSAUR','NIDOKING','ARCANINE','KINGLER','EXEGGCUTE','SANDSLASH','FLAREON','VICTREEBEL','PARASECT','QUAGSIRE','MAGNETON','PIDGEOT','ELECTABUZ','DRAGONAIR','KINGDRA') }
    'CooltrainerFGroup'   = @{ early=@('BULBASAUR','CHIKORITA','CYNDAQUIL','PIKACHU','EEVEE'); mid=@('IVYSAUR','BAYLEEF','WARTORTLE','FLAREON','VAPOREON','JOLTEON','NINETALES','HORSEA','WEEPINBELL','GLOOM'); late=@('VENUSAUR','MEGANIUM','BLASTOISE','STARMIE','NIDOQUEEN','RAPIDASH','BELLOSSOM','KINGDRA','PERSIAN','DRAGONAIR','AZUMARILL','VICTREEBEL','ELECTRODE','BUTTERFREE','JUMPLUFF') }
}

# Extra seeds when a gym type is not well represented in a class pool
$gymTypeSeeds = @{
    'FLYING'  = @('PIDGEY','SPEAROW','ZUBAT','DODUO')
    'BUG'     = @('CATERPIE','WEEDLE','LEDYBA','SPINARAK')
    'NORMAL'  = @('SENTRET','SNUBBULL','JIGGLYPUFF','MEOWTH')
    'GHOST'   = @('GASTLY','DROWZEE','NATU')
    'FIGHTING'= @('MACHOP','MANKEY','TYROGUE')
    'ICE'     = @('SWINUB','SHELLDER','JYNX')
    'PSYCHIC' = @('ABRA','DROWZEE','NATU','GASTLY')
    'WATER'   = @('HORSEA','GOLDEEN','PSYDUCK','SHELLDER')
    'ELECTRIC'= @('MAGNEMITE','VOLTORB','PIKACHU')
    'GRASS'   = @('ODDISH','BELLSPROUT','HOPPIP')
    'DRAGON'  = @('DRATINI','HORSEA','DUNSPARCE')
    'ROCK'    = @('GEODUDE','ONIX','SANDSHREW')
    'GROUND'  = @('GEODUDE','SANDSHREW','DIGLETT')
    'POISON'  = @('NIDORAN_F','NIDORAN_M','BELLSPROUT','EKANS')
}

# Dragon TYPE is on many species here as a secondary type (Charizard, Arbok, Onix, Gyarados…).
# Clair gym uses dragon LINES only — not every mon that happens to have Dragon in its typing.
$dragonLineFamilies = @('DRATINI','HORSEA','DUNSPARCE')

function Test-GymSpeciesAllowed([string]$Species, [string[]]$GymTypes) {
    if ($GymTypes.Count -eq 1 -and $GymTypes[0] -eq 'DRAGON') {
        return ($dragonLineFamilies -contains (Get-EvoFamily $Species))
    }
    return (Has-Type $Species $GymTypes)
}

# Gym-only per-slot overrides — keyed by parties.asm trainer index, confirmed in gym maps
$gymTrainers = @{
    'BirdKeeperGroup|1'     = @('FLYING')
    'BirdKeeperGroup|2'     = @('FLYING')
    'BugCatcherGroup|5'     = @('BUG')
    'BugCatcherGroup|6'     = @('BUG')
    'BugCatcherGroup|7'     = @('BUG')
    'TwinsGroup|1'          = @('BUG')
    'TwinsGroup|4'          = @('BUG')
    'LassGroup|1'           = @('NORMAL')
    'LassGroup|2'           = @('NORMAL')
    'BeautyGroup|1'         = @('NORMAL')
    'BeautyGroup|2'         = @('NORMAL')
    'SageGroup|5'           = @('GHOST')
    'SageGroup|6'           = @('GHOST')
    'MediumGroup|1'         = @('GHOST')
    'MediumGroup|2'         = @('GHOST')
    'BlackbeltGroup|2'      = @('FIGHTING')
    'BlackbeltGroup|4'      = @('FIGHTING')
    'BlackbeltGroup|5'      = @('FIGHTING')
    'BlackbeltGroup|7'      = @('FIGHTING')
    'SkierGroup|1'          = @('ICE')
    'SkierGroup|2'          = @('ICE')
    'BoarderGroup|1'        = @('ICE')
    'BoarderGroup|2'        = @('ICE')
    'BoarderGroup|3'        = @('ICE')
    'MediumGroup|6'         = @('PSYCHIC')
    'MediumGroup|7'         = @('PSYCHIC')
    'PsychicGroup|2'        = @('PSYCHIC')
    'PsychicGroup|11'       = @('PSYCHIC')
    'SwimmerFGroup|18'      = @('WATER')
    'SwimmerFGroup|19'      = @('WATER')
    'SwimmerMGroup|21'      = @('WATER')
    'GuitaristGroup|2'      = @('ELECTRIC')
    'GentlemanGroup|3'      = @('ELECTRIC')
    'JugglerGroup|3'        = @('ELECTRIC')
    'LassGroup|9'           = @('GRASS')
    'PicnickerGroup|19'     = @('GRASS')
    'BeautyGroup|14'        = @('GRASS')
    'TwinsGroup|5'          = @('GRASS')
    'TwinsGroup|6'          = @('GRASS')
    'CamperGroup|18'        = @('ROCK','GROUND')
    'LassGroup|3'           = @('POISON')
    'LassGroup|6'           = @('POISON')
    'PicnickerGroup|5'      = @('POISON')
    'CamperGroup|5'         = @('POISON')
    'CooltrainerMGroup|3'   = @('DRAGON')
    'CooltrainerMGroup|4'   = @('DRAGON')
    'CooltrainerMGroup|5'   = @('DRAGON')
    'CooltrainerFGroup|3'   = @('DRAGON')
    'CooltrainerFGroup|4'   = @('DRAGON')
}

$levelEvo = @{
    'BULBASAUR'=@(14,'IVYSAUR'); 'IVYSAUR'=@(34,'VENUSAUR')
    'CHARMANDER'=@(16,'CHARMELEON'); 'CHARMELEON'=@(38,'CHARIZARD')
    'SQUIRTLE'=@(16,'WARTORTLE'); 'WARTORTLE'=@(36,'BLASTOISE')
    'CATERPIE'=@(7,'METAPOD'); 'METAPOD'=@(10,'BUTTERFREE')
    'WEEDLE'=@(7,'KAKUNA'); 'KAKUNA'=@(10,'BEEDRILL')
    'PIDGEY'=@(18,'PIDGEOTTO'); 'PIDGEOTTO'=@(38,'PIDGEOT')
    'RATTATA'=@(20,'RATICATE'); 'SPEAROW'=@(20,'FEAROW')
    'PIKACHU'=@(35,'RAICHU'); 'PICHU'=@(25,'PIKACHU')
    'SANDSHREW'=@(22,'SANDSLASH'); 'ZUBAT'=@(22,'GOLBAT'); 'GOLBAT'=@(45,'CROBAT')
    'ODDISH'=@(25,'GLOOM'); 'PARAS'=@(24,'PARASECT')
    'DIGLETT'=@(26,'DUGTRIO'); 'MEOWTH'=@(28,'PERSIAN')
    'GROWLITHE'=@(35,'ARCANINE'); 'POLIWAG'=@(25,'POLIWHIRL'); 'POLIWHIRL'=@(45,'POLIWRATH')
    'ABRA'=@(25,'KADABRA'); 'KADABRA'=@(45,'ALAKAZAM')
    'MACHOP'=@(25,'MACHOKE'); 'MACHOKE'=@(45,'MACHAMP')
    'BELLSPROUT'=@(25,'WEEPINBELL'); 'WEEPINBELL'=@(45,'VICTREEBEL')
    'GEODUDE'=@(25,'GRAVELER'); 'GRAVELER'=@(45,'GOLEM')
    'GASTLY'=@(25,'HAUNTER'); 'HAUNTER'=@(45,'GENGAR')
    'ONIX'=@(35,'STEELIX'); 'EXEGGCUTE'=@(35,'EXEGGUTOR')
    'KOFFING'=@(35,'WEEZING'); 'RHYHORN'=@(42,'RHYDON')
    'HORSEA'=@(32,'SEADRA'); 'SEADRA'=@(45,'KINGDRA')
    'MAGNEMITE'=@(30,'MAGNETON'); 'VOLTORB'=@(30,'ELECTRODE')
    'DRATINI'=@(30,'DRAGONAIR'); 'DRAGONAIR'=@(55,'DRAGONITE')
    'CHIKORITA'=@(16,'BAYLEEF'); 'BAYLEEF'=@(36,'MEGANIUM')
    'CYNDAQUIL'=@(14,'QUILAVA'); 'QUILAVA'=@(34,'TYPHLOSION')
    'TOTODILE'=@(18,'CROCONAW'); 'CROCONAW'=@(38,'FERALIGATR')
    'HOPPIP'=@(18,'SKIPLOOM'); 'SKIPLOOM'=@(27,'JUMPLUFF')
    'SNUBBULL'=@(23,'GRANBULL'); 'PHANPY'=@(25,'DONPHAN')
    'SWINUB'=@(33,'PILOSWINE'); 'SLOWPOKE'=@(35,'SLOWBRO')
    'VULPIX'=@(35,'NINETALES'); 'JIGGLYPUFF'=@(35,'WIGGLYTUFF')
    'CLEFAIRY'=@(35,'CLEFABLE'); 'MARILL'=@(18,'AZUMARILL')
    'NIDORAN_F'=@(25,'NIDORINA'); 'NIDORINA'=@(45,'NIDOQUEEN')
    'NIDORAN_M'=@(25,'NIDORINO'); 'NIDORINO'=@(45,'NIDOKING')
    'MANKEY'=@(28,'PRIMEAPE'); 'GRIMER'=@(38,'MUK')
    'PONYTA'=@(30,'RAPIDASH'); 'DODUO'=@(31,'DODRIO')
    'SENTRET'=@(15,'FURRET'); 'HOOTHOOT'=@(20,'NOCTOWL')
    'PINECO'=@(31,'FORRETRESS'); 'SPINARAK'=@(22,'ARIADOS')
    'LEDYBA'=@(18,'LEDIAN'); 'MAGIKARP'=@(20,'GYARADOS')
    'STARYU'=@(35,'STARMIE'); 'SCYTHER'=@(35,'SCIZOR')
    'CUBONE'=@(28,'MAROWAK'); 'PSYDUCK'=@(33,'GOLDUCK')
    'GOLDEEN'=@(33,'SEAKING'); 'KRABBY'=@(28,'KINGLER')
    'SHELLDER'=@(35,'CLOYSTER'); 'SEEL'=@(34,'DEWGONG')
    'DROWZEE'=@(26,'HYPNO'); 'NATU'=@(25,'XATU')
    'MAREEP'=@(16,'FLAAFFY'); 'FLAAFFY'=@(36,'AMPHAROS')
    'SLUGMA'=@(38,'MAGCARGO'); 'MAGBY'=@(35,'MAGMAR')
    'SMOOCHUM'=@(35,'JYNX'); 'ELEKID'=@(35,'ELECTABUZZ')
    'LARVITAR'=@(30,'PUPITAR'); 'PUPITAR'=@(55,'TYRANITAR')
    'WOOPER'=@(20,'QUAGSIRE'); 'CHINCHOU'=@(27,'LANTURN')
    'EKANS'=@(23,'ARBOK'); 'TYROGUE'=@(35,'HITMONLEE')
    'VENONAT'=@(31,'VENOMOTH')
}
$genderEvo = @{ 'GLOOM'=@(45,'BELLOSSOM','VILEPLUME') }
$hitmonCycle = @('HITMONLEE','HITMONCHAN','HITMONTOP')
$revEvo = @{}
foreach ($pre in $levelEvo.Keys) { $e = $levelEvo[$pre]; $revEvo[$e[1]] = @($e[0], $pre) }
$revEvo['BELLOSSOM'] = @(45,'GLOOM'); $revEvo['VILEPLUME'] = @(45,'GLOOM')
foreach ($h in $hitmonCycle) { $revEvo[$h] = @(35,'TYROGUE') }
foreach ($pair in @(
    @('ARCANINE','GROWLITHE'),@('RAICHU','PIKACHU'),@('CLEFABLE','CLEFAIRY'),@('NINETALES','VULPIX'),
    @('WIGGLYTUFF','JIGGLYPUFF'),@('CLOYSTER','SHELLDER'),@('STEELIX','ONIX'),@('EXEGGUTOR','EXEGGCUTE'),
    @('WEEZING','KOFFING'),@('STARMIE','STARYU'),@('SCIZOR','SCYTHER'),@('JYNX','SMOOCHUM'),
    @('ELECTABUZZ','ELEKID'),@('MAGMAR','MAGBY'),@('SLOWBRO','SLOWPOKE'),@('SLOWKING','SLOWPOKE')
)) { $revEvo[$pair[0]] = @(35, $pair[1]) }

function Devolve-Species($Species, [int]$Level) {
    $s = $Species.ToUpper(); $g = 0
    while ($g -lt 12 -and $revEvo.ContainsKey($s)) {
        $g++; $r = $revEvo[$s]
        if ($Level -ge $r[0]) { break }
        $s = $r[1]
    }
    return $s
}

function Resolve-Species($Species, [int]$Level, [int]$SlotIndex, [bool]$PreferFemale) {
    $s = Devolve-Species $Species $Level; $guard = 0
    while ($guard -lt 10) {
        $guard++; $changed = $false
        if ($genderEvo.ContainsKey($s)) {
            $ge = $genderEvo[$s]
            if ($Level -ge $ge[0]) { $s = if ($PreferFemale) { $ge[1] } else { $ge[2] }; $changed = $true }
        }
        if (-not $changed -and $s -eq 'TYROGUE' -and $Level -ge 35) { $s = $hitmonCycle[$SlotIndex % 3]; $changed = $true }
        if (-not $changed -and $levelEvo.ContainsKey($s)) {
            $e = $levelEvo[$s]
            if ($Level -ge $e[0]) { $s = $e[1]; $changed = $true }
        }
        if ($s -eq 'PIKACHU' -and $Level -ge 35) { $s = 'RAICHU'; $changed = $true }
        if (-not $changed) { break }
    }
    return $s
}

function Get-EvoFamily($species) {
    $s = $species.ToUpper(); $g = 0
    while ($g -lt 20 -and $revEvo.ContainsKey($s)) {
        $g++; $s = $revEvo[$s][1]
    }
    return $s
}

function Get-Pool([string]$Group, [int]$Level) {
    if (-not $themePools.ContainsKey($Group)) { return @('RATTATA','PIDGEY','SPEAROW') }
    $p = $themePools[$Group]
    if ($Level -ge 35 -and $p.late) { return $p.late }
    if ($Level -ge 18 -and $p.mid) { return $p.mid }
    return $p.early
}

function Get-PoolSpeciesSet([string]$Group, [int]$Level) {
    $set = New-Object 'System.Collections.Generic.HashSet[string]'
    if (-not $themePools.ContainsKey($Group)) { return $set }
    $p = $themePools[$Group]
    foreach ($band in @($p.early, $p.mid, $p.late)) {
        if (-not $band) { continue }
        foreach ($c in $band) {
            [void]$set.Add($c)
            [void]$set.Add((Resolve-Species $c $Level 0 $false))
            $s = $c; $g = 0
            while ($g -lt 12 -and $revEvo.ContainsKey($s)) {
                $g++; $s = $revEvo[$s][1]
                [void]$set.Add($s)
            }
        }
    }
    return $set
}

function Test-InPool([string]$Group, [string]$Species, [int]$Level) {
    $set = Get-PoolSpeciesSet $Group $Level
    $s = $Species.ToUpper()
    if ($set.Contains($s)) { return $true }
    return $set.Contains((Devolve-Species $s $Level))
}

function Test-SpeciesAllowed([string]$Group, [string]$Species, [int]$Level, $GymTypes, [bool]$IsGymSlot) {
    if ($IsGymSlot) { return (Test-GymSpeciesAllowed $Species $GymTypes) }
    return (Test-InPool $Group $Species $Level)
}

function Get-GymPickSeeds([string]$Group, [int]$Level, [string[]]$GymTypes) {
    $seeds = New-Object 'System.Collections.Generic.List[string]'
    if ($GymTypes.Count -eq 1 -and $GymTypes[0] -eq 'DRAGON') {
        foreach ($c in $gymTypeSeeds['DRAGON']) { [void]$seeds.Add($c) }
        return ($seeds | Select-Object -Unique)
    }
    foreach ($c in (Get-Pool $Group $Level)) {
        if (Test-GymSpeciesAllowed (Resolve-Species $c $Level 0 $false) $GymTypes) { [void]$seeds.Add($c) }
    }
    foreach ($t in $GymTypes) {
        if ($gymTypeSeeds.ContainsKey($t)) {
            foreach ($c in $gymTypeSeeds[$t]) { [void]$seeds.Add($c) }
        }
    }
    return ($seeds | Select-Object -Unique)
}

function Get-GymTypes($Group, $TrainerIdx) {
    $key = "$Group|$TrainerIdx"
    if ($gymTrainers.ContainsKey($key)) { return $gymTrainers[$key] }
    return $null
}

function Pick-Thematic([string]$Group, [int]$Level, [string[]]$UsedFamilies, [int]$Slot, $GymTypes, [bool]$IsGymSlot, [bool]$PreferFemale) {
    $pool = if ($IsGymSlot) { @(Get-GymPickSeeds $Group $Level $GymTypes) } else { @(Get-Pool $Group $Level) }
    if ($pool.Count -eq 0) { $pool = @(Get-Pool $Group $Level) }
    for ($pass = 0; $pass -lt 3; $pass++) {
        $tryLevel = $Level + $pass
        foreach ($idx in 0..($pool.Count - 1)) {
            $c = $pool[($idx + $Slot + $pass) % $pool.Count]
            $r = Resolve-Species $c $tryLevel ($Slot + $idx) $PreferFemale
            if ($IsGymSlot -and -not (Test-GymSpeciesAllowed $r $GymTypes)) { continue }
            if (-not $IsGymSlot -and -not (Test-InPool $Group $r $tryLevel)) { continue }
            if ($UsedFamilies -notcontains (Get-EvoFamily $r)) { return $r }
        }
    }
    if ($IsGymSlot) {
        foreach ($c in $pool) {
            $r = Resolve-Species $c ($Level + $Slot) ($Slot + 1) $PreferFemale
            if ((Test-GymSpeciesAllowed $r $GymTypes) -and ($UsedFamilies -notcontains (Get-EvoFamily $r))) { return $r }
        }
        foreach ($t in $GymTypes) {
            if (-not $gymTypeSeeds.ContainsKey($t)) { continue }
            foreach ($c in $gymTypeSeeds[$t]) {
                $r = Resolve-Species $c ($Level + $Slot) ($Slot + 2) $PreferFemale
                if ((Test-GymSpeciesAllowed $r $GymTypes) -and ($UsedFamilies -notcontains (Get-EvoFamily $r))) { return $r }
            }
        }
    }
    return Resolve-Species $pool[0] $Level $Slot $PreferFemale
}

function Process-Group($GroupName, $Block) {
    $lines = $Block -split "`n"
    $out = New-Object System.Collections.Generic.List[string]
    $i = 0; $trainerIdx = 0
    $femaleClasses = @('LassGroup','BeautyGroup','PicnickerGroup','SwimmerFGroup','CooltrainerFGroup','PokefanFGroup','TeacherGroup','SkierGroup','TwinsGroup')
    $preferFemale = $femaleClasses -contains $GroupName

    while ($i -lt $lines.Count) {
        $line = $lines[$i]
        if ($line -match '^\t; ' -and $line -notmatch '^\t; [A-Z_]+ \(\d+\)') { $out.Add($line); $i++; continue }
        if ($line -match '^\tdb "[^"]+@", TRAINERTYPE_(\w+)') {
            $trainerIdx++
            $trainType = $Matches[1]
            $gymTypes = Get-GymTypes $GroupName $trainerIdx
            $isGym = ($null -ne $gymTypes)
            $out.Add($line); $i++
            $mons = @()
            while ($i -lt $lines.Count -and $lines[$i] -notmatch '^\tdb -1') {
                if ($lines[$i] -match '^\tdb (\d+), (\w+)') {
                    $mons += ,@([int]$Matches[1], $Matches[2].ToUpper(), $lines[$i])
                }
                $i++
            }
            if ($mons.Count -eq 0) {
                if ($i -lt $lines.Count) { $out.Add($lines[$i]); $i++ }
                continue
            }
            $flatLvl = ($mons | ForEach-Object { $_[0] } | Measure-Object -Maximum).Maximum
            $usedFamilies = @(); $slot = 0
            foreach ($m in $mons) {
                $sp, $orig = $m[1], $m[2]
                $resolved = Resolve-Species $sp $flatLvl $slot $preferFemale
                if (-not (Test-SpeciesAllowed $GroupName $resolved $flatLvl $gymTypes $isGym)) {
                    $resolved = Pick-Thematic $GroupName $flatLvl $usedFamilies $slot $gymTypes $isGym $preferFemale
                }
                $guard = 0
                while ($guard -lt 8 -and ($usedFamilies -contains (Get-EvoFamily $resolved))) {
                    $guard++
                    $try = Pick-Thematic $GroupName $flatLvl $usedFamilies ($slot + $guard) $gymTypes $isGym $preferFemale
                    if ($try -eq $resolved) { break }
                    $resolved = $try
                }
                $usedFamilies += (Get-EvoFamily $resolved)
                if ($trainType -eq 'NORMAL') { $out.Add("`tdb $flatLvl, $resolved") }
                elseif ($trainType -eq 'MOVES' -and $orig -match '^\tdb \d+, \w+,\s*(.+)$') { $out.Add("`tdb $flatLvl, $resolved,      $($Matches[1])") }
                elseif ($trainType -eq 'ITEM' -and $orig -match '^\tdb \d+, \w+,\s*(\w+)') { $out.Add("`tdb $flatLvl, $resolved, $($Matches[1])") }
                else { $out.Add($orig -replace '^\tdb \d+, \w+,', "`tdb $flatLvl, $resolved," -replace '^\tdb \d+, \w+$', "`tdb $flatLvl, $resolved") }
                $slot++
            }
            if ($i -lt $lines.Count) { $out.Add($lines[$i]); $i++ }
            continue
        }
        $out.Add($line); $i++
    }
    return ($out -join "`n")
}

foreach ($g in $routeGroups) {
    $pattern = "(?ms)(${g}:.*?)(?=^\w+Group:|\Z)"
    if ($content -match $pattern) {
        $fixed = Process-Group $g $Matches[1]
        $content = $content.Replace($Matches[1], $fixed)
        Write-Host "Themed $g"
    } else {
        Write-Warning "Group not found: $g"
    }
}
Set-Content -Path $partiesPath -Value $content -NoNewline
Write-Host 'Done.'
