import { isPressKey } from "./press-keys";
import { motionReduced } from "./reduced-motion";
import { useContext, useEffect, useImperativeHandle, useMemo, useRef, useState, type CSSProperties, type Ref } from "react";
import { JapaneseTapContext } from "./japanese-tap";
import type { LineDelivery, SceneShakeSize } from "../content/tags";
import { vibrate } from "../audio/vibration";
import { SCENE_SHAKES, sceneShakeFrames } from "./scene-atmosphere";
import { EASE, MOTION } from "./motion";
import { dialogueObstructed } from "./dialogueObstructed";
import { DIALOGUE_LINE_ATTRIBUTE } from "./scene-tap";
import { useLineVoice, type VoiceLink } from "./useVoice";
import { sceneCuesQuiet, useLineSounds } from "../audio/sound-effects";
import type { SystemSoundId } from "../content/sounds";
import { emphasisSpans, type EmphasisSpan } from "../content/emphasis";
import "./emphasis.css";

/** What a tap on the line does, for a tap elsewhere on the scene (useSceneTap). */
export interface DialogueTextHandle {
  activate(): void;
}

/** Marks a scene's dialogue window: a line's `# shake: window` shakes it (else the line itself). */
export const DIALOGUE_WINDOW_ATTRIBUTE = "data-dialogue-window";

/**
 * The one shake of a line's `# shake: window`: sideways only, short, on `translate` (it adds to
 * any transform the window has and never moves the layout). None under reduced motion.
 * Debug's 音と演出の見本 (src/dev/EffectsRoom.tsx) shakes its sample window with it.
 */
export function shakeWindow(line: HTMLElement) {
  if (motionReduced(false, line)) return;
  const target = line.closest<HTMLElement>(`[${DIALOGUE_WINDOW_ATTRIBUTE}]`) ?? line;
  target.animate?.(
    [{ translate: "0 0" }, { translate: "-6px 0" }, { translate: "5px 0" }, { translate: "-3px 0" }, { translate: "2px 0" }, { translate: "0 0" }],
    { duration: MOTION.short, easing: EASE.out },
  );
}

/**
 * The layers of a story scene that a line's `# shake` moves (2026-11-13): its picture, its weather and its people,
 * never its window, its heading or the header. The picture grows a little meanwhile, so its edges never show.
 */
const SCENE_ROOT = ".vn-scene";
const SHAKEN_PICTURE = ":scope > .vn-background, :scope > .weather-layer";
const SHAKEN_PEOPLE = ":scope > .vn-character-layer";

/**
 * The one shake of a line's `# shake` (`size`): the scene's picture and people, briefly. None under reduced motion.
 * Debug's 音と演出の見本 (src/dev/EffectsRoom.tsx) shakes its sample scene with it.
 */
export function shakeScene(line: HTMLElement | null, size: SceneShakeSize) {
  const root = line?.closest<HTMLElement>(SCENE_ROOT);
  if (!root || motionReduced(false, root)) return;
  const options = { duration: SCENE_SHAKES[size].ms, easing: EASE.out };
  for (const layer of root.querySelectorAll<HTMLElement>(SHAKEN_PICTURE)) layer.animate?.(sceneShakeFrames(size, true), options);
  for (const layer of root.querySelectorAll<HTMLElement>(SHAKEN_PEOPLE)) layer.animate?.(sceneShakeFrames(size, false), options);
}

const NO_CUES: readonly SystemSoundId[] = [];

/**
 * A part of the line as it is revealed (`count` characters shown): plain text, the `# em:` word (bold in the accent
 * colour, with a small pop as its first character appears) or the `# em_shake:` word (bold, each character trembling
 * a little once shown). The characters not shown yet keep their place (`.unrevealed`), in the same face, so the
 * line never moves as it is typed. `still`: no pop and no tremble (reduced motion is CSS's: emphasis.css).
 */
function LinePart({ span, chars, count, still }: { span: EmphasisSpan; chars: readonly string[]; count: number; still: boolean }) {
  const split = Math.max(span.start, Math.min(span.end, count));
  const shown = chars.slice(span.start, split).join("");
  const hidden = chars.slice(split, span.end).join("");
  const rest = hidden && <span className="unrevealed">{hidden}</span>;
  if (span.kind === "plain") return <>{shown}{rest}</>;
  if (span.kind === "em")
    return <span className={`dialogue-em${count > span.start ? " is-shown" : ""}${still ? " is-still" : ""}`}>{shown}{rest}</span>;
  return <span className={`dialogue-em-shake${still ? " is-still" : ""}`}>
    {chars.slice(span.start, span.end).map((char, index) => <span key={index}
      className={`dialogue-em-shake-char${span.start + index < count ? "" : " unrevealed"}`}
      style={{ "--em-i": index } as CSSProperties}>{char}</span>)}
  </span>;
}

