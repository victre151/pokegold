#!/usr/bin/env node
/**
 * Pokered-style trainer levels: flat level per party =
 *   area_trainer_band - party_size + 1
 * Skips gym-leader groups, gym trainer slots, rivals, E4, etc.
 */
const fs = require("fs");
const path = require("path");

const ROOT = path.resolve(__dirname, "..");
const PARTIES = path.join(ROOT, "data/trainers/parties.asm");
const CONSTANTS = path.join(ROOT, "constants/trainer_constants.asm");
const MAPS = path.join(ROOT, "maps");

// Route/dungeon trainer band (GUIDE segment targets)
const MAP_BAND = {
  Route30: 5,
  Route31: 5,
  Route46: 5,
  SproutTower1F: 5,
  SproutTower2F: 5,
  SproutTower3F: 5,
  Route32: 11,
  Route33: 11,
  UnionCave1F: 11,
  UnionCaveB1F: 11,
  UnionCaveB2F: 13,
  SlowpokeWellB1F: 11,
  Route34: 15,
  Route35: 15,
  NationalPark: 15,
  GoldenrodUnderground: 15,
  Route36: 19,
  Route37: 19,
  BurnedTower1F: 19,
  DanceTheater: 19,
  Route38: 27,
  Route39: 27,
  Route40: 29,
  Route41: 29,
  OlivineLighthouse2F: 31,
  OlivineLighthouse3F: 31,
  OlivineLighthouse4F: 31,
  OlivineLighthouse5F: 33,
  MountMortarB1F: 29,
  Route42: 37,
  Route43: 37,
  LakeOfRage: 37,
  TeamRocketBaseB1F: 35,
  TeamRocketBaseB2F: 35,
  TeamRocketBaseB3F: 37,
  RadioTower1F: 39,
  RadioTower2F: 39,
  RadioTower3F: 39,
  RadioTower4F: 39,
  RadioTower5F: 41,
  GoldenrodUndergroundSwitchRoomEntrances: 39,
  GoldenrodUndergroundWarehouse: 37,
  Route44: 48,
  Route45: 48,
  Route27: 53,
  VictoryRoad: 55,
  // Kanto border trainers (post-Johto league approach only)
  Route26: 53,
};

// Dungeon boss overrides (fodder band + 2)
const BOSS_BAND = {
  "SageGroup|9": 9, // LI @ Sprout Tower
};

const SKIP_GROUPS = new Set([
  "FalknerGroup",
  "WhitneyGroup",
  "BugsyGroup",
  "MortyGroup",
  "PryceGroup",
  "JasmineGroup",
  "ChuckGroup",
  "ClairGroup",
  "BrockGroup",
  "MistyGroup",
  "LtSurgeGroup",
  "ErikaGroup",
  "SabrinaGroup",
  "JanineGroup",
  "BlaineGroup",
  "WillGroup",
  "KogaGroup",
  "BrunoGroup",
  "KarenGroup",
  "ChampionGroup",
  "Rival1Group",
  "Rival2Group",
  "RedGroup",
  "BlueGroup",
  "PokemonProfGroup",
  "PKMNTrainerGroup",
]);

const GYM_SLOTS = new Set([
  "BirdKeeperGroup|1",
  "BirdKeeperGroup|2",
  "BugCatcherGroup|5",
  "BugCatcherGroup|6",
  "BugCatcherGroup|7",
  "TwinsGroup|1",
  "TwinsGroup|4",
  "LassGroup|1",
  "LassGroup|2",
  "LassGroup|3",
  "LassGroup|6",
  "LassGroup|9",
  "BeautyGroup|1",
  "BeautyGroup|2",
  "BeautyGroup|14",
  "SageGroup|5",
  "SageGroup|6",
  "MediumGroup|1",
  "MediumGroup|2",
  "MediumGroup|6",
  "MediumGroup|7",
  "BlackbeltGroup|2",
  "BlackbeltGroup|4",
  "BlackbeltGroup|5",
  "BlackbeltGroup|7",
  "SkierGroup|1",
  "SkierGroup|2",
  "BoarderGroup|1",
  "BoarderGroup|2",
  "BoarderGroup|3",
  "PsychicGroup|2",
  "PsychicGroup|11",
  "SwimmerFGroup|18",
  "SwimmerFGroup|19",
  "SwimmerMGroup|21",
  "GuitaristGroup|2",
  "GentlemanGroup|3",
  "JugglerGroup|3",
  "PicnickerGroup|19",
  "PicnickerGroup|5",
  "CamperGroup|18",
  "CamperGroup|5",
  "CooltrainerMGroup|3",
  "CooltrainerMGroup|4",
  "CooltrainerMGroup|5",
  "CooltrainerFGroup|3",
  "CooltrainerFGroup|4",
]);

