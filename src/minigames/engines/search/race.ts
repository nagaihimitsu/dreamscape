import type { MiniGameRating, MiniGameRules } from "../../contract";
import { searchEnding, searchRules, type SearchEnding, type SearchGame, type SearchRecord, type SearchSetup } from "./engine";

// A race of rounds on the search engine (balloon_spotting, tower_lights, fanous_glow): each round has one thing to find
// and her own time (`limitMs`): not found by then, she finds it. A wrong one is only a look (the player looks at the
// next); 「どこ？」 hands her the round; doing nothing is waiting for her. The rating (★, the result card only) is by how
// many rounds the player found first, then the time and the wrong looks. Pure.

/** The button that hands her the round on show (「どこ？」). */
export const SEARCH_RACE_ASK = "ask";

/** One round of a race: how many places, which of them is the find, and her own time (ms; rounded, at least 1). */
export interface SearchRaceRound {
  spots: number;
  target: number;
  limitMs: number;
}

/** A race's setup from its rounds. */
export function searchRaceSetup(rounds: readonly SearchRaceRound[]): SearchSetup {
  return {
    rounds: rounds.map((round) => ({ spots: round.spots, targets: [round.target], limitMs: Math.max(1, Math.round(round.limitMs)) })),
    // A wrong one is only a look: the player looks at the next.
    wrongLimit: null,
    buttons: [{ id: SEARCH_RACE_ASK, presses: 1, ends: "round" }],
    timeLimitMs: null,
    // Her own time runs every round: doing nothing is waiting for her.
    idleMs: null,
    idleEnds: "round",
  };
}

/**
 * How many rounds the player found first, from how the race ended. Endings other than the last round found or helped are
 * never sent by the play (no wrong limit, no play button, no time limit); were they, the rounds left would be hers.
 */
export function searchRaceFound(ending: SearchEnding, rounds: number): number {
  return ending.kind === "found" || ending.kind === "helped" ? Math.max(0, rounds - ending.helped) : 0;
}

/** The outcomes of a race told by who found the rounds: every one the player (`all_you`), some her (`together`), all her. */
export type SearchRaceOutcome = "all_you" | "together" | "all_her";

/** A race game of those outcomes from its setup. */
export function searchRaceGame<Params>(setup: (params: Params) => SearchSetup): SearchGame<Params, SearchRaceOutcome> {
  return {
    setup,
    outcome: (ending, params) => {
      const rounds = setup(params).rounds.length;
      const found = searchRaceFound(ending, rounds);
      if (found >= rounds) return "all_you";
      return found <= 0 ? "all_her" : "together";
    },
    // together: the first found, the rest pointed out (searchRaceRules writes that record itself).
    auto: (outcome) => (outcome === "all_you" ? { kind: "found", misses: 0 } : { kind: "button", button: SEARCH_RACE_ASK }),
  };
}

/**
 * How the race went (the result card's ★ only; never saved, never Ink), in step with the outcome: every round found with
 * no wrong look within `starMs` ★3, every round found ★2, some found ★1, none not rated. The score is the time and the
 * wrong looks, or how many she let you have.
 */
export function searchRaceRating(record: SearchRecord, setup: SearchSetup, starMs: number): MiniGameRating | null {
  const ending = searchEnding(record, setup);
  const rounds = setup.rounds.length;
  const found = searchRaceFound(ending, rounds);
  if (found === 0) return null;
  if (found < rounds) return { stars: 1, scoreJa: `${rounds}つのうち${found}つ、先に見つけた` };
  const endMs = typeof record?.endMs === "number" && Number.isFinite(record.endMs) ? record.endMs : null;
  // Tenths rounded up: a time over the ★3 bar never reads as the bar itself.
  const seconds = endMs === null ? null : `${(Math.ceil(endMs / 100) / 10).toFixed(1)}秒`;
  if (ending.misses === 0 && endMs !== null && endMs <= starMs) return { stars: 3, ...(seconds ? { scoreJa: `${seconds}で全部` } : {}) };
  const looked = ending.misses > 0 ? `・見間違い ${ending.misses}` : "";
  return { stars: 2, ...(seconds ? { scoreJa: `${seconds}${looked}（★3は見間違いなしで${(starMs / 1000).toFixed(1)}秒まで）` } : {}) };
}

/** A race's rules: the engine's, with the race's rating and, for `together`, the first round found and the rest hers. */
export function searchRaceRules<Params, Outcome extends string>(game: SearchGame<Params, Outcome>, starMs: number): MiniGameRules<Params, Outcome, SearchRecord> {
  const rules = searchRules(game);
  return {
    ...rules,
    autoRecord: (outcome, params) => {
      const setup = game.setup(params);
      // Together: the first round found by the player, the rest pointed out by her (a practice of one round: hers).
      if (outcome === "together" && setup.rounds.length > 1)
        return { actions: [{ spot: setup.rounds[0].targets[0] }, ...setup.rounds.slice(1).map(() => ({ button: SEARCH_RACE_ASK }))], lapse: null };
      return rules.autoRecord(outcome, params);
    },
    rate: (record, params) => searchRaceRating(record, game.setup(params), starMs),
  };
}
