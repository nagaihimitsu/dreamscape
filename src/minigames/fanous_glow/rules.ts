import type { MiniGameRating, MiniGameRules } from "../contract";
import { searchEnding, searchRules, type SearchEnding, type SearchGame, type SearchRecord, type SearchSetup } from "../engines/search/engine";

// The lantern stall's pattern game (docs/13 2.4): a search skin of two rounds. In a Khan el-Khalili lane the seller has lit
// his lanterns, and the pierced windows throw their patterns on the board wall behind. The heroine asks about one of them
// (her idea), and the player finds the lantern it comes from before she does. Round 1, count the points: the wall's
// eight-pointed star, among a six-pointed star, a flower, a lattice, a crescent and dots. Round 2, the direction: the
// wall's crescent opens to the right; one lantern's crescent opens the same way, another's the other way. The seller sets
// the lanterns swinging in turn (fanousSwing); the wall's pattern swings with the lantern that casts it, so a player who
// cannot tell the shapes can watch for the one that moves with the wall. Each round has her own time (`limitMs`): she finds
// it then, with a warning. A wrong one is only a look. 「どこ？」 hands her the round.
// Outcomes: both found by the player with at most one wrong look (`found`); both by the player but two or more wrong looks
// (`found_slow`); one or both by her (`pointed`). The rating (★, the result card only) adds the time. Nothing is random. Pure.
// The practice (`warmup`, shorter and simpler, never the real game's preview) is one round of four lanterns, the
// eight-pointed star to find (four seconds, then she points it out).

export type FanousOutcome = "found" | "found_slow" | "pointed";
export interface FanousParams {
  /** The practice's own look (the definition's practice sets it; never in a story). */
  warmup?: "yes";
}

/** The pierced windows a lantern has. */
export type FanousWindow = "star8" | "star6" | "flower" | "lattice" | "crescent_r" | "crescent_l" | "dots";

/** One lantern to point at: its window, what the button reads out (a number: never which is the find, docs/13 2.13), and where it hangs (percent of the field). */
export interface FanousSpot {
  id: FanousWindow;
  labelJa: string;
  x: number;
  y: number;
}

const HANG = [[20, 63], [50, 66], [80, 63], [20, 87], [50, 90], [80, 87]] as const;
const hang = (ids: readonly FanousWindow[]): FanousSpot[] => ids.map((id, index) => ({ id, labelJa: `ランタン${index + 1}`, x: HANG[index][0], y: HANG[index][1] }));

/** Round 1: the wall's eight-pointed star is the find. */
export const FANOUS_ROUND_1: readonly FanousSpot[] = hang(["flower", "star6", "lattice", "dots", "star8", "crescent_l"]);
/** Round 2: the wall's crescent, opening to the right, is the find. */
export const FANOUS_ROUND_2: readonly FanousSpot[] = hang(["star8", "crescent_r", "crescent_l", "flower", "dots", "lattice"]);
export const FANOUS_ROUNDS = [FANOUS_ROUND_1, FANOUS_ROUND_2] as const;
/** Each round's find (its index in the round's spots). */
export const FANOUS_TARGETS = [4, 1] as const;
/** The windows the wall shows besides the one asked about (smaller, dimmer: the other lit lanterns). */
export const FANOUS_WALL_EXTRAS: readonly (readonly FanousWindow[])[] = [["flower", "lattice"], ["star8", "flower"]];
/** The wall's find of each round. */
export const FANOUS_WALL: readonly FanousWindow[] = ["star8", "crescent_r"];

/** The order the lanterns are set swinging in, each round (every lantern once; the find comes late in it, after a look). */
export const FANOUS_SWING_ORDER: readonly (readonly number[])[] = [[2, 0, 5, 4, 1, 3], [3, 5, 2, 0, 1, 4]];

/** The practice's lanterns, and its find: the eight-pointed star. */
export const FANOUS_WARMUP_SPOTS: readonly FanousSpot[] = [
  { id: "dots", labelJa: "ランタン1", x: 28, y: 66 }, { id: "flower", labelJa: "ランタン2", x: 72, y: 66 },
  { id: "star8", labelJa: "ランタン3", x: 28, y: 88 }, { id: "lattice", labelJa: "ランタン4", x: 72, y: 88 },
];
export const FANOUS_WARMUP_TARGET = 2;
/** The practice's own time (ms): not found by then, she points it out and the practice is over. */
export const FANOUS_WARMUP_MS = 4000;
export const fanousWarmup = (params: FanousParams): boolean => params.warmup === "yes";

/** The game's numbers (E1; Debug's room may change them for its next play). Times of a round are from its start. */
export type FanousTuning = {
  /** Each round's own time: she finds it then. */
  herMs1: number;
  herMs2: number;
  /** The first lantern swings at, then the next every, each for (ms of the round). */
  swingFirstMs: number;
  swingEveryMs: number;
  swingForMs: number;
  /** ★3: both found, no wrong look, and the whole game within this long. */
  starMs: number;
};
export const FANOUS_TUNING: FanousTuning = { herMs1: 7500, herMs2: 7500, swingFirstMs: 800, swingEveryMs: 1000, swingForMs: 800, starMs: 9000 };

