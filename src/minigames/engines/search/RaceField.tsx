import { useEffect, useRef, useState, type CSSProperties, type ReactNode } from "react";
import { SE_VOLUME } from "../../../audio/se-rules";
import { useMiniGameKit } from "../../host/kit";
import { searchFieldMs } from "./engine";
import type { SearchFieldProps, SearchSkin } from "./EnginePlay";
import { SEARCH_RACE_ASK } from "./race";

// What the fields of a race (race.ts: balloon_spotting, tower_lights, fanous_glow) share; each skin draws its own ground
// and things, and moves what moves on its own frames. She says what to look for as a round comes, and 「あ……もしかして」
// before her own time runs out. The things are buttons with numbers for names (never which is the find); a wrong one gets
// a dashed ring, a soft tap and her word for what it is; a find gets a white ring, stars and the chime; one she finds
// first gets a dotted ring, a tap and her word. The round over stays on show a moment with its ring, leaving as the next
// comes. The practice (`warmup`) is one round; she says nothing.

/** How long the round just over stays on show, leaving, with its find's ring (ms). */
const RECENT_MS = 700;
/** Her warning this long before her own time runs out. */
const WARN_BEFORE_MS = 1500;
/** The find's stop between rounds (the last round's find ends the game: the host's finish comes over it). */
const FIND_STOP_MS = 80;
const WARN_JA = "あ……もしかして";
const SOUNDS = { found: "clue_new", look: "ui_tap" } as const;

/** What she says in a race. */
export interface SearchRaceWords {
  /** As each round comes. */
  roundCallJa: readonly string[];
  /** As she finds a round first. */
  herFindJa: string;
  /** When the player found a round first (by round; the last for the rounds after). */
  yourFindJa: readonly string[];
  /** For a wrong one looked at in a round: what it is (undefined: nothing). */
  wrongJa(id: string, round: number): string | undefined;
}

/** A thing's ring: a wrong look in the round on show; the find, or her pointing at it, once its round is over. */
export type SearchRaceRing = "wrong" | "found" | "pointed" | null;

/** One thing of a round as the field draws it. */
export interface SearchRaceSpot {
  roundIndex: number;
  /** Its index in its round's things (the engine's spot). */
  index: number;
  id: string;
  labelJa: string;
  className: string;
  style: CSSProperties;
  /** A button while its round is on show (not leaving); else a drawing only. */
  interactive: boolean;
  /** The skin's own marks besides the ring, the find and the ID. */
  marks?: Record<string, true | undefined>;
  spotRef?: (element: HTMLElement | null) => void;
  children: ReactNode;
}

interface Recent { round: number; found: boolean; at: number }

