import { isPressKey } from "../../components/press-keys";
import { systemMotionReduced } from "../../components/reduced-motion";
import { useCallback, useEffect, useMemo, useRef, useState, type KeyboardEvent, type PointerEvent, type SyntheticEvent } from "react";
import { createPortal } from "react-dom";
import { playSe, playSound, preloadSound } from "../../audio/sound-effects";
import { vibrate, type VibrationKind } from "../../audio/vibration";
import { CharacterFace, CharacterFigure } from "../../components/CharacterPortrait";
import type { MiniGameCast, MiniGameEndOptions, MiniGameModule, MiniGameRating, MiniGameReaction, MiniGameReactOptions } from "../contract";
import { availableOutcome } from "../fallback";
import { miniGameDefinition } from "../registry";
import { miniGameArtPath, miniGameParams, type MiniGameTag } from "../tag";
import type { MiniGameStageCast } from "./ChoicePoint";
import { browserClockDriver, createPlayClock, type HostClock } from "./clock";
import {
  countPhase, fillNames, FINISH, finishLevel, finishWord, HOST_SOUNDS, pickLine, REACTION_EMOTION, resultButtons, resultCardDelay, toRealDelay, vibrationDoubles,
  playLeavable, quitShown, startGuardDrops, type CountPhase, type FinishLevel, type ScreenBox, type ScreenSpan,
} from "./flow";
import { HandDemo } from "./HandDemo";
import { createJuice, NO_JUICE } from "./juice";
import { MiniGameKitContext, type MiniGameKit } from "./kit";
import { miniGameTrack } from "./music";
import { ResultCard, resultCardReady } from "./ResultCard";
import { miniGameSeed } from "./seed";
import {
  MINI_GAME_CHOICE_GUARD_MS, MINI_GAME_COUNT_MS, MINI_GAME_FINISH_MS, MINI_GAME_REACT_GAP_MS, MINI_GAME_REACT_MS, MINI_GAME_RESULT_MS,
  MINI_GAME_START_GUARD_MS, MINI_GAME_STAR_STEP_MS, MINI_GAME_TO_REAL_MS,
} from "./timing";
import type { MiniGameEnvironment } from "./MiniGameProvider";
import "./host.css";
import { served } from "../../components/served";
import { t } from "../../i18n";

// The shared host of every mini-game (docs/13 2.6). The flow, the same for every game:
//   instruction card → (練習 → 次は本番！) → 3・2・1・スタート → play → そこまで！ → result card → the story.
// Practice is one short, simple play of its own (the game's practice params): no finish word and no result card; its end
// brings the cut-in 「練習おわり　次は本番！」 and then the real play by itself (2026-11-16, the user's decision).
// The card sits where the choices would be (its title, goal, hand and length; one line after the game's first play in
// the session); the play lies over the scene with its top band (the game's name, its status, 「中断する」), the clock and
// its pause, 「おまかせ」 and its tap to skip, the heroine's quick reactions and the juice toolkit; the finish stops it and
// says its word; the result card shows ★ (rated plays), the label, the score and her line, then takes the outcome's choice.
// A game draws only its field and its controls, and declares a few fields (contract.ts).

type Load = { status: "loading" } | { status: "loaded"; module: MiniGameModule } | { status: "failed" };
/** The count a play starts with: the host's 3・2・1・スタート, 「スタート！」 alone (a quick retry), or none. */
type Count = "full" | "go" | "none";
type Run = {
  id: number; clock: HostClock; practice: boolean; count: Count; startedAt: number;
  /** Where the button that started it was (a drag game drops only the presses on it just after the start). */
  startBox: ScreenBox | null;
};
type Ended = {
  outcome: string; detail?: string; rating: MiniGameRating | null; word: string | null; level: FinishLevel; cardAt: number | null;
  /** The play's field on the screen as the card comes (the card goes compact rather than hide too much of it). */
  field?: ScreenSpan;
};
type Reaction = { key: number; kind: MiniGameReaction; lineJa?: string };

const prefersLessMotion = systemMotionReduced;

/** The games played in this session (the page's life, never saved): their instruction card is one line from then on. */
const playedThisSession = new Set<string>();

