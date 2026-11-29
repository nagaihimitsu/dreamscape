import type { MiniGameRating, MiniGameRules } from "../contract";
import { searchAutoRecord, searchEnding, type SearchEnding, type SearchGame, type SearchRecord, type SearchSetup } from "../engines/search/engine";

// The balloon's spotting game (docs/13 2.4): a search skin of three rounds. Over Luxor's west bank at dawn, the heroine
// starts a game of spotting from the basket: she names a place below, and whoever points at it first has found it. Round
// 1, compare: the two seated colossi among other pairs in the fields (two palms, two haystacks, two cows, two huts, two
// minibuses). Round 2, shape: the queen's temple of three terraces under the cliff among other steps and blocks (the
// cliff's own ledges, a car park's rows, a white block, a fallen stone ruin). Round 3, watch (the climax): the child
// waving at the balloons among people in the fields; the child waves both arms in bursts, and two others lift an arm
// between them (a farmer's hoe, a man shading his eyes). Each round has its own time (`limitMs`): she finds it then
// (「見っけ！」), and the round is hers. A wrong one is only a look (she says what it is). 「どこ？」 has her point it out.
// Outcomes: every round found by the player (`all_you`), some by her (`together`), all by her (`all_her`). The rating (★,
// the result card only) adds the time and the wrong looks. The bursts are on the field's clock from the round's start
// (balloonActive: the skin draws them); the outcome never reads a time. Nothing is random. Pure.
// The practice (`warmup`, shorter and simpler than the real game, never its preview) is a look of its own: one round,
// four other balloons seen from above, the striped one to find, gone by BALLOON_WARMUP_MS (she points it out then); none
// of the real rounds' places, pairs or people.

export type BalloonOutcome = "all_you" | "together" | "all_her";
export interface BalloonParams {
  /** The practice's own look (the definition's practice sets it; never in a story). */
  warmup?: "yes";
}

/** One thing to point at: its ID, what the button reads out (a number: never which is the find, docs/13 2.13), and where it is (percent of the ground). */
export interface BalloonSpot {
  id: string;
  labelJa: string;
  x: number;
  y: number;
}

/** Round 1: the pairs in the fields; the colossi are the find. */
export const BALLOON_ROUND_1: readonly BalloonSpot[] = [
  { id: "palms", labelJa: "畑のもの1", x: 22, y: 26 },
  { id: "haystacks", labelJa: "畑のもの2", x: 74, y: 22 },
  { id: "huts", labelJa: "畑のもの3", x: 46, y: 42 },
  { id: "colossi", labelJa: "畑のもの4", x: 70, y: 60 },
  { id: "cows", labelJa: "畑のもの5", x: 24, y: 66 },
  { id: "buses", labelJa: "畑のもの6", x: 52, y: 82 },
];
/** Round 2: the steps and blocks under the cliff; the terraced temple is the find. */
export const BALLOON_ROUND_2: readonly BalloonSpot[] = [
  { id: "ledges", labelJa: "崖のあたり1", x: 22, y: 16 },
  { id: "ruin", labelJa: "崖のあたり2", x: 82, y: 24 },
  { id: "temple", labelJa: "崖のあたり3", x: 52, y: 38 },
  { id: "block", labelJa: "崖のあたり4", x: 26, y: 62 },
  { id: "parking", labelJa: "崖のあたり5", x: 74, y: 68 },
];
/** Round 3: the people in the fields; the waving child is the find. */
export const BALLOON_ROUND_3: readonly BalloonSpot[] = [
  { id: "farmer", labelJa: "畑の人1", x: 20, y: 30 },
  { id: "basket", labelJa: "畑の人2", x: 50, y: 22 },
  { id: "shade", labelJa: "畑の人3", x: 84, y: 30 },
  { id: "donkey", labelJa: "畑の人4", x: 28, y: 64 },
  { id: "child", labelJa: "畑の人5", x: 74, y: 56 },
  { id: "sitting", labelJa: "畑の人6", x: 54, y: 76 },
];
export const BALLOON_ROUNDS = [BALLOON_ROUND_1, BALLOON_ROUND_2, BALLOON_ROUND_3] as const;
/** Each round's find (its index in the round's spots). */
export const BALLOON_TARGETS = [3, 2, 4] as const;

