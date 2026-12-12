import { useEffect, useRef, useState, type MouseEvent } from "react";
import { systemMotionReduced } from "../../components/reduced-motion";
import { DOUBLE_TAP_WINDOW_MS, isSecondTap } from "../../components/double-tap";
import { showIgnoredTap } from "../../components/ignored-tap";
import { playSe } from "../../audio/sound-effects";
import { answerBeat, CORRECT_HOLD_MS } from "./answer-beat";

/**
 * What a quiz answer saved in the mounted screen plays (ためと決め, 2026-11-13 user decision): the screen's quiz (a battle's,
 * a scene's: docs/17 stage 2). Presentation only: the answer is saved and scored before any of it; a restored answer's
 * explanation is final and plays nothing.
 * - a right answer is held still (CORRECT_HOLD_MS), then its glow, its sound and its explanation;
 * - its sound once: quiz_correct or quiz_incorrect, quiz_perfect for the last answer of a full score;
 * - a special quiz's answer and the last of a full score: the stamp over the scene (`effect`), dismissed by a tap;
 * - the explanation takes the focus, its start shown;
 * - the second tap of a double tap on an answer is ignored (`onClickCapture` on the screen).
 */
export function useAnswerBeat({ feedback, answerKey, answer, perfect, special, reduceMotion }: {
  /** The screen shows an answer's explanation now. */
  feedback: boolean;
  /** The answer on screen (its quiz, round and option). */
  answerKey: string;
  answer: { correct: boolean } | undefined;
  /** It is the last answer of a full score. */
  perfect: boolean;
  /** A reasoning quiz's (its wrong answer stamps too). */
  special: boolean;
  reduceMotion: boolean;
}) {
  // Only animate an answer saved in this mounted screen.
  const [animatedAnswer, setAnimatedAnswer] = useState<string | null>(null);
  // When this screen last saved an answer; a tap right after it is the answer's double tap.
  const answeredAt = useRef<number | null>(null);
  // Shown as data-answer-settling while such taps are ignored (tests wait for it to end).
  const [settling, setSettling] = useState(false);
  useEffect(() => {
    if (!settling) return;
    const timer = window.setTimeout(() => setSettling(false), DOUBLE_TAP_WINDOW_MS);
    return () => window.clearTimeout(timer);
  }, [settling]);
  const [effectAnswer, setEffectAnswer] = useState<string | null>(null);
  // The right answer being held still (its key), then the one whose option gives its pulse.
  const [heldAnswer, setHeldAnswer] = useState<string | null>(null);
  const [glowAnswer, setGlowAnswer] = useState<string | null>(null);
  const holding = feedback && heldAnswer === answerKey;
  useEffect(() => {
    if (!heldAnswer) return;
    const timer = window.setTimeout(() => {
      setHeldAnswer(null);
      setGlowAnswer(heldAnswer);
      setEffectAnswer(heldAnswer);
    }, CORRECT_HOLD_MS);
    return () => window.clearTimeout(timer);
  }, [heldAnswer]);
  const sounded = useRef<string | null>(null);
  useEffect(() => {
    if (!feedback || !answer || animatedAnswer !== answerKey || holding || sounded.current === answerKey) return;
    sounded.current = answerKey;
    playSe(perfect ? "quiz_perfect" : answer.correct ? "quiz_correct" : "quiz_incorrect");
  }, [feedback, answer, animatedAnswer, answerKey, perfect, holding]);
  useEffect(() => {
    if (!effectAnswer) return;
    const media = window.matchMedia("(prefers-reduced-motion: reduce)");
    if (!feedback || effectAnswer !== answerKey || reduceMotion || document.hidden || media.matches) {
      setEffectAnswer(null);
      return;
    }
    const dismiss = () => setEffectAnswer(null);
    const timer = window.setTimeout(dismiss, perfect ? 1300 : 900);
    const onVisibility = () => { if (document.hidden) dismiss(); };
    const onMotionChange = () => { if (media.matches) dismiss(); };
    document.addEventListener("pointerdown", dismiss, true);
    document.addEventListener("keydown", dismiss, true);
    document.addEventListener("visibilitychange", onVisibility);
    if (media.addEventListener) media.addEventListener("change", onMotionChange);
    else media.addListener(onMotionChange);
    return () => {
      window.clearTimeout(timer);
      document.removeEventListener("pointerdown", dismiss, true);
      document.removeEventListener("keydown", dismiss, true);
      document.removeEventListener("visibilitychange", onVisibility);
      if (media.removeEventListener) media.removeEventListener("change", onMotionChange);
      else media.removeListener(onMotionChange);
    };
  }, [feedback, answerKey, effectAnswer, perfect, reduceMotion]);
  useEffect(() => {
    // The explanation is not on the page while its right answer is held (it comes, and is focused, after).
    if (!feedback || holding) return;
    // The explanation stands in the window in the question's place (screen readers read on from it), its start shown.
    const focusFeedback = () => {
      const shown = document.getElementById("battle-feedback");
      if (!shown) return;
      shown.closest(".vn-window-body")?.scrollTo({ top: 0 });
      shown.focus({ preventScroll: true });
      const explanation = shown.querySelector(".quiz-explanation");
      if (explanation && explanation.getBoundingClientRect().top > window.innerHeight - 48) explanation.scrollIntoView({ block: "nearest" });
    };
    // A newly saved answer gets a short beat; restored frames, hidden tabs and reduced motion never wait for it.
    if (animatedAnswer !== answerKey || reduceMotion || document.hidden || systemMotionReduced()) {
      focusFeedback();
      return;
    }
    const timer = window.setTimeout(focusFeedback, 420);
    const cancel = () => window.clearTimeout(timer);
    const onVisibility = () => {
      if (document.hidden) {
        cancel();
        focusFeedback();
      }
    };
    // A player who starts interacting keeps their chosen focus.
    document.addEventListener("pointerdown", cancel, true);
    document.addEventListener("keydown", cancel, true);
    document.addEventListener("visibilitychange", onVisibility);
    return () => {
      cancel();
      document.removeEventListener("pointerdown", cancel, true);
      document.removeEventListener("keydown", cancel, true);
      document.removeEventListener("visibilitychange", onVisibility);
    };
  }, [feedback, answerKey, animatedAnswer, reduceMotion, holding]);
  return {
    holding,
    /** The answer was saved in this screen (its explanation and options animate). */
    animated: animatedAnswer === answerKey,
    settling,
    /** The chosen option glows. */
    glowing: !holding && feedback && glowAnswer === answerKey,
    /** The stamp shows over the scene (and the option's mark pops). */
    effect: feedback && effectAnswer === answerKey,
    /** An answer was saved (`key`: its answer key), right or not: its beat starts. */
    answered(key: string, right: boolean) {
      answeredAt.current = performance.now();
      setSettling(true);
      setAnimatedAnswer(key);
      const moving = !reduceMotion && !document.hidden && !systemMotionReduced();
      const beat = answerBeat({ right, moving, special });
      if (beat === "hold") setHeldAnswer(key);
      else if (beat === "glow") setGlowAnswer(key);
      else if (beat === "stamp") setEffectAnswer(key);
    },
    /** The screen's click capture: the second tap of a double tap on an answer is ignored, whatever moved under it. */
    onClickCapture(event: MouseEvent) {
      if (answeredAt.current !== null && isSecondTap(performance.now() - answeredAt.current)) {
        event.preventDefault();
        event.stopPropagation();
        // Heard and ignored: a faint ring where it landed (2026-11-13).
        if (event.detail > 0) showIgnoredTap(event.clientX, event.clientY);
      }
    },
  };
}