/** A race field's shared parts, for its rounds of things (the practice's one round when `warmup`) and their finds. */
export function useSearchRace<Params, Outcome extends string>(
  { setup, view, live, search, active, frames, still, sound, vibrate }: SearchFieldProps<Params, Outcome>,
  { warmup, rounds, targets, words }: { warmup: boolean; rounds: readonly (readonly { id: string }[])[]; targets: readonly number[]; words: SearchRaceWords },
) {
  const round = Math.min(view.round, rounds.length - 1);
  const kit = useMiniGameKit();
  const kitRef = useRef(kit);
  kitRef.current = kit;
  const play = useRef({ sound, vibrate });
  play.current = { sound, vibrate };
  const fieldRef = useRef<HTMLDivElement>(null);
  const latestView = useRef(view);
  latestView.current = view;
  const [recent, setRecent] = useState<Recent | null>(null);

  // Her words as a round comes and before her own time runs out.
  useEffect(() => {
    if (warmup) return undefined;
    let called = -1;
    let warned = -1;
    return frames((ms) => {
      const shown = latestView.current;
      if (shown.ending) return;
      const t = searchFieldMs(shown, ms);
      const index = shown.round;
      if (called !== index && t >= 150) {
        called = index;
        kitRef.current.react("tease", words.roundCallJa[index]);
      }
      const limit = setup.rounds[index]?.limitMs;
      if (limit !== undefined && warned !== index && t >= limit - WARN_BEFORE_MS) {
        warned = index;
        kitRef.current.react("surprise", WARN_JA);
      }
    });
  }, [frames, setup, warmup]);

  // A look: a soft tap and her word for what it is; a find, the chime; her find, a tap and her word.
  const roundsOver = useRef(0);
  useEffect(() => {
    const last = view.last;
    const over = view.done.length > roundsOver.current;
    roundsOver.current = view.done.length;
    if (!last) return;
    const index = view.done.length - 1;
    if (over && !view.done[index].found) {
      play.current.sound(SOUNDS.look, { volume: SE_VOLUME.normal });
      if (!warmup) kitRef.current.react("cheer", words.herFindJa, { over: true });
      return;
    }
    if (!("spot" in last.action)) return;
    if (over) {
      play.current.sound(SOUNDS.found);
      play.current.vibrate("clue");
      if (!warmup) kitRef.current.react("surprise", words.yourFindJa[Math.min(index, words.yourFindJa.length - 1)]);
      return;
    }
    play.current.sound(SOUNDS.look);
    const spot = rounds[round]?.[last.action.spot];
    const word = !warmup && spot ? words.wrongJa(spot.id, round) : undefined;
    if (word !== undefined) kitRef.current.react("tease", word);
  }, [view.last]); // each action once

  // A round over: its find (or her pointing) shown a moment, leaving as the next comes. The next round's first thing
  // takes the focus when the pressed one went with the round (read through the field's own node, not the page's globals:
  // content:build's scene walk loads skins in Node).
  useEffect(() => {
    const count = view.done.length;
    if (!count || !view.last) return undefined;
    const at = view.last.at;
    setRecent({ round: count - 1, found: view.done[count - 1].found, at });
    const field = fieldRef.current;
    const page = field?.ownerDocument;
    if (count < setup.rounds.length && field && page && (!page.activeElement || page.activeElement === page.body))
      field.querySelector<HTMLElement>("[data-first]")?.focus({ preventScroll: true });
    return frames((ms) => { if (ms - at >= RECENT_MS) setRecent((current) => (current?.at === at ? null : current)); });
  }, [view.done.length]); // each round over once

  // The find's juice, once its ring is drawn: the ring and stars from it (a short stop between rounds).
  useEffect(() => {
    if (!recent?.found) return;
    const found = fieldRef.current?.querySelector<HTMLElement>(`[data-scene="${recent.round}"] [data-target]`) ?? null;
    kitRef.current.juice.burst(found, "ring");
    if (recent.round < setup.rounds.length - 1) {
      kitRef.current.juice.hitStop(FIND_STOP_MS, found);
      kitRef.current.juice.burst(found, "star", 0.8);
    }
  }, [recent?.at]);

  const ringOf = (roundIndex: number, index: number): SearchRaceRing => {
    if (roundIndex === round && !view.done[roundIndex] && index !== targets[roundIndex] && view.searched.includes(index)) return "wrong";
    const over = view.done[roundIndex];
    if (over && index === targets[roundIndex]) return over.found ? "found" : "pointed";
    return null;
  };

  /** A thing: a button while its round is on show (a wrong one looked at again: a small refusal, never a dead tap). */
  const spot = ({ roundIndex, index, id, labelJa, className, style, interactive, marks, spotRef, children }: SearchRaceSpot) => {
    const ring = ringOf(roundIndex, index);
    const shared = { "data-ring": ring ?? undefined, "data-target": index === targets[roundIndex] || undefined, "data-spot": id, ...marks };
    if (!interactive) return <span key={id} ref={spotRef} className={className} style={style} {...shared}>{children}</span>;
    const searched = ring === "wrong";
    return (
      <button key={id} type="button" ref={spotRef} className={className} style={style} {...shared}
        data-testid={`minigame-spot-${index}`} data-first={index === 0 || undefined}
        aria-disabled={!live || searched || undefined} aria-label={`${labelJa}${searched ? "：違った" : ""}`}
        onClick={(event) => {
          if (live && !searched) search(index);
          else if (live) kit.juice.denied(event.currentTarget);
        }}>
        {children}
      </button>
    );
  };

  /** A round's scene's marks: which round, and whether it is leaving or coming in after the round just over. */
  const sceneMarks = (roundIndex: number, leaving: boolean) => ({
    "data-scene": roundIndex,
    "data-leaving": leaving || undefined,
    "data-entering": !leaving && roundIndex > 0 && recent?.round === roundIndex - 1 ? true : undefined,
    "aria-hidden": leaving || undefined,
  });

  /** The round on show, after the round just over leaving under it (not with less motion, nor once the play has ended). */
  const leavingRound = !still && recent && recent.round < round && !view.ending ? recent.round : null;
  const scenes = (scene: (roundIndex: number, leaving: boolean) => ReactNode) => (
    <>
      {leavingRound !== null && scene(leavingRound, true)}
      {scene(round, false)}
    </>
  );

  /** The field's own marks: its node, the round on show, and any press as a look (the idle limit starts again). */
  const root = { ref: fieldRef, "data-round": round + 1, "data-still": still || undefined, onPointerDown: () => active() };

  return { round, root, scenes, sceneMarks, spot };
}

/** A race's skin: the engine's words for a race (「どこ？」, the round in the top band) with the skin's game, hints and field. */
export function searchRaceSkin<Params, Outcome extends string>({ game, rules, hintsJa, askJa, Field }:
  Pick<SearchSkin<Params, Outcome>, "game" | "rules" | "Field"> & {
    /** How to play, by round. */
    hintsJa: readonly string[];
    /** What 「どこ？」 does, read out with it. */
    askJa: string;
  }): SearchSkin<Params, Outcome> {
  return {
    game,
    rules,
    hintJa: (view) => hintsJa[Math.min(view.round, hintsJa.length - 1)],
    buttons: [{ id: SEARCH_RACE_ASK, labelJa: "どこ？", hintJa: askJa, tone: "secondary" }],
    autoJa: "おまかせで探しています",
    endDelayMs: (_, still) => (still ? 700 : 1300),
    statusJa: (view) => `${Math.min(view.round + 1, view.total)}/${view.total}`,
    Field,
  };
}
