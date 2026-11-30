import type { MiniGameRating, MiniGameRules } from "../contract";
import { searchEnding, searchRules, type SearchEnding, type SearchGame, type SearchRecord, type SearchSetup } from "../engines/search/engine";

// The tower's night game (docs/13 2.4): a search skin of three rounds. From the Cairo Tower's deck at night, the heroine
// starts a game of spotting lights (her idea): she says what to look for, and whoever points at it first has found it.
// Round 1, watch the river (the light that moves AND blinks): the small launch among a moored restaurant boat (steady,
// still), a ferry and a felucca (steady, moving) and a marker light (blinking, still). Round 2, the haze: the lit mosque
// with two minarets among a one-minaret mosque, a dome hall, a tower block and a hotel, while a haze comes and goes over
// the hill (hazeAt: the shapes are plain in the clear stretches). Round 3, the flow (the climax): the road bridge with
// cars streaming both ways among a rail bridge with a standing lit train, a bridge of lamps and no cars, a road along the
// river and a flyover that never crosses it (it must cross the river AND have cars). Each round has her own time
// (`limitMs`): she finds it then (「見つけた！」), with a warning first (「あ……もしかして」). A wrong one is only a look (she
// says what it is). 「どこ？」 hands her the round.
// Outcomes: every round found by the player (`all_you`), some by her (`together`), all by her (`all_her`). The rating (★, the
// result card only) adds the time and the wrong looks. The blink and the haze are on the field's clock from the round's
// start (towerBlinkOn, towerHaze: the skin draws them); the outcome never reads a time. Nothing is random. Pure.
// The practice (`warmup`, shorter and simpler than the real game, never its preview) is one round of four boats on the
// river, the one blinking to find (four seconds, then she points it out).

export type TowerOutcome = "all_you" | "together" | "all_her";
export interface TowerParams {
  /** The practice's own look (the definition's practice sets it; never in a story). */
  warmup?: "yes";
}

/** One thing to point at: its ID, what the button reads out (a number: never which is the find), where it is (percent of the field) and, for a long thing, its size (percent of the field's width). */
export interface TowerSpot {
  id: string;
  labelJa: string;
  x: number;
  y: number;
  w?: number;
  h?: number;
}

/** Round 1: the boats and lights on the river; the launch (moving and blinking) is the find. */
export const TOWER_ROUND_1: readonly TowerSpot[] = [
  { id: "moored", labelJa: "川の灯り1", x: 36, y: 26 },
  { id: "ferry", labelJa: "川の灯り2", x: 62, y: 40 },
  { id: "buoy", labelJa: "川の灯り3", x: 48, y: 58 },
  { id: "launch", labelJa: "川の灯り4", x: 38, y: 76 },
  { id: "felucca", labelJa: "川の灯り5", x: 66, y: 84 },
];
/** Round 2: the lit buildings on the hill; the mosque with two minarets is the find. */
export const TOWER_ROUND_2: readonly TowerSpot[] = [
  { id: "block", labelJa: "丘の明かり1", x: 22, y: 30 },
  { id: "minaret_one", labelJa: "丘の明かり2", x: 74, y: 26 },
  { id: "minaret_two", labelJa: "丘の明かり3", x: 50, y: 48 },
  { id: "dome", labelJa: "丘の明かり4", x: 26, y: 68 },
  { id: "hotel", labelJa: "丘の明かり5", x: 74, y: 72 },
];
/** Round 3: the lines of lights across and along the river; the road bridge with cars is the find. */
export const TOWER_ROUND_3: readonly TowerSpot[] = [
  { id: "riverside", labelJa: "灯りの線1", x: 88, y: 50, w: 14, h: 64 },
  { id: "rail", labelJa: "灯りの線2", x: 50, y: 22, w: 56, h: 11 },
  { id: "bridge", labelJa: "灯りの線3", x: 50, y: 48, w: 56, h: 11 },
  { id: "lamps", labelJa: "灯りの線4", x: 50, y: 74, w: 56, h: 11 },
  { id: "flyover", labelJa: "灯りの線5", x: 11, y: 46, w: 14, h: 44 },
];
export const TOWER_ROUNDS = [TOWER_ROUND_1, TOWER_ROUND_2, TOWER_ROUND_3] as const;
/** Each round's find (its index in the round's spots). */
export const TOWER_TARGETS = [3, 2, 2] as const;

