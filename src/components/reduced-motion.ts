/**
 * Whether motion is reduced (2026-11-29: one way to ask): the system's reduced motion, or the game's 「演出を短縮する」 — told
 * by the screen (`setting`, its `reduceMotion`), or read from the page (the app shell's `.reduce-motion`, around `at`
 * when given: Debug's 音と演出の見本 puts the class on its own stage). Stylesheets ask the same with
 * `@media (prefers-reduced-motion: reduce)` and `.reduce-motion`.
 */
export function motionReduced(setting = false, at?: Element | null): boolean {
  if (setting || systemMotionReduced()) return true;
  if (typeof document === "undefined") return false;
  return at ? at.closest(".reduce-motion") !== null : document.querySelector(".app-shell.reduce-motion") !== null;
}

/** The system's reduced motion alone (what the game's 「演出を短縮する」 leaves as it is: the typing of a line). */
export function systemMotionReduced(): boolean {
  return typeof window !== "undefined" && !!window.matchMedia?.("(prefers-reduced-motion: reduce)").matches;
}
