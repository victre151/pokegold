#!/usr/bin/env python3
"""Apply Johto GUIDE level curve to parties.asm and johto wild tables."""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PARTIES = ROOT / "data/trainers/parties.asm"
GRASS = ROOT / "data/wild/johto_grass.asm"
WATER = ROOT / "data/wild/johto_water.asm"

# (GroupName, party_index_1based): list of levels for each mon in party
PARTY_LEVELS: dict[tuple[str, int], list[int]] = {
    # --- Act 1 ---
    ("Rival1Group", 1): [7],
    ("Rival1Group", 2): [7],
    ("Rival1Group", 3): [7],
    ("YoungsterGroup", 1): [5],  # JOEY1
    ("YoungsterGroup", 2): [5, 5],  # MIKEY
    ("YoungsterGroup", 3): [11, 11],  # ALBERT R32
    ("YoungsterGroup", 4): [11],  # GORDON R32
    ("YoungsterGroup", 5): [15, 17, 15, 15],  # SAMUEL R34
    ("YoungsterGroup", 6): [15, 17],  # IAN R34
    ("BugCatcherGroup", 1): [5, 5],  # DON
    ("BugCatcherGroup", 4): [5, 5, 5, 5],  # WADE1
    ("BugCatcherGroup", 5): [13, 13, 13],  # BENNY gym
    ("BugCatcherGroup", 6): [13, 13],  # AL gym
    ("BugCatcherGroup", 7): [13],  # JOSH gym
    ("SageGroup", 1): [5, 5, 5],  # CHOW
    ("SageGroup", 2): [5, 5, 5],  # NICO
    ("SageGroup", 3): [5],  # JIN
    ("SageGroup", 4): [5, 5],  # TROY
    ("SageGroup", 5): [25],  # JEFFREY Ecruteak gym
    ("SageGroup", 6): [23, 23, 23, 23, 23],  # PING gym
    ("SageGroup", 7): [5, 5, 5],  # EDMOND
    ("SageGroup", 8): [5],  # NEAL
    ("SageGroup", 9): [5, 5, 7],  # LI
    ("BirdKeeperGroup", 1): [9, 9],  # ROD
    ("BirdKeeperGroup", 2): [9],  # ABE
    ("BirdKeeperGroup", 3): [15, 15],  # BRYAN R35
    ("BirdKeeperGroup", 4): [31, 29, 31, 29, 29],  # THEO lighthouse
    ("BirdKeeperGroup", 5): [27, 28, 29],  # TOBY R38
    ("BirdKeeperGroup", 6): [29, 31, 29],  # DENIS lighthouse
    ("BirdKeeperGroup", 13): [11, 11, 11],  # PETER R32
    ("FalknerGroup", 1): [11, 13],
    # --- Act 2 ---
    ("Rival1Group", 4): [15, 15, 17],
    ("Rival1Group", 5): [15, 15, 17],
    ("Rival1Group", 6): [15, 15, 17],
    ("CamperGroup", 1): [11],  # ROLAND
    ("CamperGroup", 2): [15],  # TODD R34
    ("CamperGroup", 3): [15, 15, 15],  # IVAN R35
    ("CamperGroup", 4): [15, 17],  # ELLIOT R35
    ("CamperGroup", 19): [37],  # SPENCER R43
    ("FisherGroup", 1): [11, 11, 11, 11],  # JUSTIN R32
    ("FisherGroup", 2): [11],  # RALPH1
    ("FisherGroup", 5): [11, 11],  # HENRY R32
    ("FisherGroup", 6): [37, 37, 37, 37],  # MARVIN R43
    ("FisherGroup", 7): [37],  # CHRIS R42
    ("FisherGroup", 8): [37, 37],  # ANDRE
    ("FisherGroup", 9): [37, 37, 37],  # RAYMOND
    ("PicnickerGroup", 1): [11],  # LIZ R32
    ("PicnickerGroup", 2): [15, 15, 15],  # GINA R34
    ("PicnickerGroup", 3): [15],  # BROOKE R35
    ("PicnickerGroup", 4): [15],  # KIM R35
    ("PicnickerGroup", 16): [37],  # TIFFANY R43
    ("PicnickerGroup", 17): [37],  # TIFFANY rematch
    ("PicnickerGroup", 19): [37],  # TANYA R43
    ("HikerGroup", 1): [12, 12],  # ANTHONY R33
    ("HikerGroup", 2): [11, 11, 11],  # RUSSELL Union
    ("HikerGroup", 3): [12, 12, 12],  # PHILLIP
    ("HikerGroup", 4): [12, 12],  # LEONARD
    ("HikerGroup", 5): [11],  # ANTHONY2
    ("HikerGroup", 6): [37, 37, 37],  # BENJAMIN R42
    ("HikerGroup", 7): [43, 45, 45],  # ERIK R45
    ("HikerGroup", 8): [43, 43, 45],  # MICHAEL
    ("HikerGroup", 9): [45],  # PARRY1
    ("HikerGroup", 10): [45, 45],  # TIMOTHY
    ("HikerGroup", 12): [45, 47, 47],  # ANTHONY rematch
    ("HikerGroup", 13): [45, 45, 45],  # TIM
    ("HikerGroup", 14): [45, 47],  # NOLAND
    ("HikerGroup", 15): [47, 45],  # SIDNEY
    ("HikerGroup", 16): [45, 47, 47, 45],  # KENNY
    ("HikerGroup", 17): [47],  # JIM
    ("HikerGroup", 19): [49],  # PARRY2
    ("HikerGroup", 20): [51],  # PARRY3
    ("CooltrainerMGroup", 3): [47, 47, 47],  # PAUL
    ("CooltrainerMGroup", 11): [51, 53, 53],  # BLAKE R27
    ("HikerGroup", 18): [11],  # DANIEL Union
    ("PokemaniacGroup", 1): [11],  # LARRY Union
    ("PokemaniacGroup", 2): [12, 12],  # ANDREW
    ("PokemaniacGroup", 3): [12],  # CALVIN
    ("PokemaniacGroup", 4): [37],  # SHANE R42
    ("PokemaniacGroup", 5): [37],  # BEN R43
    ("PokemaniacGroup", 6): [37],  # BRENT1
    ("PokemaniacGroup", 7): [37],  # RON
    ("FirebreatherGroup", 5): [11, 11],  # BILL Union
    ("FirebreatherGroup", 7): [11],  # RAY Union
    ("FirebreatherGroup", 2): [19],  # DICK Burned Tower
    ("FirebreatherGroup", 3): [19, 19, 19],  # NED
    ("FirebreatherGroup", 6): [15, 15],  # WALT R35
    ("CooltrainerMGroup", 1): [13, 13, 13],  # NICK Union B2
    ("CooltrainerMGroup", 2): [37, 37, 37],  # AARON Lake
    ("CooltrainerMGroup", 3): [47, 47],  # PAUL Blackthorn gym
    ("CooltrainerMGroup", 4): [47, 49],  # CODY
    ("CooltrainerMGroup", 5): [47, 49],  # MIKE
    ("CooltrainerMGroup", 8): [45, 47],  # RYAN R45
    ("CooltrainerMGroup", 11): [51, 53],  # BLAKE R27
    ("CooltrainerMGroup", 12): [51, 53],  # BRIAN
    ("CooltrainerMGroup", 19): [45],  # ALLEN R44
    ("CooltrainerFGroup", 1): [13, 11, 11, 11],  # GWEN
    ("CooltrainerFGroup", 2): [37, 37],  # LOIS
    ("CooltrainerFGroup", 3): [47],  # FRAN
    ("CooltrainerFGroup", 4): [47, 49],  # LOLA
    ("CooltrainerFGroup", 5): [15, 17],  # KATE R34
    ("CooltrainerFGroup", 6): [15, 15],  # IRENE
    ("CooltrainerFGroup", 7): [45, 43, 43],  # KELLY R45
    ("CooltrainerFGroup", 10): [51, 51, 53],  # REENA R27
    ("CooltrainerFGroup", 15): [13],  # EMMA Union
    ("CooltrainerFGroup", 16): [45, 45],  # CYBIL R44
    ("CooltrainerFGroup", 17): [15, 15],  # JENN R34
    ("GruntMGroup", 1): [13],  # Well
    ("GruntMGroup", 2): [13, 13, 13],  # Well
    ("GruntMGroup", 29): [13, 13],  # Well
    ("GruntFGroup", 1): [13, 13],  # Well
    ("TwinsGroup", 1): [13, 13],  # Azalea gym
    ("TwinsGroup", 4): [13, 13],
    ("BugsyGroup", 1): [15, 15, 17],
    # --- Act 3 Whitney ---
    ("WhitneyGroup", 1): [21, 23],
    ("LassGroup", 1): [19, 19, 19],  # CARRIE gym
    ("LassGroup", 2): [19, 19, 19],  # BRIDGET
    ("BeautyGroup", 1): [19, 19, 19],  # VICTORIA
    ("BeautyGroup", 2): [19, 19],  # SAMANTHA
    ("SchoolboyGroup", 1): [15, 15],  # JACK park
    ("SchoolboyGroup", 3): [19],  # ALAN R36
    ("PokefanMGroup", 7): [15],  # BRANDON R34
    ("PokefanMGroup", 1): [15],  # WILLIAM park
    ("PokefanFGroup", 1): [15],  # BEVERLY
    ("LassGroup", 4): [15, 15],  # KRISE park
    ("JugglerGroup", 1): [15, 15, 15, 15],  # IRWIN R35
    ("OfficerGroup", 1): [17],  # KEITH
    ("OfficerGroup", 2): [15, 15],  # DIRK
    ("SuperNerdGroup", 2): [15, 15],  # ERIC underground
    ("SuperNerdGroup", 10): [15, 15, 15, 15],  # TERU
    ("PokemaniacGroup", 11): [15],  # ISSAC
    ("PokemaniacGroup", 12): [15, 15],  # DONALD
    # --- Act 4 Morty ---
    ("Rival1Group", 7): [25, 25, 25, 27],
    ("Rival1Group", 8): [25, 25, 25, 27],
    ("Rival1Group", 9): [25, 25, 25, 27],
    ("PsychicGroup", 5): [19],  # GREG R37
    ("PsychicGroup", 7): [19, 19, 19],  # MARK R36
    ("TwinsGroup", 2): [19, 19],  # R37
    ("TwinsGroup", 3): [19, 19],
    ("MediumGroup", 1): [25, 25, 25],  # MARTHA gym
    ("MediumGroup", 2): [25, 25],  # GRACE
    ("MortyGroup", 1): [25, 25, 27, 25],
    ("KimonoGirlGroup", 2): [19],
    ("KimonoGirlGroup", 3): [19],
    ("KimonoGirlGroup", 4): [19],
    ("KimonoGirlGroup", 5): [19],
    ("KimonoGirlGroup", 6): [19],
    # --- Act 5 Chuck/Jasmine ---
    ("SailorGroup", 1): [29, 29, 29],  # EUGENE R39
    ("SailorGroup", 2): [29, 29],  # HUEY lighthouse
    ("SailorGroup", 3): [29],  # TERRELL
    ("SailorGroup", 4): [29, 29],  # KENT
    ("SailorGroup", 5): [29, 29, 29],  # ERNEST
    ("SailorGroup", 10): [29],  # HARRY R38
    ("PsychicGroup", 6): [29, 29],  # NORMAN R39
    ("SwimmerFGroup", 1): [29],  # ELAINE
    ("SwimmerFGroup", 2): [29, 29],
    ("SwimmerMGroup", 2): [29, 29],
    ("SwimmerMGroup", 3): [29, 29, 29],
    ("SwimmerFGroup", 3): [29],
    ("SwimmerFGroup", 4): [29],
    ("SwimmerFGroup", 5): [29, 29],
    ("SwimmerFGroup", 6): [29],
    ("SwimmerFGroup", 7): [29, 29],
    ("SwimmerMGroup", 4): [29, 29],
    ("SwimmerMGroup", 5): [29, 29],
    ("SwimmerMGroup", 6): [29, 29, 29],
    ("SwimmerMGroup", 7): [29],
    ("SwimmerMGroup", 8): [29, 29],
    ("GentlemanGroup", 1): [29, 29],  # PRESTON
    ("GentlemanGroup", 5): [29],  # ALFRED
    ("LassGroup", 5): [31],  # CONNIE lighthouse
    ("LassGroup", 10): [29, 29],  # DANA R38
    ("SchoolboyGroup", 10): [29],  # CHAD R38
    ("BeautyGroup", 16): [29, 29],  # VALERIE R38
    ("PokefanMGroup", 2): [29],  # DEREK R39
    ("PokefanFGroup", 2): [29],  # RUTH
    ("BlackbeltGroup", 2): [29],  # YOSHI
    ("BlackbeltGroup", 4): [29],  # LAO
    ("BlackbeltGroup", 5): [29, 31],  # NOB
    ("BlackbeltGroup", 7): [29, 29, 31],  # LUNG
    ("ChuckGroup", 1): [31, 33],
    ("JasmineGroup", 1): [33, 33, 35],
    ("BlackbeltGroup", 6): [45, 45],  # KIYO Mortar
    # --- Act 6 Pryce/Rocket ---
    ("SkierGroup", 1): [43],
    ("SkierGroup", 2): [43],
    ("BoarderGroup", 1): [43],
    ("BoarderGroup", 2): [43],
    ("BoarderGroup", 3): [43],
    ("PryceGroup", 1): [45, 45, 47],
    ("GruntMGroup", 16): [37, 37],
    ("GruntMGroup", 17): [37, 37],
    ("GruntMGroup", 18): [37, 37, 37],
    ("GruntMGroup", 19): [37, 37],
    ("GruntMGroup", 20): [37, 37],
    ("GruntMGroup", 21): [37, 37],
    ("GruntMGroup", 28): [37],
    ("GruntMGroup", 3): [49, 49],
    ("GruntMGroup", 4): [49, 49],
    ("GruntMGroup", 5): [49, 49],
    ("GruntMGroup", 6): [49, 49],
    ("GruntMGroup", 7): [49, 49, 49],
    ("GruntMGroup", 8): [49, 49],
    ("GruntMGroup", 9): [49, 49],
    ("GruntMGroup", 10): [49, 49],
    ("GruntMGroup", 11): [43, 43],
    ("GruntMGroup", 13): [43, 43],
    ("GruntMGroup", 14): [43, 43],
    ("GruntMGroup", 15): [43, 43, 43],
    ("GruntMGroup", 24): [43, 43],
    ("GruntMGroup", 25): [43, 43],
    ("GruntFGroup", 2): [49, 49],
    ("GruntFGroup", 3): [43, 43],
    ("GruntFGroup", 4): [49, 49],
    ("GruntFGroup", 5): [37, 37],
    ("ExecutiveFGroup", 1): [51, 51, 51],
    ("ExecutiveFGroup", 2): [41, 41, 43],
    ("ExecutiveMGroup", 1): [51, 51, 51],
    ("ExecutiveMGroup", 2): [51, 51, 51],
    ("ExecutiveMGroup", 3): [51, 51, 51],
    ("ExecutiveMGroup", 4): [41, 41, 41],
    ("ScientistGroup", 1): [41, 41, 41],
    ("ScientistGroup", 2): [41, 41],
    ("ScientistGroup", 3): [41, 41, 41],
    ("ScientistGroup", 4): [49, 49],
    ("ScientistGroup", 5): [49, 49],
    ("Rival1Group", 10): [41, 41, 41, 41, 43],
    ("Rival1Group", 11): [41, 41, 41, 41, 43],
    ("Rival1Group", 12): [41, 41, 41, 41, 43],
    ("BurglarGroup", 2): [43, 43],  # EDDIE underground
    ("GruntFGroup", 3): [43, 43],  # GRUNTF_3 underground
    # --- Act 7 League ---
    ("PsychicGroup", 8): [45, 45],  # PHIL R44
    ("PsychicGroup", 10): [51, 51, 53],  # GILBERT R27
    ("BirdKeeperGroup", 7): [45, 45],  # VANCE R44
    ("BirdKeeperGroup", 12): [51, 51, 53],  # JOSE R27
    ("FisherGroup", 10): [45, 45],  # WILTON
    ("FisherGroup", 22): [45],  # EDGAR
    ("PokemaniacGroup", 13): [45],  # ZACH
    ("BlackbeltGroup", 1): [45, 45],  # KENJI R45
    ("BlackbeltGroup", 3): [45, 45],  # KENJI2
    ("BlackbeltGroup", 8): [47, 47],  # KENJI3
    ("ClairGroup", 1): [49, 49, 49, 51],
    ("Rival1Group", 13): [51, 51, 51, 51, 53, 53],
    ("Rival1Group", 14): [51, 51, 51, 51, 53, 53],
    ("Rival1Group", 15): [51, 51, 51, 51, 53, 53],
    ("WillGroup", 1): [55, 55, 55, 55, 57],
    ("KogaGroup", 1): [57, 57, 57, 57, 59],
    ("BrunoGroup", 1): [59, 59, 59, 59, 61],
    ("KarenGroup", 1): [61, 61, 61, 61, 63],
    ("ChampionGroup", 1): [63, 63, 63, 63, 63, 65],
}

