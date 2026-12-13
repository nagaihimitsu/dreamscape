import { useCallback, useEffect, useState } from "react";
import type { GameState } from "../domain/game";
import { heldItemIds } from "../domain/item-changes";
import { metTerms } from "../domain/glossary";
import { metExhibits } from "../domain/exhibits";
import { snsArrivedIds } from "../features/journey/sns";
import { markSeen, seenAll, unseenIds, type MarkKind, type SeenMarks } from "./seen-marks";

/**
 * What the player has looked at during this play (seen-marks.ts; GameApp): the held items in their open detail, the clues
 * in 手がかり帳 and the words of 旅のことば; one not looked at has its dot (and 「NEW」). In this tab's memory only: a new
 * game, a load and Debug's return empty it (`forget`), and then everything there is counts as seen; what the player opens
 * is seen (`see`; the clues as 手がかり帳's page shows: useNote). The dots of what is new, read from the game at each render.
 */
export function useSeenMarks({ game, learnedWords }: {
  game: GameState | null;
  /** This device's words of the country in this journey (useLocalWords). */
  learnedWords: readonly string[];
}) {
  const [seenMarks, setSeenMarks] = useState<SeenMarks | null>(null);
  // The memory starts from everything there is, and what the player opens is seen.
  const wordMarks = game ? learnedWords : [];
  const wordsKey = wordMarks.join("\n");
  const albumIds = game?.album.map((photo) => photo.imageId) ?? [];
  const snsIds = game ? snsArrivedIds(game) : [];
  useEffect(() => {
    if (game && !seenMarks) setSeenMarks(seenAll({ items: heldItemIds(game.inventory), clues: game.discoveredClueIds, words: wordMarks, glossary: metTerms(game),
      exhibits: metExhibits(game), album: albumIds, sns: snsIds }));
  });
  const see = useCallback((kind: MarkKind, ids: readonly string[]) => setSeenMarks((marks) => marks && markSeen(marks, kind, ids)), []);
  const forget = useCallback(() => setSeenMarks(null), []);
  // 旅の図鑑's terms met in play: its dot while one has not been seen there.
  const metGlossary = game ? metTerms(game) : [];
  // 旅の展示室's exhibits met in play: its dot while one has not been seen there (2026-12-13).
  const metExhibitIds = game ? metExhibits(game) : [];
  return {
    marks: seenMarks, see, forget, wordsKey, wordMarks, albumIds, snsIds, metGlossary, metExhibitIds,
    // 旅の記録's 「写真」: its dot while a photo taken in play has not been shown there (2026-11-25); 旅の記録 then opens on it.
    albumNew: unseenIds(seenMarks?.album, albumIds).length > 0,
    // 旅の記録's 「SNS」: its dot while a post or comment that arrived in play has not been shown there (2026-11-27); a new
    // comment's own red dot there; 旅の記録 then opens on it.
    snsNewIds: unseenIds(seenMarks?.sns, snsIds),
    cluesNew: !!game && unseenIds(seenMarks?.clues, game.discoveredClueIds).length > 0,
    wordsNew: unseenIds(seenMarks?.words, wordMarks).length > 0,
    glossaryNew: unseenIds(seenMarks?.glossary, metGlossary).length > 0,
    exhibitsNew: unseenIds(seenMarks?.exhibits, metExhibitIds).length > 0,
  };
}
