import type { MiniGameRules } from "../contract";
import type { SearchEnding, SearchGame, SearchRecord, SearchSetup } from "../engines/search/engine";
import { SEARCH_RACE_ASK, searchRaceFound, searchRaceRules, searchRaceSetup } from "../engines/search/race";

// The letter against the lamp (docs/13 2.4): a search skin of two rounds. On the night sleeper from Cairo to Luxor, the
// heroine holds the grandmother's tea-stained letter against the berth lamp; where the ink washed away, the pen's pressure
// left grooves in the paper, which catch the light as it passes. The lamp sways with the train (letterLampX), and its
// light crosses the letter to and fro: the washed patch with the grooves glints as the light passes over it (the find).
// The other patches are tea rings and plain blotches (nothing in the light), a fold crease (one long line glints, never
// short strokes) and, in round 2, the back's writing showing through (strokes seen all the time, mirrored, that never
// glint). Round 1 reads 「上りと下り」, round 2 「二つそろえて」. Each round has her own time (`limitMs`): she finds it
// then. A wrong one is only a look (she says what it is). 「どこ？」 hands her the round.
// Outcomes: both found by the player (`both_read`), one by her (`one_read`), both by her (`her_read`). The rating (★, the
// result card only) adds the time and the wrong looks. The lamp's sway is on the field's clock from the round's start (the
// skin draws it); the outcome never reads a time. Nothing is random. Pure.
// The practice (`warmup`, shorter and simpler than the real game, never its preview) is one round of four patches, the one
// with grooves to find (four seconds, then she points it out).

export type LetterOutcome = "both_read" | "one_read" | "her_read";
export interface LetterParams {
  /** The practice's own look (the definition's practice sets it; never in a story). */
  warmup?: "yes";
}

/** What a washed patch is: a tea ring, a plain blotch, a fold crease, the back showing through, or the pen's grooves (the find). */
export type LetterPatch = "tea" | "blot" | "crease" | "through" | "groove";

/** One patch to point at: its ID, what it is, what the button reads out (a number: never which is the find), and where it is (percent of the field). */
export interface LetterSpot {
  id: string;
  kind: LetterPatch;
  labelJa: string;
  x: number;
  y: number;
}

const patch = (id: string, kind: LetterPatch, index: number, x: number, y: number): LetterSpot => ({ id, kind, labelJa: `にじみ${index + 1}`, x, y });

/** Round 1: the grooves of 「上りと下り」 among tea rings, a blotch and a fold crease. */
export const LETTER_ROUND_1: readonly LetterSpot[] = [
  patch("tea_a", "tea", 0, 28, 30), patch("crease", "crease", 1, 70, 28), patch("blot", "blot", 2, 40, 50),
  patch("groove", "groove", 3, 72, 58), patch("tea_b", "tea", 4, 30, 72),
];
/** Round 2: the grooves of 「二つそろえて」 among the back's writing showing through, a blotch, a tea ring and a fold crease. */
export const LETTER_ROUND_2: readonly LetterSpot[] = [
  patch("blot", "blot", 0, 68, 30), patch("through", "through", 1, 30, 38), patch("groove", "groove", 2, 58, 56),
  patch("tea", "tea", 3, 26, 68), patch("crease", "crease", 4, 74, 74),
];
export const LETTER_ROUNDS = [LETTER_ROUND_1, LETTER_ROUND_2] as const;
/** Each round's find (its index in the round's spots). */
export const LETTER_TARGETS = [3, 2] as const;
/** What each round reads, once found (by either). */
export const LETTER_PHRASES = ["上りと下り", "二つそろえて"] as const;

/** The practice's patches, and its find: the grooves. */
export const LETTER_WARMUP_SPOTS: readonly LetterSpot[] = [
  patch("tea", "tea", 0, 30, 34), patch("groove", "groove", 1, 68, 40), patch("blot", "blot", 2, 34, 66), patch("crease", "crease", 3, 70, 72),
];
export const LETTER_WARMUP_TARGET = 1;
/** The practice's own time (ms): not found by then, she points it out and the practice is over. */
export const LETTER_WARMUP_MS = 4000;
export const letterWarmup = (params: LetterParams): boolean => params.warmup === "yes";

/** The game's numbers (E1; Debug's room may change them for its next play). Times of a round are from its start. */
export type LetterTuning = {
  /** Each round's own time: she finds it then. */
  herMs1: number;
  herMs2: number;
  /** ★3: both found, no wrong look, and the whole game within this long. */
  starMs: number;
  /** The lamp sways across the letter and back once every swayMs; its light reaches lightHalf (percent of the field) either side of it. */
  swayMs: number;
  lightHalf: number;
};
export const LETTER_TUNING: LetterTuning = { herMs1: 7500, herMs2: 7500, starMs: 9000, swayMs: 3600, lightHalf: 14 };

/** How far the lamp sways either side of the middle (percent of the field). */
const SWAY_REACH = 36;