# Wild grass: map constant -> (min_level, max_level) for slot variety
GRASS_BANDS: dict[str, tuple[int, int]] = {
    "SPROUT_TOWER_2F": (3, 5),
    "SPROUT_TOWER_3F": (4, 6),
    "BURNED_TOWER_1F": (17, 21),
    "BURNED_TOWER_B1F": (17, 21),
    "RUINS_OF_ALPH_OUTSIDE": (7, 10),
    "SLOWPOKE_WELL_B1F": (7, 10),
    "SLOWPOKE_WELL_B2F": (9, 13),
    "MOUNT_MORTAR_1F_OUTSIDE": (41, 44),
    "MOUNT_MORTAR_1F_INSIDE": (41, 44),
    "MOUNT_MORTAR_2F_INSIDE": (41, 44),
    "MOUNT_MORTAR_B1F": (41, 44),
    "WHIRL_ISLAND_NW": (25, 29),
    "WHIRL_ISLAND_NE": (25, 29),
    "WHIRL_ISLAND_SW": (25, 29),
    "WHIRL_ISLAND_CAVE": (25, 29),
    "WHIRL_ISLAND_SE": (25, 29),
    "WHIRL_ISLAND_B1F": (26, 29),
    "WHIRL_ISLAND_B2F": (26, 29),
    "WHIRL_ISLAND_LUGIA_CHAMBER": (27, 29),
    "SILVER_CAVE_ROOM_1": (45, 48),
    "SILVER_CAVE_ROOM_2": (45, 50),
    "SILVER_CAVE_ROOM_3": (48, 51),
    "SILVER_CAVE_ITEM_ROOMS": (45, 50),
    "DARK_CAVE_VIOLET_ENTRANCE": (2, 4),
    "DARK_CAVE_BLACKTHORN_ENTRANCE": (41, 44),
    "SILVER_CAVE_OUTSIDE": (41, 44),
    "VICTORY_ROAD": (45, 48),
    "ROUTE_29": (2, 4),
    "ROUTE_30": (2, 4),
    "ROUTE_31": (2, 4),
    "ROUTE_32": (7, 10),
    "ROUTE_33": (8, 11),
    "ROUTE_34": (11, 14),
    "ROUTE_35": (11, 14),
    "ROUTE_36": (17, 20),
    "ROUTE_37": (18, 21),
    "ROUTE_38": (25, 29),
    "ROUTE_39": (25, 29),
    "ROUTE_42": (41, 44),
    "ROUTE_43": (31, 34),
    "ROUTE_44": (41, 44),
    "ROUTE_45": (41, 44),
    "ROUTE_46": (2, 4),  # optional pre-falkner side area
    "ILEX_FOREST": (11, 14),
    "NATIONAL_PARK": (11, 14),
    "UNION_CAVE_1F": (7, 10),
    "UNION_CAVE_B1F": (8, 11),
    "UNION_CAVE_B2F": (8, 11),
    "LAKE_OF_RAGE": (31, 34),
    "MAHOGANY_TOWN": (31, 34),
    "ICE_PATH_1F": (41, 44),
    "ICE_PATH_B1F": (41, 44),
    "ICE_PATH_B2F_MAHOGANY_SIDE": (41, 44),
    "ICE_PATH_B2F_BLACKTHORN_SIDE": (41, 44),
    "ICE_PATH_B3F": (41, 44),
}

