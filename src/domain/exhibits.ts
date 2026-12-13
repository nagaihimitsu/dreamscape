import { exhibits as contentExhibits, type ListedExhibit } from "../content";
import { getJourneyForCity } from "../content/journeys";
import { lineOnScreen } from "./album";
import type { GameState } from "./game-state-schema";

// 旅の展示室 (2026-12-13 user decision): a line's `# exhibit:` puts the exhibit it shows in the save's 旅の展示室 the first time
// the line is on screen in a game, as 旅の図鑑 takes a line's terms (glossary.ts). Pure rules: the game's action
// (applyPlayerAction) and a new game's start record, so an exhibit is met once per save: a re-read, a reload, a replayed
// scene, a resumed save or another line with the same tag never adds it again. Debug plays in its own memory storage
// (src/dev/DebugMode.tsx), so nothing it records reaches the normal save.

/** The exhibits of the save's 旅の展示室, in the order met (a save written before 旅の展示室 has none). */
export const metExhibits = (state: Pick<GameState, "exhibits">): readonly string[] => state.exhibits ?? [];

/**
 * The state with the exhibit of the line on screen added to 旅の展示室: an exhibit of the save's journey not met before
 * (`exhibits`: the content's). The state comes back unchanged when the line shows none, or one met already (or of no
 * exhibit of the journey). Called on the snapshot an action leaves (no revision of its own).
 */
export function recordExhibits(state: GameState, exhibits: readonly Pick<ListedExhibit, "id" | "journeyId">[] = contentExhibits): GameState {
  const id = lineOnScreen(state)?.frame.exhibit?.id;
  if (!id || metExhibits(state).includes(id)) return state;
  const journeyId = getJourneyForCity(state.currentCityId)?.id;
  if (!exhibits.some((exhibit) => exhibit.id === id && exhibit.journeyId === journeyId)) return state;
  return { ...state, exhibits: [...metExhibits(state), id] };
}

/**
 * A saved 旅の展示室 names only exhibits this build has for the save's journey, as the save's other references do. Otherwise
 * the save is not loaded and its data is kept (persistence loadGame).
 */
export function validateExhibits(state: GameState, exhibits: readonly Pick<ListedExhibit, "id" | "journeyId">[] = contentExhibits): void {
  const journeyId = getJourneyForCity(state.currentCityId)?.id;
  for (const id of metExhibits(state))
    if (!exhibits.some((exhibit) => exhibit.id === id && exhibit.journeyId === journeyId))
      throw new Error("旅の展示室の展示の参照先が見つかりません。");
}