/** Where the lamp's light is across the field (percent) at a time of its round: from the middle to the right, back and over to the left. */
export const letterLampX = (ms: number, tuning: LetterTuning = LETTER_TUNING): number =>
  50 + SWAY_REACH * Math.sin((2 * Math.PI * Math.max(0, ms)) / Math.max(1, tuning.swayMs));

/** Whether the light is over a place across the field (percent) at a time of its round. */
export const letterLit = (x: number, ms: number, tuning: LetterTuning = LETTER_TUNING): boolean => Math.abs(letterLampX(ms, tuning) - x) < tuning.lightHalf;

/** The least a patch stays lit in a pass (ms): shorter is a flicker, not a glint to see. */
export const LETTER_MIN_LIT_MS = 400;

/** The shortest whole pass of the light over a place (ms, sampled over two sways from the first moment it is dark there). */
function shortestPass(x: number, tuning: LetterTuning): number {
  const step = 10;
  let start = 0;
  while (start < tuning.swayMs && letterLit(x, start, tuning)) start += step;
  let shortest = Infinity;
  let run = 0;
  for (let ms = start; ms <= start + tuning.swayMs * 2; ms += step) {
    if (letterLit(x, ms, tuning)) run += step;
    else if (run > 0) {
      shortest = Math.min(shortest, run);
      run = 0;
    }
  }
  return shortest;
}

/** Why a tuning would make the game unfair (Debug's room lists them; none: fair). */
export function letterFairness(tuning: LetterTuning): string[] {
  const problems: string[] = [];
  for (const [name, ms] of [["herMs1", tuning.herMs1], ["herMs2", tuning.herMs2]] as const) {
    if (ms < 4000) problems.push(`${name} ${ms} is shorter than 4000 (time to look)`);
    if (ms < 2 * tuning.swayMs) problems.push(`${name}: the light passes the letter fewer than twice before she finds it`);
  }
  if (tuning.swayMs < 2000) problems.push(`swayMs ${tuning.swayMs} is shorter than 2000: the light flickers across`);
  if (tuning.lightHalf > 22) problems.push(`lightHalf ${tuning.lightHalf} lights most of the letter at once: nothing to watch for`);
  for (const spots of [...LETTER_ROUNDS, LETTER_WARMUP_SPOTS]) {
    for (const spot of spots) {
      const pass = shortestPass(spot.x, tuning);
      if (pass === Infinity) problems.push(`${spot.labelJa} (${spot.id}) is never lit`);
      else if (pass < LETTER_MIN_LIT_MS) problems.push(`${spot.labelJa} (${spot.id}) is lit only ${pass} ms at a pass`);
    }
  }
  if (tuning.starMs < 4000) problems.push("starMs is too short for ★3 to be reachable");
  return problems;
}

export const letterSetupFor = (tuning: LetterTuning) => (params: LetterParams): SearchSetup => searchRaceSetup(letterWarmup(params)
  ? [{ spots: LETTER_WARMUP_SPOTS.length, target: LETTER_WARMUP_TARGET, limitMs: LETTER_WARMUP_MS }]
  : [
    { spots: LETTER_ROUND_1.length, target: LETTER_TARGETS[0], limitMs: tuning.herMs1 },
    { spots: LETTER_ROUND_2.length, target: LETTER_TARGETS[1], limitMs: tuning.herMs2 },
  ]);

export const letterGameFor = (tuning: LetterTuning): SearchGame<LetterParams, LetterOutcome> => {
  const setup = letterSetupFor(tuning);
  return {
    setup,
    outcome: (ending: SearchEnding, params) => {
      const rounds = setup(params).rounds.length;
      const found = searchRaceFound(ending, rounds);
      if (found >= rounds) return "both_read";
      return found <= 0 ? "her_read" : "one_read";
    },
    // one_read: the first found, the second pointed out (letterRulesFor writes that record itself).
    auto: (outcome) => (outcome === "both_read" ? { kind: "found", misses: 0 } : { kind: "button", button: SEARCH_RACE_ASK }),
  };
};

/** The rules: the race's, with `one_read`'s record (the first found by the player, the second hers). */
export const letterRulesFor = (tuning: LetterTuning): MiniGameRules<LetterParams, LetterOutcome, SearchRecord> => {
  const game = letterGameFor(tuning);
  const rules = searchRaceRules(game, tuning.starMs);
  return {
    ...rules,
    autoRecord: (outcome, params) => {
      const setup = game.setup(params);
      if (outcome === "one_read" && setup.rounds.length > 1)
        return { actions: [{ spot: setup.rounds[0].targets[0] }, ...setup.rounds.slice(1).map(() => ({ button: SEARCH_RACE_ASK }))], lapse: null };
      return rules.autoRecord(outcome, params);
    },
  };
};
export const letterRules = letterRulesFor(LETTER_TUNING);