WATER_BANDS: dict[str, tuple[int, int]] = {
    "RUINS_OF_ALPH_OUTSIDE": (7, 10),
    "NEW_BARK_TOWN": (2, 4),
    "CHERRYGROVE_CITY": (2, 4),
    "VIOLET_CITY": (11, 14),
    "ECRUTEAK_CITY": (17, 21),
    "CIANWOOD_CITY": (25, 29),
    "OLIVINE_CITY": (25, 29),
    "OLIVINE_PORT": (29, 33),
    "BLACKTHORN_CITY": (41, 44),
    "SILVER_CAVE_OUTSIDE": (41, 44),
    "SILVER_CAVE_ROOM_2": (45, 51),
    "ILEX_FOREST": (11, 14),
    "MOUNT_MORTAR_1F_OUTSIDE": (41, 44),
    "MOUNT_MORTAR_2F_INSIDE": (41, 44),
    "MOUNT_MORTAR_B1F": (41, 44),
    "WHIRL_ISLAND_SW": (25, 29),
    "WHIRL_ISLAND_B2F": (26, 29),
    "WHIRL_ISLAND_LUGIA_CHAMBER": (27, 29),
    "DARK_CAVE_VIOLET_ENTRANCE": (2, 4),
    "DARK_CAVE_BLACKTHORN_ENTRANCE": (41, 44),
    "ROUTE_30": (2, 4),
    "ROUTE_31": (2, 4),
    "ROUTE_32": (7, 10),
    "ROUTE_34": (11, 14),
    "ROUTE_35": (11, 14),
    "ROUTE_40": (25, 29),
    "ROUTE_41": (26, 29),
    "ROUTE_42": (41, 44),
    "ROUTE_43": (31, 34),
    "ROUTE_44": (41, 44),
    "ROUTE_45": (41, 44),
    "LAKE_OF_RAGE": (31, 34),
    "UNION_CAVE_1F": (7, 10),
    "UNION_CAVE_B1F": (8, 11),
    "UNION_CAVE_B2F": (8, 11),
    "SLOWPOKE_WELL_B1F": (7, 10),
    "DRAGONS_DEN_B1F": (43, 47),
}


