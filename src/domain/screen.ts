import { t } from "../i18n";
import type { GameState } from "./game-state-schema";

/**
 * The screen a state shows (4.7): one pure function the game's screen (GameApp) and the list of the
 * player's actions (listPlayerActions, the exploration tests) both read, so they cannot drift. The
 * order is the screens': a scene (an arrival's, an epilogue's, a landmark's with its guide and observation among them), the
 * 「交際開始」 screen (after a `# confession` scene accepted), free time.
 */
export type Screen = "scene" | "romance_ending" | "free_time";
export function screenFor(state: Pick<GameState, "activeScene" | "occasion">): Screen {
  if (state.activeScene) return "scene";
  if (state.occasion?.romanceEnding) return "romance_ending";
  return "free_time";
}

/**
 * The exit of a result screen (the 「交際開始」 screen) names what comes next (2.7, 4.7): 「ツアーを続ける」 on a
 * running tour (tour stage 2a); otherwise undefined (the screen's own label, e.g. 「街歩きへ」).
 */
export const resultExitLabel = (state: Pick<GameState, "tour">): string | undefined =>
  state.tour?.status === "running" ? t("ツアーを続ける") : undefined;