/**
 * When a line was advanced from the keyboard (Enter or Space on it): the next line, a new element (ConversationLine keys it by the
 * game's revision), takes the focus as it comes, so the keys go on reading (2026-11-30: the focus fell to the page, and
 * each line needed a Tab first). Only a line that comes within a moment takes it.
 */
let keyboardAdvanceAt = -Infinity;
const KEYBOARD_FOCUS_MS = 1000;

export function DialogueText({
  text,
  japanese,
  speed,
  onReady,
  onAdvance,
  delivery,
  voiceId,
  seId,
  cues = NO_CUES,
  voice,
  ref,
}: {
  text: string;
  /**
   * The line's Japanese in English play (the frame's `japanese`). With 「日本語訳あり」 on (JapaneseTapContext), a tap on the
   * whole line turns the window over to it, and a tap again turns it back (2026-11-30 user request); a tap elsewhere on the
   * scene and the keys still read on.
   */
  japanese?: string;
  speed: number;
  onReady: (ready: boolean) => void;
  /** Clicking text reveals it first; a subsequent click advances. */
  onAdvance?: () => void;
  /** The line's `# pause:`, `# shake:` and `# size:` (the frame's delivery). */
  delivery?: LineDelivery;
  /** The line's `# voice:` (the frame's voiceId): its recording plays as its text starts (useVoice.ts). */
  voiceId?: string;
  /** The line's `# se:` (the frame's seId): its sound plays as its text starts (src/audio/sound-effects.ts). */
  seId?: string;
  /** The sounds of the line's scene tags (line-staging.ts lineCues), played as its text starts too. */
  cues?: readonly SystemSoundId[];
  /** useAutoAdvance's `voice`: no voice and no sound during 高速送り, and auto mode waits for the voice playing (not for a sound). */
  voice?: VoiceLink;
  ref?: Ref<DialogueTextHandle>;
}) {
  const timerRef = useRef<number | undefined>(undefined);
  const pauseRef = useRef<number | undefined>(undefined);
  const textRef = useRef<HTMLParagraphElement>(null);
  const [count, setCount] = useState(0);
  // `paused`: the line's pause is over (or was cut short); `shaken`: its shake has played.
  const progressRef = useRef({ text, count: 0, paused: false, shaken: false });
  const chars = Array.from(text);
  const pauseMs = delivery?.pauseMs ?? 0;
  const shake = !!delivery?.shake;
  // The line's `# em:` and `# em_shake:` words (emphasis.ts). A line a load brought back, or one shown during 高速送り,
  // shows them without their motion, as its cues stay silent then (sceneCuesQuiet).
  const em = delivery?.em;
  const emShake = delivery?.emShake;
  const spans = useMemo(() => emphasisSpans(text, em, emShake), [text, em, emShake]);
  const emphasised = spans.some((span) => span.kind !== "plain");
  // Read as the line comes (each line is its own text).
  // eslint-disable-next-line react-hooks/exhaustive-deps
  const stillWords = useMemo(() => sceneCuesQuiet(), [text]);
  useEffect(() => {
    if (!onAdvance || performance.now() - keyboardAdvanceAt > KEYBOARD_FOCUS_MS) return;
    keyboardAdvanceAt = -Infinity;
    if (document.activeElement === null || document.activeElement === document.body) textRef.current?.focus({ preventScroll: true });
    // Once, as the line comes.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);
  useEffect(() => {
    // Reduced motion (the system's setting or 「演出を短縮する」, 2026-12-13 user decision 「一度に出す」): the line at once.
    const reduced = motionReduced(false, textRef.current);
    if (progressRef.current.text !== text) progressRef.current = { text, count: 0, paused: false, shaken: false };
    const progress = progressRef.current;
    const length = Array.from(text).length;
    const showAll = () => {
      progress.count = length;
      setCount(length);
      onReady(true);
    };
    // 一括表示 and 高速送り show the line at once, without its pause.
    if (!speed) {
      showAll();
      return;
    }
    let timer: number | undefined;
    const write = () => {
      if (reduced) {
        showAll();
        return;
      }
      let revealed = progress.count;
      setCount(revealed);
      if (revealed >= length) { onReady(true); return; }
      onReady(false);
      timer = window.setInterval(() => {
        // A modal or hidden scene must not keep revealing text behind the
        // player's back. Keep the counter and resume from the same character.
        if (
          dialogueObstructed() ||
          textRef.current?.closest("[inert]")
        ) return;
        revealed += 1;
        progress.count = revealed;
        setCount(revealed);
        if (revealed >= length) {
          window.clearInterval(timer);
        }
      }, speed);
      timerRef.current = timer;
    };
    // The line's pause (# pause:) comes before its first character, also where the
    // text then shows at once (reduced motion); a tap ends it (activate).
    let pause: number | undefined;
    if (pauseMs && !progress.paused && progress.count === 0 && length > 0) {
      setCount(0);
      onReady(false);
      pause = window.setTimeout(() => {
        progress.paused = true;
        write();
      }, pauseMs);
      pauseRef.current = pause;
    } else write();
    return () => {
      window.clearTimeout(pause);
      window.clearInterval(timer);
    };
  }, [text, speed, onReady, pauseMs]);
  const ready = count >= chars.length;
  // The line's shake (# shake: window) plays once, as its text starts to show.
  useEffect(() => {
    const progress = progressRef.current;
    if (!shake || progress.shaken || count === 0 || !textRef.current) return;
    progress.shaken = true;
    shakeWindow(textRef.current);
  }, [shake, count]);
  // The line's voice (# voice:) starts with its text too: after its pause, or at once when the text shows at once.
  useLineVoice(voiceId, count > 0, voice?.muted ?? false, voice?.onState);
  // Its sounds (# se: and its scene tags' cues) start with its text as well, once; auto-advance does not wait for them.
  // Its scene shake (# shake) is one of its cues: once, with a short vibration (its own setting; also under reduced
  // motion, which has no shake), never for a line a load brought back nor during 高速送り.
  const sceneShake = delivery?.sceneShake;
  useLineSounds(text, seId, cues, count > 0, voice?.muted ?? false, sceneShake ? () => {
    shakeScene(textRef.current, sceneShake);
    vibrate("shake");
  } : undefined);
  function activate() {
    // A compact settings menu is not a native modal, so its open state must also block taps on the text behind it.
    if (dialogueObstructed() || textRef.current?.closest("[inert]")) return;
    if (!ready) {
      window.clearTimeout(pauseRef.current);
      window.clearInterval(timerRef.current);
      setCount(chars.length);
      progressRef.current.paused = true;
      progressRef.current.count = chars.length;
      onReady(true);
    } else {
      onAdvance?.();
    }
  }
  useImperativeHandle(ref, () => ({ activate }));
  // 「日本語訳あり」: the window turns over (a quarter turn out, the other side in), or at once under reduced motion.
  const turnable = useContext(JapaneseTapContext) && !!japanese && !!onAdvance;
  const [turned, setTurned] = useState(false);
  const turning = useRef(false);
  function turn() {
    if (turning.current || dialogueObstructed() || textRef.current?.closest("[inert]")) return;
    const target = textRef.current?.closest<HTMLElement>(`[${DIALOGUE_WINDOW_ATTRIBUTE}]`) ?? textRef.current;
    if (!target?.animate || motionReduced(false, target)) {
      setTurned((value) => !value);
      return;
    }
    turning.current = true;
    target.animate([{ rotate: "y 0deg" }, { rotate: "y 90deg" }], { duration: MOTION.instant, easing: EASE.in }).finished
      .then(() => {
        setTurned((value) => !value);
        return target.animate([{ rotate: "y -90deg" }, { rotate: "y 0deg" }], { duration: MOTION.instant, easing: EASE.out }).finished;
      })
      .catch(() => undefined)
      .finally(() => { turning.current = false; });
  }
  const pressed = turnable && ready ? turn : activate;
  useEffect(() => {
    if (ready) onReady(true);
  }, [ready, onReady]);
  return (
    <>
      <p
        ref={textRef}
        className="dialogue-text"
        data-testid="dialogue-text"
        {...{ [DIALOGUE_LINE_ATTRIBUTE]: "" }}
        data-ready={ready}
        role={onAdvance ? "button" : undefined}
        tabIndex={onAdvance ? 0 : undefined}
        aria-pressed={turnable ? turned : undefined}
        lang={turned ? "ja" : undefined}
        onClick={onAdvance ? pressed : undefined}
        onKeyDown={
          onAdvance
            ? (event) => {
                if (isPressKey(event)) {
                  event.preventDefault();
                  if (ready) keyboardAdvanceAt = performance.now();
                  activate();
                }
              }
            : undefined
        }
      >
        <span className="sr-only">{turned ? japanese : text}</span>
        <span aria-hidden="true" className={delivery?.large ? "dialogue-large" : undefined}>
          {turned ? japanese : emphasised ? spans.map((span) => <LinePart key={span.start} span={span} chars={chars} count={count} still={stillWords} />) : <>
            {chars.slice(0, count).join("")}
            <span className="unrevealed">{chars.slice(count).join("")}</span>
          </>}
        </span>
        {onAdvance && (
          <span
            className="dialogue-next-mark"
            aria-hidden="true"
            style={{ visibility: ready ? "inherit" : "hidden" }}
          >
            ▼
          </span>
        )}
      </p>
    </>
  );
}