export function MiniGameHost({ tag, ready, cast, environment, slot }: {
  tag: MiniGameTag;
  ready: boolean;
  cast: MiniGameStageCast;
  environment: MiniGameEnvironment;
  /** The screen's MiniGameSlot, where the play lies over the scene. */
  slot: HTMLElement | null;
}) {
  const definition = miniGameDefinition(tag.id);
  const [load, setLoad] = useState<Load>({ status: "loading" });
  const [attempt, setAttempt] = useState(0);
  const [armed, setArmed] = useState(false);
  const [run, setRun] = useState<Run | null>(null);
  const [ended, setEnded] = useState<Ended | null>(null);
  const [finishing, setFinishing] = useState(false);
  /** Practice is over: the cut-in 「次は本番！」 shows, and the real play starts after it. */
  const [toReal, setToReal] = useState(false);
  const [count, setCount] = useState<CountPhase>(null);
  const [paused, setPaused] = useState(false);
  /** The play's outcome is decided (its one try spent) though it has not ended yet: no leaving the real play. */
  const [locked, setLocked] = useState(false);
  const [status, setStatus] = useState("");
  const [refused, setRefused] = useState(false);
  const [reaction, setReaction] = useState<Reaction | null>(null);
  const [emotion, setEmotion] = useState<string | undefined>();
  const [brief] = useState(() => playedThisSession.has(tag.id));
  const chosen = useRef(false);
  const focusStart = useRef(false);
  const startButton = useRef<HTMLButtonElement>(null);
  const layer = useRef<HTMLElement>(null);
  const stage = useRef<HTMLDivElement>(null);
  const fx = useRef<HTMLDivElement>(null);
  const runRef = useRef<Run | null>(null);
  runRef.current = run;
  const endedRef = useRef(false);
  const lockedRef = useRef(false);
  const lastReactAt = useRef(Number.NEGATIVE_INFINITY);
  /** When the play last vibrated, and when the host's finish did (neither doubles the other: group2 N11). */
  const playVibratedAt = useRef(Number.NEGATIVE_INFINITY);
  const finishVibratedAt = useRef(Number.NEGATIVE_INFINITY);
  const timers = useRef<number[]>([]);
  const latest = useRef(environment);
  latest.current = environment;
  const still = environment.reduceMotion || prefersLessMotion();
  const names = environment.names;
  // The outcomes whose choices can be taken now; one that cannot takes its declared fallback (docs/13 4.2), おまかせ's too.
  const allOutcomes = useMemo(() => definition?.outcomes.map((outcome) => outcome.id) ?? [], [definition]);
  const availableKey = (environment.available ?? allOutcomes).join(" ");
  const available = useMemo(() => (availableKey ? availableKey.split(" ") : []), [availableKey]);
  const taken = useCallback((outcome: string) => (definition && availableOutcome(definition, outcome, available)) ?? outcome, [definition, available]);
  const auto = environment.auto ? taken(tag.auto) : null;
  const practiceOffer = auto === null && definition?.practice ? definition.practice : null;
  // The tag's keys as the game reads them (a saved tag was read with the same reader; a failure shows like a failed load);
  // practice reads its own keys over them.
  const read = useCallback((params: MiniGameTag["params"]) => {
    try {
      return { ok: true as const, value: miniGameParams({ ...tag, ...(params ? { params } : {}) }, environment.context) };
    } catch {
      return { ok: false as const };
    }
  }, [tag, environment.context]);
  const params = useMemo(() => read(tag.params), [read, tag.params]);
  const practiceParams = useMemo(() => (practiceOffer ? read({ ...tag.params, ...practiceOffer.params }) : params), [read, practiceOffer, tag.params, params]);
  const art = useMemo(() => Object.fromEntries(Object.entries(tag.art ?? {}).flatMap(([slotId, imageId]) => {
    const path = miniGameArtPath(environment.context, imageId);
    return path ? [[slotId, served(path)]] : [];
  })), [tag, environment.context]);
  const seed = useMemo(() => miniGameSeed(environment.revision, tag.id, tag.prefix), [environment.revision, tag]);
  // The module played: the game's own, or Debug's room's retune of it with the edited numbers.
  const played = useMemo(() => {
    if (load.status !== "loaded") return null;
    const { module } = load;
    return environment.tuning && module.retune ? { ...module, ...module.retune({ ...module.tuning, ...environment.tuning }) } : module;
  }, [load, environment.tuning]);
  const track = miniGameTrack(definition?.music);

  // The play's file (and the use's pictures) load as the frame shows, so the start rarely waits.
  useEffect(() => {
    if (!definition) return;
    let live = true;
    setLoad({ status: "loading" });
    definition.load().then((module) => { if (live) setLoad({ status: "loaded", module }); }, () => { if (live) setLoad({ status: "failed" }); });
    for (const url of Object.values(art)) new Image().src = url;
    return () => { live = false; };
  }, [definition, attempt, art]);
  useEffect(() => {
    if (!ready) return;
    const timer = window.setTimeout(() => setArmed(true), MINI_GAME_CHOICE_GUARD_MS);
    return () => window.clearTimeout(timer);
  }, [ready]);
  // The play's sounds and the host's finish and card sounds load as the instruction card shows (group2 N16: on a slow
  // network the first hit was late or dropped), and again as the play starts (decoded, the audio awake by then).
  const preload = useCallback(() => {
    if (!definition) return;
    for (const id of new Set([...definition.sounds, ...HOST_SOUNDS])) void preloadSound(id).catch(() => undefined);
  }, [definition]);
  useEffect(() => {
    if (ready) preload();
  }, [ready, preload]);
  const later = useCallback((ms: number, callback: () => void) => { timers.current.push(window.setTimeout(callback, ms)); }, []);
  const clearTimers = () => {
    for (const timer of timers.current) window.clearTimeout(timer);
    timers.current = [];
  };
  useEffect(() => () => { for (const timer of timers.current) window.clearTimeout(timer); }, []);

  /** Back to a fresh state for a new play, or for the card. */
  const reset = () => {
    clearTimers();
    endedRef.current = false;
    lockedRef.current = false;
    setLocked(false);
    setEnded(null);
    setFinishing(false);
    setToReal(false);
    setCount(null);
    setPaused(false);
    setStatus("");
    setReaction(null);
    setEmotion(undefined);
    lastReactAt.current = Number.NEGATIVE_INFINITY;
    playVibratedAt.current = Number.NEGATIVE_INFINITY;
    finishVibratedAt.current = Number.NEGATIVE_INFINITY;
  };
  const choose = useCallback((outcome: string) => {
    if (chosen.current) return;
    chosen.current = true;
    if (latest.current.onOutcome(outcome)) return;
    // Refused (content:build makes every outcome choosable; this is a safety net): back to the start, nothing chosen.
    chosen.current = false;
    setRun((current) => { current?.clock.stop(); return null; });
    reset();
    setRefused(true);
    focusStart.current = true;
  }, []);
  /**
   * Starts a play: the real one or practice; `quick` (the card's 「もう一回」) skips the count but 「スタート！」. `from`: the
   * button pressed (a drag game drops only the presses on its place just after the start).
   */
  const start = (practice: boolean, quick = false, from?: Element | null) => {
    const ok = practice ? practiceParams.ok : params.ok;
    if (!armed || !played || !ok || (run && !endedRef.current)) return;
    playSe("ui_confirm");
    // The press has woken the page's audio: the sounds load into it now, ready for the play's first moment.
    preload();
    playedThisSession.add(tag.id);
    run?.clock.stop();
    reset();
    setRefused(false);
    const counted = definition?.countdown === "host" && auto === null;
    const countKind: Count = counted ? (quick ? "go" : "full") : "none";
    const leadMs = countKind === "full" ? MINI_GAME_COUNT_MS : 0;
    const clock = createPlayClock(browserClockDriver, { leadMs, ...(environment.inputDelayMs ? { inputDelayMs: environment.inputDelayMs } : {}) });
    const box = from?.getBoundingClientRect();
    const startBox = box && box.width > 0 ? { left: box.left, top: box.top, right: box.right, bottom: box.bottom } : null;
    setRun((current) => ({ id: (current?.id ?? 0) + 1, clock, practice, count: countKind, startedAt: performance.now() + leadMs, startBox }));
  };
  /** The latest render's start (practice's cut-in starts the real play from a timer). */
  const startLatest = useRef(start);
  startLatest.current = start;
  /** The outcome is decided before the end: the real play's one try is spent, so it can no longer be left (practice can). */
  const decided = useCallback(() => {
    if (lockedRef.current || !runRef.current) return;
    lockedRef.current = true;
    setLocked(true);
  }, []);
  /** Whether 「中断する」 and Esc may leave now: practice always, the real play until its outcome is decided. */
  const leavable = () => playLeavable({ practice: !!runRef.current?.practice, ended: endedRef.current, decided: lockedRef.current });
  const quit = useCallback(() => {
    setRun((current) => { current?.clock.stop(); return null; });
    reset();
    focusStart.current = true;
  }, []);
  const sound = useCallback((id: string, level?: { volume?: number; rate?: number }) => {
    if (definition?.sounds.includes(id)) playSound(id, level);
    else if (import.meta.env.DEV) console.warn(`The mini-game ${tag.id} rings ${id}, which its definition's sounds do not list`);
  }, [definition, tag.id]);
  /** The play's vibration: not just after the host's finish vibrated (that one is felt already). */
  const playVibrate = useCallback((kind: VibrationKind) => {
    const now = performance.now();
    if (vibrationDoubles(finishVibratedAt.current, now)) return;
    playVibratedAt.current = now;
    vibrate(kind);
  }, []);
  const juice = useMemo(() => (run ? createJuice({ stage: () => stage.current, fx: () => fx.current, still, clock: run.clock, seed, sound: playSound }) : NO_JUICE),
    [run, still, seed]);
  const juiceRef = useRef(juice);
  juiceRef.current = juice;
  const react = useCallback((kind: MiniGameReaction, lineJa?: string, options?: MiniGameReactOptions) => {
    const now = performance.now();
    // A moment that must show (a find) goes over the gap and over the reaction on show.
    if (!options?.over && now - lastReactAt.current < MINI_GAME_REACT_GAP_MS) return;
    lastReactAt.current = now;
    setEmotion(REACTION_EMOTION[kind]);
    setReaction({ key: now, kind, ...(lineJa ? { lineJa: fillNames(lineJa, latest.current.names) } : {}) });
  }, []);
  useEffect(() => {
    if (!reaction) return;
    const timer = window.setTimeout(() => setReaction(null), MINI_GAME_REACT_MS);
    return () => window.clearTimeout(timer);
  }, [reaction]);

  /**
   * The play is over (docs/13 2.6): the finish (a stop, a flash, its word and sound), then the result card. Practice's end
   * has no word and no card: a stop and the end whistle, then the cut-in 「次は本番！」 (its outcome is not the story's).
   */
  const end = useCallback((outcome: string, detail?: string, options?: MiniGameEndOptions) => {
    const current = runRef.current;
    if (!definition || !current || endedRef.current) return;
    if (!definition.outcomes.some((item) => item.id === outcome)) {
      if (import.meta.env.DEV) console.error(`The mini-game ${tag.id} ended with ${outcome}, which is none of its outcomes`);
      return;
    }
    endedRef.current = true;
    lockedRef.current = true;
    const outcomeTaken = taken(outcome);
    let rating: MiniGameRating | null = null;
    if (options && "record" in options && played?.rules.rate) {
      try {
        rating = played.rules.rate(options.record, current.practice ? practiceParams.ok && practiceParams.value : params.ok && params.value) ?? null;
      } catch (error) {
        if (import.meta.env.DEV) console.error(`The mini-game ${tag.id} could not rate its play`, error);
      }
    }
    const takenOutcome = definition.outcomes.find((item) => item.id === outcomeTaken);
    const level = finishLevel(rating, takenOutcome?.finishTone);
    const word = current.practice ? null : finishWord(takenOutcome?.finishJa);
    const finish = FINISH[level];
    juiceRef.current.hitStop(finish.stopMs);
    if (current.practice) playSound(FINISH.plain.sound);
    else if (word) {
      juiceRef.current.flash(finish.flashes > 1 ? "big" : "hit");
      playSound(finish.sound);
      // Not over the play's own vibration of this moment (its catch, its voices meeting): one buzz, not two.
      const now = performance.now();
      if (!vibrationDoubles(playVibratedAt.current, now)) {
        finishVibratedAt.current = now;
        vibrate(finish.vibration);
      }
    }
    setEnded({ outcome: outcomeTaken, ...(detail ? { detail } : {}), rating, word, level, cardAt: null });
    setFinishing(!!word);
    later(MINI_GAME_FINISH_MS, () => setFinishing(false));
    if (current.practice) {
      later(toRealDelay(options?.holdMs), () => {
        runRef.current?.clock.stop();
        setToReal(true);
      });
      return;
    }
    later(resultCardDelay(options?.holdMs), () => {
      runRef.current?.clock.stop();
      // The play's field (an engine's first part, above its controls): the card goes compact rather than hide too much of it.
      const play = stage.current?.firstElementChild?.firstElementChild?.getBoundingClientRect();
      const field = play && play.height > 0 ? { top: Math.round(play.top), bottom: Math.round(play.bottom) } : undefined;
      setEnded((state) => (state ? { ...state, cardAt: performance.now(), ...(field ? { field } : {}) } : state));
    });
  }, [definition, tag.id, taken, played, params, practiceParams, later]);

  const cardShown = ended?.cardAt !== null && ended?.cardAt !== undefined;
  const buttons = resultButtons({ retry: !!(environment.retry || tag.retry) });
  // The card: ★ one by one with their sound (★3: the perfect chime and applause), then 「次へ」 by itself when it is all.
  useEffect(() => {
    if (!ended || ended.cardAt === null) return;
    const stars = ended.rating?.stars ?? 0;
    const timersHere: number[] = [];
    if (stars) {
      if (still) playSound(stars === 3 ? "quiz_perfect" : "ui_tap");
      else for (let index = 0; index < stars; index++)
        timersHere.push(window.setTimeout(() => playSound(index === 2 ? "quiz_perfect" : "ui_tap"), index * MINI_GAME_STAR_STEP_MS));
      // A field that cheered on its own (fieldCheers) is not cheered twice.
      if (stars === 3 && !definition?.fieldCheers)
        timersHere.push(window.setTimeout(() => playSound("applause"), still ? 0 : 3 * MINI_GAME_STAR_STEP_MS));
    }
    // 「次へ」 by itself only while the page is seen: a hidden page waits, and the card's time starts again as it comes back
    // (2026-11-30: it went on unseen, and the card's ★ and word were never seen), as practice's cut-in waits.
    let advance: number | undefined;
    const waitToAdvance = () => {
      window.clearTimeout(advance);
      if (!document.hidden) advance = window.setTimeout(() => choose(ended.outcome), MINI_GAME_RESULT_MS);
    };
    if (buttons.autoAdvance) {
      waitToAdvance();
      document.addEventListener("visibilitychange", waitToAdvance);
    }
    return () => {
      for (const timer of timersHere) window.clearTimeout(timer);
      window.clearTimeout(advance);
      document.removeEventListener("visibilitychange", waitToAdvance);
    };
    // The card's moment: its own effects once.
  }, [ended?.cardAt]); // eslint-disable-line react-hooks/exhaustive-deps

  // Practice's cut-in, then the real play (its count first). A hidden page waits for its return (the real play's clock
  // would otherwise start unseen): the cut-in's time starts again then.
  useEffect(() => {
    if (!toReal) return;
    let timer: number | undefined;
    const wait = () => {
      window.clearTimeout(timer);
      if (!document.hidden) timer = window.setTimeout(() => startLatest.current(false), MINI_GAME_TO_REAL_MS);
    };
    wait();
    document.addEventListener("visibilitychange", wait);
    return () => {
      window.clearTimeout(timer);
      document.removeEventListener("visibilitychange", wait);
    };
  }, [toReal]);

  // The host's count: 3・2・1 through the clock's lead, 「スタート！」 as the play's time starts (frozen with the page).
  useEffect(() => {
    if (!run || run.count === "none") return;
    let last: CountPhase | undefined;
    const update = () => {
      const phase = countPhase(run.clock.leadLeft(), run.clock.now());
      if (phase === last) return;
      last = phase;
      setCount(phase);
      if (phase === "go") playSe("ui_confirm");
      else if (phase) playSe("ui_tap");
      if (phase === null) off();
    };
    const off = run.clock.onFrame(update);
    update();
    return off;
  }, [run]);
  // A game with its own music: its track from スタート to the result card, or to practice's cut-in (the scene's again
  // after it; the real play's track starts again at its own スタート).
  useEffect(() => {
    if (!run || !track || cardShown || toReal) return;
    let on = false;
    const off = run.clock.after(0, () => {
      on = true;
      latest.current.onMusic?.(track);
    });
    return () => {
      off();
      if (on) latest.current.onMusic?.(null);
    };
  }, [run, track, cardShown, toReal]);

  // Focus: into the play as it starts (its main control), the card's main button as it comes, back to the start button
  // when the play is left.
  useEffect(() => {
    if (run) (layer.current?.querySelector<HTMLElement>("[data-minigame-primary]") ?? layer.current)?.focus({ preventScroll: true });
  }, [run?.id]); // eslint-disable-line react-hooks/exhaustive-deps
  useEffect(() => {
    if (run || !focusStart.current) return;
    focusStart.current = false;
    startButton.current?.focus({ preventScroll: true });
  });
  // A hidden page stops the clock (the count too); a timed game waits for 「続ける」 when it comes back, another goes on.
  useEffect(() => {
    if (!run || ended) return;
    const onVisibility = () => {
      if (document.hidden) {
        run.clock.pause();
        if (definition?.timed) setPaused(true);
      } else if (!definition?.timed) run.clock.resume();
    };
    const onKey = (event: globalThis.KeyboardEvent) => { if (event.key === "Escape" && leavable()) quit(); };
    document.addEventListener("visibilitychange", onVisibility);
    document.addEventListener("keydown", onKey);
    return () => {
      document.removeEventListener("visibilitychange", onVisibility);
      document.removeEventListener("keydown", onKey);
    };
  }, [run, ended, definition, quit]);
  useEffect(() => () => { run?.clock.stop(); }, [run]);
  // A quiet game lowers the scene's music and ambience while it plays.
  const quiet = !!definition?.quietScene && !!run;
  useEffect(() => {
    if (!quiet) return;
    latest.current.onQuiet?.(true);
    return () => latest.current.onQuiet?.(false);
  }, [quiet]);

  const kit = useMemo<MiniGameKit>(() => ({ juice, react, practice: !!run?.practice, still, end, decided }), [juice, react, run?.practice, still, end, decided]);
  // Her figure on the field follows her reactions (the line's own face before any: docs/13, group2 H4).
  const heroineEmotion = emotion ?? cast.heroine.emotion;
  const { sceneId, cityId } = cast.heroine;
  const heroine = useMemo(() => <CharacterFigure characterId="heroine" emotion={heroineEmotion} sceneId={sceneId} cityId={cityId} />,
    [heroineEmotion, sceneId, cityId]);
  const playCast = useMemo<MiniGameCast>(() => ({ heroine, ...(cast.person ? { person: cast.person } : {}) }), [heroine, cast.person]);
  const face = (kind: MiniGameReaction) => <CharacterFace characterId="heroine" emotion={REACTION_EMOTION[kind]} sceneId={sceneId} cityId={cityId} />;

  if (!definition) return null;
  const outcomeOf = (outcome: string) => definition.outcomes.find((item) => item.id === outcome);
  const label = (outcome: string) => fillNames(outcomeOf(outcome)?.labelJa ?? "", names);
  /**
   * Input the play must not take: before its time starts (the count), just after a start without the count (the start
   * button's second tap), while paused, and once it has ended.
   */
  const blocked = (event: SyntheticEvent) => {
    const current = runRef.current;
    if (!current || endedRef.current || current.clock.paused || current.clock.leadLeft() > 0) return true;
    if (current.count === "full") return false;
    const native = event.nativeEvent as Partial<globalThis.MouseEvent>;
    const point = typeof native.clientX === "number" && typeof native.clientY === "number" ? { x: native.clientX, y: native.clientY } : null;
    return startGuardDrops({ sinceMs: performance.now() - current.startedAt, drag: definition.controls === "drag", point, startBox: current.startBox });
  };
  const dropBlocked = (event: SyntheticEvent) => {
    // Esc always leaves (中断する), the count included.
    if ((event as KeyboardEvent).key === "Escape" || !blocked(event)) return;
    event.stopPropagation();
    if (event.cancelable) event.preventDefault();
  };
  const isQuit = (event: SyntheticEvent) => (event.target as Element | null)?.closest?.("[data-minigame-quit], .minigame-result");
  const onLayerPointer = (event: PointerEvent) => {
    // 「おまかせ」: a tap anywhere skips to its outcome (2026-11-13: less waiting).
    if (event.button !== 0 || isQuit(event) || endedRef.current || paused || auto === null) return;
    if (runRef.current && performance.now() - runRef.current.startedAt < MINI_GAME_START_GUARD_MS) return;
    end(auto);
  };
  const onLayerKey = (event: KeyboardEvent) => {
    if (event.key === "Escape") {
      event.preventDefault();
      if (leavable()) quit();
      return;
    }
    if (!isPressKey(event) || isQuit(event) || event.repeat) return;
    if (cardShown && ended && resultCardReady(ended.cardAt!)) {
      event.preventDefault();
      choose(ended.outcome);
    } else if (auto !== null && !endedRef.current && !paused) {
      event.preventDefault();
      end(auto);
    }
  };
  const resume = () => {
    run?.clock.resume();
    setPaused(false);
    (layer.current?.querySelector<HTMLElement>("[data-minigame-primary]") ?? layer.current)?.focus({ preventScroll: true });
  };
  const Play = played?.Play ?? null;
  const playParams = run?.practice ? practiceParams : params;
  const failed = load.status === "failed" || !params.ok;
  const outcome = ended ? outcomeOf(ended.outcome) : undefined;
  const line = ended && outcome?.reaction ? pickLine(outcome.reaction.linesJa, seed) : undefined;
  const filledLine = line ? fillNames(line, names) : undefined;
  const score = ended?.rating?.scoreJa ?? ended?.detail;
  const announced = toReal ? t("練習おわり。次は本番。") : cardShown && ended ? [
    label(ended.outcome), score ?? "", ended.rating ? t("★3つのうち{stars}つ", { stars: ended.rating.stars }) : "",
    ended.rating?.scoreJa && ended.detail ? ended.detail : "", filledLine ? t("「{line}」", { line: filledLine }) : "",
  ].filter(Boolean).join(t("。")) : "";
  const goal = auto !== null ? t("おまかせで遊びます。") : definition.goalJa ?? definition.hintJa;
  // The real play's 「中断する」 goes once its outcome is decided (its one try spent: group1 round 2), as after its end;
  // practice's stays until the real play starts (leaving in its cut-in goes back to the instruction card).
  const showQuit = quitShown({ practice: !!run?.practice, ended: !!ended, decided: locked, cardShown });

  return (
    <div className="choices minigame-ready" data-testid="minigame" data-game={tag.id}>
      <div className="minigame-card" data-brief={brief || undefined} data-testid="minigame-card">
        {definition.controls && auto === null && <HandDemo kind={definition.controls} still={still} />}
        <div className="minigame-card-text">
          {!brief && <p className="minigame-card-title">{definition.titleJa}
            {definition.durationSec ? <span className="minigame-card-length">{t("約{seconds}秒", { seconds: definition.durationSec })}</span> : null}</p>}
          <p className="choice-hint minigame-card-goal">{goal}</p>
        </div>
      </div>
      {failed ? (
        <div className="minigame-failed" role="alert">
          <p>{t("ミニゲームを読み込めませんでした。")}</p>
          <div className="minigame-failed-actions">
            {load.status === "failed" && <button type="button" className="secondary" data-testid="minigame-retry" onClick={() => setAttempt((value) => value + 1)}>{t("もう一度")}</button>}
            <button type="button" className="primary" data-testid="minigame-fallback" disabled={!armed} onClick={() => choose(taken(tag.auto))}>{t("おまかせで進める")}</button>
          </div>
        </div>
      ) : (
        <div className="minigame-card-actions" data-practice={practiceOffer ? true : undefined}>
          {practiceOffer && <button type="button" className="secondary minigame-practice" data-testid="minigame-practice"
            disabled={!armed || load.status !== "loaded" || !!run} onClick={(event) => start(true, false, event.currentTarget)}>{t("練習する")}</button>}
          <button ref={startButton} type="button" className="primary minigame-start" data-testid="minigame-start"
            disabled={!armed || load.status !== "loaded" || !!run} onClick={(event) => start(false, false, event.currentTarget)}>
            {load.status === "loading" ? t("読み込み中…") : definition.startJa} <span aria-hidden="true">→</span>
          </button>
        </div>
      )}
      {auto === null && (definition.keysJa === null
        ? <p className="fine-print minigame-keys">{t("キーボードでは遊べません。「メニュー」→「ゲームの設定」の「ミニゲームをおまかせにする」で進められます。")}</p>
        : <p className="fine-print minigame-keys">{definition.keysJa}</p>)}
      {refused && <p className="fine-print" role="alert">{t("今はこの結果を選べません。")}</p>}
      {environment.debug && (
        <div className="minigame-debug" role="group" aria-label="結果を選ぶ（Debug）">
          <p className="fine-print">Debug：結果を選ぶ</p>
          {definition.outcomes.map((item) => (
            <button key={item.id} type="button" className="secondary" data-testid={`minigame-debug-${item.id}`} disabled={!armed || !!run}
              onClick={() => choose(taken(item.id))}>
              {item.labelJa}（{item.id}{taken(item.id) !== item.id ? ` → 今は ${taken(item.id)}` : ""}）</button>
          ))}
        </div>
      )}
      {run && Play && playParams.ok && slot && createPortal(
        <section ref={layer} tabIndex={-1} role="region" aria-label={definition.titleJa} className="minigame-layer" data-testid="minigame-play"
          data-game={tag.id} data-still={still || undefined} data-outcome={ended?.outcome} data-paused={paused || undefined} data-no-advance
          data-practice={run.practice || undefined} data-counting={count && count !== "go" ? true : undefined}
          // Over the result card the play's dead controls are hidden and the card takes their place (host.css).
          data-result={cardShown || undefined}
          onPointerDown={onLayerPointer} onKeyDown={onLayerKey} onClick={(event) => event.stopPropagation()}>
          {tag.bg && environment.backdrop && <div className="minigame-backdrop mg-photo" aria-hidden="true">{environment.backdrop(tag.bg)}</div>}
          <header className="minigame-band">
            {/* The name, 「練習」 and the status wrap onto a second line where they do not fit beside 「中断する」 (320 px). */}
            <span className="minigame-band-info">
              <span className="minigame-band-title">{definition.titleJa}</span>
              {run.practice && <span className="minigame-band-practice" data-testid="minigame-practice-label">{t("練習")}</span>}
              <span className="minigame-band-status" data-testid="minigame-status">{status}</span>
            </span>
            {showQuit && <button type="button" className="minigame-quit" data-testid="minigame-quit" data-minigame-quit onClick={quit}>{t("中断する")}</button>}
          </header>
          <div ref={stage} className="minigame-stage" onPointerDownCapture={dropBlocked} onPointerUpCapture={dropBlocked} onClickCapture={dropBlocked}
            onKeyDownCapture={dropBlocked}>
            <MiniGameKitContext.Provider value={kit}>
              <Play key={run.id} params={playParams.value} auto={auto} available={available} still={still} seed={seed} clock={run.clock} cast={playCast}
                names={names} art={art} sound={sound} vibrate={playVibrate} status={setStatus} end={end} decided={decided} practice={run.practice}
                juice={juice} react={react} />
            </MiniGameKitContext.Provider>
            <div ref={fx} className="minigame-fx" aria-hidden="true" />
          </div>
          {reaction && (
            <div key={reaction.key} className="minigame-react" data-testid="minigame-react" aria-hidden="true">
              {face(reaction.kind)}{reaction.lineJa && <p className="minigame-react-line">{reaction.lineJa}</p>}
            </div>
          )}
          {count && <p key={count} className="minigame-count" data-phase={count} data-testid="minigame-count" aria-hidden="true">{count === "go" ? t("スタート！") : count}</p>}
          {finishing && ended?.word && <p className="minigame-finish" data-level={ended.level} data-anchor={definition.finishAnchor ?? "center"}
            data-testid="minigame-finish" aria-hidden="true">{ended.word}</p>}
          {toReal && (
            <div className="minigame-cutin" data-testid="minigame-cutin" aria-hidden="true">
              <p className="minigame-cutin-sub">{t("練習おわり")}</p>
              <p className="minigame-cutin-main">{t("次は本番！")}</p>
            </div>
          )}
          {cardShown && ended && (
            <ResultCard label={label(ended.outcome)} rating={ended.rating} {...(score ? { score } : {})}
              {...(ended.rating?.scoreJa && ended.detail ? { detail: ended.detail } : {})}
              {...(outcome?.reaction ? { face: face(outcome.reaction.kind) } : {})} {...(filledLine ? { line: filledLine } : {})}
              retry={!!(environment.retry || tag.retry)} anchor={definition.resultAnchor ?? "bottom"}
              {...(ended.field ? { field: ended.field } : {})} still={still} shownAt={ended.cardAt!}
              onNext={() => choose(ended.outcome)} onRetry={(from) => start(false, true, from)} />
          )}
          {paused && !ended && (
            <div className="minigame-pause" role="group" aria-label={t("一時停止中")} data-testid="minigame-pause">
              <p>{t("一時停止中")}</p>
              <button type="button" className="primary" data-testid="minigame-resume" onClick={resume}>{t("続ける")}</button>
              {showQuit && <button type="button" className="secondary" data-minigame-quit onClick={quit}>{t("中断する")}</button>}
            </div>
          )}
          <p className="sr-only" role="status" data-testid="minigame-announce">{announced}</p>
        </section>, slot)}
    </div>
  );
}