/** The practice's balloons below (four seen from above), and its find: the striped one. */
export const BALLOON_WARMUP_SPOTS: readonly BalloonSpot[] = [
  { id: "plain", labelJa: "気球1", x: 24, y: 34 },
  { id: "rings", labelJa: "気球2", x: 70, y: 28 },
  { id: "stripes", labelJa: "気球3", x: 34, y: 70 },
  { id: "dots", labelJa: "気球4", x: 76, y: 70 },
];
export const BALLOON_WARMUP_TARGET = 2;
/** The practice's own time (ms): not found by then, she points it out and the practice is over. */
export const BALLOON_WARMUP_MS = 4000;
export const balloonWarmup = (params: BalloonParams): boolean => params.warmup === "yes";

/** The game's numbers (E1; Debug's room may change them for its next play). Times of a round are from its start. */
export type BalloonTuning = {
  /** Each round's own time: she finds it then. */
  herMs1: number;
  herMs2: number;
  herMs3: number;
  /** ★3: every round found, no wrong look, and the whole game within this long. */
  starMs: number;
  /** Round 3: the child's waves (both arms) come first at, every, for (ms of the round). */
  waveFirstMs: number;
  waveEveryMs: number;
  waveForMs: number;
  /** Round 3's feints at the same pace: the farmer's hoe goes up, the man shades his eyes (one arm each). */
  hoeMs: number;
  shadeMs: number;
  feintForMs: number;
};
export const BALLOON_TUNING: BalloonTuning = {
  herMs1: 7000, herMs2: 7000, herMs3: 6000, starMs: 7500,
  waveFirstMs: 1300, waveEveryMs: 2300, waveForMs: 900, hoeMs: 500, shadeMs: 2300, feintForMs: 800,
};

/** A moment that comes again and again: on from `first`, for `length`, every `every` (ms of the round). */
export const balloonBurst = (ms: number, first: number, every: number, length: number): boolean =>
  ms >= first && (every > 0 ? (ms - first) % every : ms - first) < length;

/** Whether a round-3 person lifts their arms at a time of the round: the child's waves, the hoe, the shading hand. */
export function balloonActive(id: string, ms: number, tuning: BalloonTuning = BALLOON_TUNING): boolean {
  const every = Math.max(1, tuning.waveEveryMs);
  if (id === "child") return balloonBurst(ms, tuning.waveFirstMs, every, tuning.waveForMs);
  if (id === "farmer") return balloonBurst(ms, tuning.hoeMs, every, tuning.feintForMs);
  if (id === "shade") return balloonBurst(ms, tuning.shadeMs, every, tuning.feintForMs);
  return false;
}

/** The least a tell shows (ms): a wave or a feint shorter than this is a flicker, not a gesture to read. */
export const BALLOON_MIN_TELL_MS = 500;

/** Why a tuning would make the game unfair (Debug's room lists them; none: fair). */
export function balloonFairness(tuning: BalloonTuning): string[] {
  const problems: string[] = [];
  for (const [name, ms] of [["herMs1", tuning.herMs1], ["herMs2", tuning.herMs2], ["herMs3", tuning.herMs3]] as const)
    if (ms < 4000) problems.push(`${name} ${ms} is shorter than 4000 (time to look)`);
  if (tuning.waveForMs < BALLOON_MIN_TELL_MS) problems.push(`waveForMs ${tuning.waveForMs} is shorter than ${BALLOON_MIN_TELL_MS}: the wave flickers`);
  if (tuning.feintForMs < BALLOON_MIN_TELL_MS) problems.push(`feintForMs ${tuning.feintForMs} is shorter than ${BALLOON_MIN_TELL_MS}`);
  if (tuning.waveEveryMs < tuning.waveForMs) problems.push("waveEveryMs is shorter than waveForMs: the child never stops waving (nothing to watch for)");
  if (tuning.waveFirstMs + 2 * tuning.waveEveryMs > tuning.herMs3) problems.push("fewer than three waves before she finds the child");
  if (tuning.starMs < tuning.waveFirstMs + 2500) problems.push("starMs is too short for ★3 to be reachable after the first wave");
  return problems;
}

const ASK = "ask";