def apply_parties():
    text = PARTIES.read_text(encoding="utf-8")
    lines = text.splitlines(keepends=True)
    out = []
    group = None
    party_idx = 0
    mon_idx = 0
    key = None
    levels = None

    party_header = re.compile(r"^\t; [A-Z0-9_]+ \((\d+)\)")
    group_header = re.compile(r"^([A-Za-z]+Group):")
    mon_line = re.compile(r"^(\tdb)\s+(\d+),\s")

    for line in lines:
        gm = group_header.match(line)
        if gm:
            group = gm.group(1)
            party_idx = 0
            mon_idx = 0
            key = None
            levels = None
            out.append(line)
            continue

        pm = party_header.match(line)
        if pm and group:
            party_idx = int(pm.group(1))
            mon_idx = 0
            key = (group, party_idx)
            levels = PARTY_LEVELS.get(key)
            out.append(line)
            continue

        mm = mon_line.match(line)
        if mm and levels is not None and mon_idx < len(levels):
            new_level = levels[mon_idx]
            line = f"{mm.group(1)} {new_level}, {line.split(',', 1)[1]}"
            mon_idx += 1
            out.append(line)
            continue

        out.append(line)

    PARTIES.write_text("".join(out), encoding="utf-8")
    print(f"Updated {PARTIES} ({len(PARTY_LEVELS)} party mappings)")