const CLASS_TO_GROUP = {
  FALKNER: "FalknerGroup",
  WHITNEY: "WhitneyGroup",
  BUGSY: "BugsyGroup",
  MORTY: "MortyGroup",
  PRYCE: "PryceGroup",
  JASMINE: "JasmineGroup",
  CHUCK: "ChuckGroup",
  CLAIR: "ClairGroup",
  RIVAL1: "Rival1Group",
  RIVAL2: "Rival2Group",
  WILL: "WillGroup",
  BRUNO: "BrunoGroup",
  KAREN: "KarenGroup",
  KOGA: "KogaGroup",
  CHAMPION: "ChampionGroup",
  BROCK: "BrockGroup",
  MISTY: "MistyGroup",
  LT_SURGE: "LtSurgeGroup",
  SCIENTIST: "ScientistGroup",
  ERIKA: "ErikaGroup",
  YOUNGSTER: "YoungsterGroup",
  SCHOOLBOY: "SchoolboyGroup",
  BIRD_KEEPER: "BirdKeeperGroup",
  LASS: "LassGroup",
  JANINE: "JanineGroup",
  COOLTRAINERM: "CooltrainerMGroup",
  COOLTRAINERF: "CooltrainerFGroup",
  BEAUTY: "BeautyGroup",
  POKEMANIAC: "PokemaniacGroup",
  GRUNTM: "GruntMGroup",
  GENTLEMAN: "GentlemanGroup",
  SKIER: "SkierGroup",
  TEACHER: "TeacherGroup",
  SABRINA: "SabrinaGroup",
  BUG_CATCHER: "BugCatcherGroup",
  FISHER: "FisherGroup",
  SWIMMERM: "SwimmerMGroup",
  SWIMMERF: "SwimmerFGroup",
  SAILOR: "SailorGroup",
  SUPER_NERD: "SuperNerdGroup",
  GUITARIST: "GuitaristGroup",
  HIKER: "HikerGroup",
  BIKER: "BikerGroup",
  BLAINE: "BlaineGroup",
  BURGLAR: "BurglarGroup",
  FIREBREATHER: "FirebreatherGroup",
  JUGGLER: "JugglerGroup",
  BLACKBELT_T: "BlackbeltGroup",
  EXECUTIVEM: "ExecutiveMGroup",
  PSYCHIC_T: "PsychicGroup",
  PICNICKER: "PicnickerGroup",
  CAMPER: "CamperGroup",
  EXECUTIVEF: "ExecutiveFGroup",
  SAGE: "SageGroup",
  MEDIUM: "MediumGroup",
  BOARDER: "BoarderGroup",
  POKEFANM: "PokefanMGroup",
  KIMONO_GIRL: "KimonoGirlGroup",
  TWINS: "TwinsGroup",
  POKEFANF: "PokefanFGroup",
  OFFICER: "OfficerGroup",
  GRUNTF: "GruntFGroup",
};

function parseConstants() {
  const text = fs.readFileSync(CONSTANTS, "utf8");
  const consts = {};
  let current = null;
  for (const line of text.split(/\r?\n/)) {
    let m = line.match(/^\s*trainerclass\s+(\w+)/);
    if (m) {
      current = m[1];
      consts[current] = [];
      continue;
    }
    m = line.match(/^\s*const\s+(\w+)/);
    if (m && current) consts[current].push(m[1]);
  }
  return consts;
}

function buildTrainerBands(consts) {
  const bandByKey = {};
  const trainerRe = /^\s*(?:loadtrainer|trainer)\s+(\w+)\s*,\s*(\w+)/gm;

  for (const file of fs.readdirSync(MAPS)) {
    if (!file.endsWith(".asm")) continue;
    const mapName = file.replace(/\.asm$/, "");
    const band = MAP_BAND[mapName];
    if (band == null) continue;

    const content = fs.readFileSync(path.join(MAPS, file), "utf8");
    let m;
    while ((m = trainerRe.exec(content)) !== null) {
      const cls = m[1];
      const cname = m[2];
      const group = CLASS_TO_GROUP[cls];
      if (!group || SKIP_GROUPS.has(group)) continue;
      const list = consts[cls] || [];
      const idx = list.indexOf(cname) + 1;
      if (!idx) continue;
      const key = `${group}|${idx}`;
      if (GYM_SLOTS.has(key)) continue;
      bandByKey[key] = Math.max(bandByKey[key] || 0, band);
    }
  }

  for (const [key, band] of Object.entries(BOSS_BAND)) {
    bandByKey[key] = band;
  }
  return bandByKey;
}

function partyLevel(band, partySize) {
  return Math.max(2, band - partySize + 1);
}

function applyParties(bandByKey) {
  const lines = fs.readFileSync(PARTIES, "utf8").split(/\r?\n/);
  const out = [];
  let group = null;
  let partyIdx = 0;
  let monLines = [];
  let updated = 0;
  let skipped = 0;

  const flushParty = () => {
    if (!group || partyIdx === 0) return;
    const key = `${group}|${partyIdx}`;
    const band = bandByKey[key];
    if (band == null || SKIP_GROUPS.has(group) || GYM_SLOTS.has(key)) {
      skipped += monLines.length;
      return;
    }
    const size = monLines.length;
    if (size === 0) return;
    const level = partyLevel(band, size);
    for (const i of monLines) {
      const line = lines[i];
      const m = line.match(/^(\tdb)\s+\d+,(\s*.+)$/);
      if (m) {
        lines[i] = `${m[1]} ${level},${m[2]}`;
        updated++;
      }
    }
  };

  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    const gm = line.match(/^(\w+Group):$/);
    if (gm) {
      flushParty();
      group = gm[1];
      partyIdx = 0;
      monLines = [];
      out.push(line);
      continue;
    }

    const pm = line.match(/^\t; [A-Z0-9_]+ \((\d+)\)/);
    if (pm && group) {
      flushParty();
      partyIdx = parseInt(pm[1], 10);
      monLines = [];
      out.push(line);
      continue;
    }

    if (
      partyIdx &&
      group &&
      /^\tdb\s+\d+,/.test(line) &&
      !/db -1 ; end/.test(line)
    ) {
      monLines.push(i);
    }

    out.push(line);
  }
  flushParty();

  fs.writeFileSync(PARTIES, lines.join("\n") + "\n", "utf8");
  return { updated, mapped: Object.keys(bandByKey).length, skipped };
}

function main() {
  const consts = parseConstants();
  const bandByKey = buildTrainerBands(consts);
  const result = applyParties(bandByKey);
  console.log(
    `Density levels applied: ${result.updated} mon lines, ${result.mapped} trainer slots mapped`
  );
}

main();
