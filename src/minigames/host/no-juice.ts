import type { MiniGameJuice } from "../contract";

/**
 * The juice toolkit that does nothing (outside a play, or before the host gives the real one). Kept apart from
 * juice.ts, which draws on the page: a skin reaches this module through kit.ts, and a skin is loaded by content:build's
 * scene walk (in Node) through its definition, so it must not pull page code in.
 */
export const NO_JUICE: MiniGameJuice = { hitStop() {}, shake() {}, flash() {}, burst() {}, squash() {}, denied() {} };
