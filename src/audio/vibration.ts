import { useEffect } from "react";

// A tiny vibration for a few moments of play (2026-11-13 user decision), through the browser's Vibration API where it has
// one (Android's Chrome; iOS Safari has none, and there nothing happens). ≡メニュー's 「振動する」 (the display setting
// `vibration`, on by default, offered only where the browser can vibrate) turns it off. Vibration is no motion on screen:
// 「演出を短縮する」 and the system's reduced motion leave it as it is. Presentation only: nothing of the relationship
// ever vibrates, and a browser that refuses is left in silence.

/**
 * What vibrates: a held item gained, a clue recorded, a scene's shake (another effect's); and a mini-game's moments
 * (docs/13 2.6): a press (`tap`), a contact (`hit`), a good finish (`success`), a finish that went wrong (`fail`).
 */
export type VibrationKind = "item" | "clue" | "shake" | "tap" | "hit" | "success" | "fail";

/**
 * The three strengths of a vibration (milliseconds; 2026-11-29: few patterns, as the design's numbers): light (a press,
 * something received), medium (a contact), strong (a shake, a finish that went wrong). Never a long buzz.
 */
export const BUZZ = { light: 10, medium: 25, strong: 40 } as const;

/** Each kind's pattern: one strength, or on-off-on (a good finish: a little double tap). */
const PATTERNS: Readonly<Record<VibrationKind, number | readonly number[]>> = {
  item: BUZZ.light, clue: BUZZ.light, shake: BUZZ.strong, tap: BUZZ.light, hit: BUZZ.medium,
  success: [BUZZ.light, BUZZ.strong, BUZZ.light], fail: BUZZ.strong,
};

export const vibrationPattern = (kind: VibrationKind): number | readonly number[] => PATTERNS[kind];

/** Whether this browser has the Vibration API (GameApp shows 「振動する」 only then). */
export const canVibrate = (navigator: { vibrate?: unknown } | undefined): boolean => typeof navigator?.vibrate === "function";

/** ≡メニュー's 「振動する」 (useVibrationSetting). Off until the settings are read. */
let enabled = false;

/** Vibrates once for `kind`, when the setting is on, the browser can and the page is shown. */
export function vibrate(kind: VibrationKind): void {
  if (!enabled || typeof navigator === "undefined" || !canVibrate(navigator) || document.hidden) return;
  try {
    const pattern = vibrationPattern(kind);
    navigator.vibrate(typeof pattern === "number" ? pattern : [...pattern]);
  } catch {
    // A browser may refuse (no user gesture yet, a frame without permission): the game goes on.
  }
}

/** Applies ≡メニュー's 「振動する」 (GameApp). */
export function useVibrationSetting(on: boolean): void {
  useEffect(() => {
    enabled = on;
  }, [on]);
}