/** The practice's boats on the river, and its find: the one that blinks. */
export const TOWER_WARMUP_SPOTS: readonly TowerSpot[] = [
  { id: "moored", labelJa: "川の灯り1", x: 30, y: 30 },
  { id: "buoy", labelJa: "川の灯り2", x: 68, y: 40 },
  { id: "ferry", labelJa: "川の灯り3", x: 36, y: 64 },
  { id: "felucca", labelJa: "川の灯り4", x: 70, y: 78 },
];
export const TOWER_WARMUP_TARGET = 1;
/** The practice's own time (ms): not found by then, she points it out and the practice is over. */
export const TOWER_WARMUP_MS = 4000;
export const towerWarmup = (params: TowerParams): boolean => params.warmup === "yes";

/** What blinks (round 1 and the practice): the marker light and the launch. */
export const TOWER_BLINKERS: readonly string[] = ["buoy", "launch"];
/** What moves on the river (round 1): the launch, the ferry and the felucca drift along. */
export const TOWER_DRIFTERS: readonly string[] = ["launch", "ferry", "felucca"];

/** The game's numbers (E1; Debug's room may change them for its next play). Times of a round are from its start. */
export type TowerTuning = {
  /** Each round's own time: she finds it then. */
  herMs1: number;
  herMs2: number;
  herMs3: number;
  /** ★3: every round found, no wrong look, and the whole game within this long. */
  starMs: number;
  /** A blinking light is on for the first half of every blinkMs. */
  blinkMs: number;
  /** Round 2's haze comes and goes once every hazeMs; its veil is at most hazeMax (0 to 1) over the hill. */
  hazeMs: number;
  hazeMax: number;
  /** One lap of the cars' streaks (round 3), and the boats' drift to and fro (round 1). */
  flowMs: number;
  driftMs: number;
};
export const TOWER_TUNING: TowerTuning = { herMs1: 7000, herMs2: 7500, herMs3: 7000, starMs: 9000, blinkMs: 1000, hazeMs: 3200, hazeMax: 0.78, flowMs: 900, driftMs: 9000 };

/** Whether a blinking light is on at a time of its round. */
export const towerBlinkOn = (ms: number, tuning: TowerTuning = TOWER_TUNING): boolean => (((ms % tuning.blinkMs) + tuning.blinkMs) % tuning.blinkMs) < tuning.blinkMs / 2;

/** How thick the haze is over the hill (0 clear to hazeMax) at a time of its round: it starts clear, thickens, thins, and so on. */
export function towerHaze(ms: number, tuning: TowerTuning = TOWER_TUNING): number {
  return tuning.hazeMax * (0.5 - 0.5 * Math.cos((2 * Math.PI * Math.max(0, ms)) / tuning.hazeMs));
}
/** The haze is thin enough to read the shapes below this. */
export const TOWER_HAZE_CLEAR = 0.3;

/** The longest a blink may be off (ms) and the fastest it may blink: slower than a strobe, fast enough to be seen to blink. */
export const TOWER_MIN_BLINK_MS = 800;

/** Why a tuning would make the game unfair (Debug's room lists them; none: fair). */
export function towerFairness(tuning: TowerTuning): string[] {
  const problems: string[] = [];
  for (const [name, ms] of [["herMs1", tuning.herMs1], ["herMs2", tuning.herMs2], ["herMs3", tuning.herMs3]] as const)
    if (ms < 4000) problems.push(`${name} ${ms} is shorter than 4000 (time to look)`);
  if (tuning.blinkMs < TOWER_MIN_BLINK_MS) problems.push(`blinkMs ${tuning.blinkMs} is faster than ${TOWER_MIN_BLINK_MS}: a strobe, not a blink`);
  if (tuning.blinkMs > 2500) problems.push(`blinkMs ${tuning.blinkMs} is slower than 2500: it would not be seen to blink before she finds it`);
  if (tuning.hazeMs < 2400) problems.push(`hazeMs ${tuning.hazeMs} is shorter than 2400: the haze flickers`);
  if (tuning.hazeMax > 0.9) problems.push(`hazeMax ${tuning.hazeMax} is above 0.9: the shapes are lost in it`);
  if (tuning.herMs2 < 2 * tuning.hazeMs) problems.push("fewer than two hazes come and go before she finds the mosque");
  const samples = Array.from({ length: 100 }, (_, index) => towerHaze((index / 100) * tuning.hazeMs, tuning));
  if (samples.filter((haze) => haze < TOWER_HAZE_CLEAR).length < 35) problems.push("the haze is thick for most of its cycle (the shapes are plain less than a third of it)");
  if (tuning.herMs1 < 3 * tuning.blinkMs) problems.push("fewer than three blinks before she finds the launch");
  if (tuning.flowMs < 400) problems.push(`flowMs ${tuning.flowMs} is shorter than 400: the streaks blur`);
  if (tuning.starMs < 4000) problems.push("starMs is too short for ★3 to be reachable");
  return problems;
}

