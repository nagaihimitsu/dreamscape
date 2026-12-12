// 「Quiz」 (2026-11-18 user decision: a short cut-in as a quiz starts, nothing elaborate; QuizCutIn.tsx). Presentation
// only: it changes no game state and no save.
import { MOTION } from "../../components/motion";

/**
 * How long it shows (ms): short, and shorter and still with reduced motion. Each is longer than a double tap's moment
 * (DOUBLE_TAP_WINDOW_MS), whose second tap it ignores, so a later tap can still end it early.
 */
export const QUIZ_CUTIN_MS = MOTION.slow;
export const QUIZ_CUTIN_STILL_MS = MOTION.scene;

export function quizCutInDuration(still: boolean): number {
  return still ? QUIZ_CUTIN_STILL_MS : QUIZ_CUTIN_MS;
}