export const balloonSetupFor = (tuning: BalloonTuning) => (params: BalloonParams): SearchSetup => ({
  rounds: balloonWarmup(params) ? [{ spots: BALLOON_WARMUP_SPOTS.length, targets: [BALLOON_WARMUP_TARGET], limitMs: BALLOON_WARMUP_MS }] : [
    { spots: BALLOON_ROUND_1.length, targets: [BALLOON_TARGETS[0]], limitMs: Math.max(1, Math.round(tuning.herMs1)) },
    { spots: BALLOON_ROUND_2.length, targets: [BALLOON_TARGETS[1]], limitMs: Math.max(1, Math.round(tuning.herMs2)) },
    { spots: BALLOON_ROUND_3.length, targets: [BALLOON_TARGETS[2]], limitMs: Math.max(1, Math.round(tuning.herMs3)) },
  ],
  // A wrong one is only a look: the player looks at the next.
  wrongLimit: null,
  buttons: [{ id: ASK, presses: 1, ends: "round" }],
  timeLimitMs: null,
  // Her own time runs every round: doing nothing is waiting for her.
  idleMs: null,
  idleEnds: "round",
});

/** How many rounds the player found first, from how the game ended. */
const foundByPlayer = (ending: SearchEnding, rounds: number) => Math.max(0, rounds - ending.helped);

export const balloonGameFor = (tuning: BalloonTuning): SearchGame<BalloonParams, BalloonOutcome> => {
  const setup = balloonSetupFor(tuning);
  return {
    setup,
    outcome: (ending, params) => {
      const rounds = setup(params).rounds.length;
      // Endings other than the last round found or helped are never sent by the play (no wrong limit, no play button, no
      // time limit); were they, the rounds left would be hers.
      const helped = ending.kind === "found" || ending.kind === "helped" ? ending.helped : rounds;
      if (helped <= 0) return "all_you";
      return helped >= rounds ? "all_her" : "together";
    },
    auto: (outcome) => {
      switch (outcome) {
        case "all_you": return { kind: "found", misses: 0 };
        // together: the first found, the rest pointed out (balloonRulesFor writes that record itself).
        case "together":
        case "all_her": return { kind: "button", button: ASK };
      }
    },
  };
};

/**
 * How the game went (the result card's ★ only; never saved, never Ink), in step with the outcome: every round found with
 * no wrong look within the time ★3, every round found ★2, some found ★1, none not rated. The score is the time and the
 * wrong looks, or how many she let you have.
 */
export function balloonRating(record: SearchRecord, params: BalloonParams, tuning: BalloonTuning): MiniGameRating | null {
  const setup = balloonSetupFor(tuning)(params);
  const ending = searchEnding(record, setup);
  const rounds = setup.rounds.length;
  const found = ending.kind === "found" || ending.kind === "helped" ? foundByPlayer(ending, rounds) : 0;
  if (found === 0) return null;
  if (found < rounds) return { stars: 1, scoreJa: `${rounds}つのうち${found}つ、先に見つけた` };
  const endMs = typeof record?.endMs === "number" && Number.isFinite(record.endMs) ? record.endMs : null;
  const seconds = endMs === null ? null : `${(Math.ceil(endMs / 100) / 10).toFixed(1)}秒`;
  const inTime = endMs !== null && endMs <= tuning.starMs;
  if (ending.misses === 0 && inTime) return { stars: 3, ...(seconds ? { scoreJa: `${seconds}で全部` } : {}) };
  const looked = ending.misses > 0 ? `・見間違い ${ending.misses}` : "";
  const bar = `（★3は見間違いなしで${(tuning.starMs / 1000).toFixed(1)}秒まで）`;
  return { stars: 2, ...(seconds ? { scoreJa: `${seconds}${looked}${bar}` } : {}) };
}

export function balloonRulesFor(tuning: BalloonTuning): MiniGameRules<BalloonParams, BalloonOutcome, SearchRecord> {
  const game = balloonGameFor(tuning);
  return {
    outcomeOf: (record, params) => game.outcome(searchEnding(record, game.setup(params)), params),
    autoRecord: (outcome, params) => {
      const setup = game.setup(params);
      // Together: the first round found by the player, the rest pointed out by her (a practice of one round: hers).
      if (outcome === "together" && setup.rounds.length > 1)
        return { actions: [{ spot: setup.rounds[0].targets[0] }, ...setup.rounds.slice(1).map(() => ({ button: ASK }))], lapse: null };
      return searchAutoRecord(game.auto(outcome, params), setup);
    },
    rate: (record, params) => balloonRating(record, params, tuning),
  };
}
export const balloonRules = balloonRulesFor(BALLOON_TUNING);