def scale_wild_block(block: str, lo: int, hi: int) -> str:
    """Rescale existing level spread to new lo-hi band preserving relative order."""
    pattern = re.compile(r"^(\tdb)\s+(\d+),\s+(.+)$", re.MULTILINE)
    levels = [int(m.group(2)) for m in pattern.finditer(block)]
    if not levels:
        return block
    old_lo, old_hi = min(levels), max(levels)
    if old_lo == old_hi:
        new_levels = [lo + (hi - lo) // 2] * len(levels)
    else:
        new_levels = [
            lo + (lv - old_lo) * (hi - lo) // (old_hi - old_lo) for lv in levels
        ]
    idx = 0

    def repl(m):
        nonlocal idx
        nl = new_levels[idx]
        idx += 1
        return f"{m.group(1)} {nl}, {m.group(3)}"

    return pattern.sub(repl, block)


def apply_wild_file(path: Path, bands: dict[str, tuple[int, int]], marker: str):
    text = path.read_text(encoding="utf-8")
    for name, (lo, hi) in bands.items():
        pat = re.compile(
            rf"(def_{marker}_wildmons {name}\n.*?end_{marker}_wildmons)",
            re.DOTALL,
        )
        m = pat.search(text)
        if not m:
            print(f"  skip {name} (not found in {path.name})")
            continue
        new_block = scale_wild_block(m.group(1), lo, hi)
        text = text[: m.start()] + new_block + text[m.end() :]
        print(f"  {path.name}: {name} -> {lo}-{hi}")
    path.write_text(text, encoding="utf-8")


def main():
    apply_parties()
    print("Grass wilds:")
    apply_wild_file(GRASS, GRASS_BANDS, "grass")
    print("Water wilds:")
    apply_wild_file(WATER, WATER_BANDS, "water")
    print("Done.")


if __name__ == "__main__":
    main()