const ASK = "ask";

export const towerSetupFor = (tuning: TowerTuning) => (params: TowerParams): SearchSetup => ({
  rounds: towerWarmup(params) ? [{ spots: TOWER_WARMUP_SPOTS.length, targets: [TOWER_WARMUP_TARGET], limitMs: TOWER_WARMUP_MS }] : [
    { spots: TOWER_ROUND_1.length, targets: [TOWER_TARGETS[0]], limitMs: Math.max(1, Math.round(tuning.herMs1)) },
    { spots: TOWER_ROUND_2.length, targets: [TOWER_TARGETS[1]], limitMs: Math.max(1, Math.round(tuning.herMs2)) },
    { spots: TOWER_ROUND_3.length, targets: [TOWER_TARGETS[2]], limitMs: Math.max(1, Math.round(tuning.herMs3)) },
  ],
  // A wrong one is only a look: the player looks at the next.
  wrongLimit: null,
  buttons: [{ id: ASK, presses: 1, ends: "round" }],
  timeLimitMs: null,
  // Her own time runs every round: doing nothing is waiting for her.
  idleMs: null,
  idleEnds: "round",
});

export const towerGameFor = (tuning: TowerTuning): SearchGame<TowerParams, TowerOutcome> => {
  const setup = towerSetupFor(tuning);
  return {
    setup,
    outcome: (ending: SearchEnding, params) => {
      const rounds = setup(params).rounds.length;
      // Endings other than the last round found or helped are never sent by the play; were they, the rounds left would be hers.
      const helped = ending.kind === "found" || ending.kind === "helped" ? ending.helped : rounds;
      if (helped <= 0) return "all_you";
      return helped >= rounds ? "all_her" : "together";
    },
    auto: (outcome) => {
      switch (outcome) {
        case "all_you": return { kind: "found", misses: 0 };
        // together: the first found, the rest pointed out (towerRulesFor writes that record itself).
        case "together":
        case "all_her": return { kind: "button", button: ASK };
      }
    },
  };
};

/**
 * How the game went (the result card's ★ only; never saved, never Ink), in step with the outcome: every round found with
 * no wrong look within the time ★3, every round found ★2, some found ★1, none not rated.
 */
export function towerRating(record: SearchRecord, params: TowerParams, tuning: TowerTuning): MiniGameRating | null {
  const setup = towerSetupFor(tuning)(params);
  const ending = searchEnding(record, setup);
  const rounds = setup.rounds.length;
  const helped = ending.kind === "found" || ending.kind === "helped" ? ending.helped : rounds;
  const found = Math.max(0, rounds - helped);
  if (found === 0) return null;
  if (found < rounds) return { stars: 1, scoreJa: `${rounds}つのうち${found}つ、先に見つけた` };
  const endMs = typeof record?.endMs === "number" && Number.isFinite(record.endMs) ? record.endMs : null;
  const seconds = endMs === null ? null : `${(Math.ceil(endMs / 100) / 10).toFixed(1)}秒`;
  if (ending.misses === 0 && endMs !== null && endMs <= tuning.starMs) return { stars: 3, ...(seconds ? { scoreJa: `${seconds}で全部` } : {}) };
  const looked = ending.misses > 0 ? `・見間違い ${ending.misses}` : "";
  return { stars: 2, ...(seconds ? { scoreJa: `${seconds}${looked}（★3は見間違いなしで${(tuning.starMs / 1000).toFixed(1)}秒まで）` } : {}) };
}

export function towerRulesFor(tuning: TowerTuning): MiniGameRules<TowerParams, TowerOutcome, SearchRecord> {
  const game = towerGameFor(tuning);
  return {
    ...searchRules(game),
    autoRecord: (outcome, params) => {
      const setup = game.setup(params);
      // Together: the first round found by the player, the rest pointed out by her (a practice of one round: hers).
      if (outcome === "together" && setup.rounds.length > 1)
        return { actions: [{ spot: setup.rounds[0].targets[0] }, ...setup.rounds.slice(1).map(() => ({ button: ASK }))], lapse: null };
      return searchRules(game).autoRecord(outcome, params);
    },
    rate: (record, params) => towerRating(record, params, tuning),
  };
}
export const towerRules = towerRulesFor(TOWER_TUNING);