/** Which lantern is swinging at a time of the round (its index), or none. The wall's pattern swings with the find's. */
export function fanousSwing(round: number, ms: number, tuning: FanousTuning = FANOUS_TUNING): number | null {
  const order = FANOUS_SWING_ORDER[round];
  if (!order || ms < tuning.swingFirstMs) return null;
  const since = ms - tuning.swingFirstMs;
  const turn = Math.floor(since / Math.max(1, tuning.swingEveryMs));
  return since - turn * tuning.swingEveryMs < tuning.swingForMs ? order[turn % order.length] : null;
}

/** The least a swing shows (ms): shorter is a flicker, not a movement to compare with the wall. */
export const FANOUS_MIN_SWING_MS = 500;

/** Why a tuning would make the game unfair (Debug's room lists them; none: fair). */
export function fanousFairness(tuning: FanousTuning): string[] {
  const problems: string[] = [];
  if (tuning.swingForMs < FANOUS_MIN_SWING_MS) problems.push(`swingForMs ${tuning.swingForMs} is shorter than ${FANOUS_MIN_SWING_MS}: the swing flickers`);
  if (tuning.swingEveryMs < tuning.swingForMs) problems.push("swingEveryMs is shorter than swingForMs: two lanterns swing at once");
  for (const [index, herMs] of [tuning.herMs1, tuning.herMs2].entries()) {
    if (herMs < 4000) problems.push(`herMs${index + 1} ${herMs} is shorter than 4000 (time to look)`);
    const turn = FANOUS_SWING_ORDER[index].indexOf(FANOUS_TARGETS[index]);
    const shown = tuning.swingFirstMs + turn * tuning.swingEveryMs + tuning.swingForMs;
    if (shown > herMs - 1000) problems.push(`round ${index + 1}: the find's swing ends at ${shown}, less than 1000 before she finds it (${herMs})`);
  }
  if (tuning.starMs < 4000) problems.push("starMs is too short for ★3 to be reachable");
  return problems;
}

const ASK = "ask";

export const fanousSetupFor = (tuning: FanousTuning) => (params: FanousParams): SearchSetup => ({
  rounds: fanousWarmup(params)
    ? [{ spots: FANOUS_WARMUP_SPOTS.length, targets: [FANOUS_WARMUP_TARGET], limitMs: FANOUS_WARMUP_MS }]
    : [
      { spots: FANOUS_ROUND_1.length, targets: [FANOUS_TARGETS[0]], limitMs: Math.max(1, Math.round(tuning.herMs1)) },
      { spots: FANOUS_ROUND_2.length, targets: [FANOUS_TARGETS[1]], limitMs: Math.max(1, Math.round(tuning.herMs2)) },
    ],
  // A wrong one is only a look: the player looks at the next.
  wrongLimit: null,
  buttons: [{ id: ASK, presses: 1, ends: "round" }],
  timeLimitMs: null,
  // Her own time runs every round: doing nothing is waiting for her.
  idleMs: null,
  idleEnds: "round",
});

/** The wrong looks from which both finds are `found_slow`. */
export const FANOUS_SLOW_LOOKS = 2;

export const fanousGameFor = (tuning: FanousTuning): SearchGame<FanousParams, FanousOutcome> => ({
  setup: fanousSetupFor(tuning),
  outcome: (ending: SearchEnding) => {
    // Endings other than the last round found or helped are never sent by the play (no wrong limit, no play button, no
    // time limit); were they, the rounds left would be hers.
    if (ending.kind !== "found" && ending.kind !== "helped") return "pointed";
    if (ending.helped > 0) return "pointed";
    return ending.misses >= FANOUS_SLOW_LOOKS ? "found_slow" : "found";
  },
  auto: (outcome) => {
    switch (outcome) {
      case "found": return { kind: "found", misses: 0 };
      case "found_slow": return { kind: "found", misses: FANOUS_SLOW_LOOKS };
      case "pointed": return { kind: "button", button: ASK };
    }
  },
});

/**
 * How the game went (the result card's ★ only; never saved, never Ink), in step with the outcome: both found with no
 * wrong look within the time ★3, both found ★2, one found ★1, none not rated.
 */
export function fanousRating(record: SearchRecord, params: FanousParams, tuning: FanousTuning): MiniGameRating | null {
  const setup = fanousSetupFor(tuning)(params);
  const ending = searchEnding(record, setup);
  const rounds = setup.rounds.length;
  const helped = ending.kind === "found" || ending.kind === "helped" ? ending.helped : rounds;
  const found = rounds - helped;
  if (found <= 0) return null;
  if (found < rounds) return { stars: 1, scoreJa: `${rounds}つのうち${found}つ、先に見つけた` };
  const endMs = typeof record?.endMs === "number" && Number.isFinite(record.endMs) ? record.endMs : null;
  const seconds = endMs === null ? null : `${(Math.ceil(endMs / 100) / 10).toFixed(1)}秒`;
  if (ending.misses === 0 && endMs !== null && endMs <= tuning.starMs) return { stars: 3, ...(seconds ? { scoreJa: `${seconds}で全部` } : {}) };
  const looked = ending.misses > 0 ? `・見間違い ${ending.misses}` : "";
  return { stars: 2, ...(seconds ? { scoreJa: `${seconds}${looked}（★3は見間違いなしで${(tuning.starMs / 1000).toFixed(1)}秒まで）` } : {}) };
}

export function fanousRulesFor(tuning: FanousTuning): MiniGameRules<FanousParams, FanousOutcome, SearchRecord> {
  return { ...searchRules(fanousGameFor(tuning)), rate: (record, params) => fanousRating(record, params, tuning) };
}
export const fanousRules = fanousRulesFor(FANOUS_TUNING);
