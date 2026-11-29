import { useCallback, useEffect, useMemo, useState } from "react";
import type { GameState } from "../domain/game";
import { heldItemIds } from "../domain/item-changes";
import { metTerms } from "../domain/glossary";
import type { Learning } from "../features/learning/useLearning";
import { metQuestions } from "../features/learning/EnglishReview";
import { snsArrivedIds } from "../features/journey/sns";
import { ENGLISH_NOTE_SHOWN } from "./NoteDialog";
import { englishNoteKeys, markSeen, seenAll, unseenIds, type MarkKind, type SeenMarks } from "./seen-marks";

/** 英語ノート's entries are its questions; the words of the country (`word:` marks of the same memory) are 旅のことば's. */
const isWordMark = (id: string) => id.startsWith("word:");

/**
 * What the player has looked at during this play (seen-marks.ts; GameApp): the held items in their open detail, the clues
 * in 手がかり帳 and the entries of 英語ノート; one not looked at has its dot (and 「NEW」). In this tab's memory only: a new
 * game, a load and Debug's return empty it (`forget`), and then everything there is counts as seen; what the player opens
 * is seen (`see`; the clue book while `notebook` is open). The dots of what is new, read from the game at each render.
 */
export function useSeenMarks({ game, learning, learnedWords, notebook }: {
  game: GameState | null;
  learning: Learning;
  /** This device's words of the country in this journey (useLocalWords). */
  learnedWords: readonly string[];
  notebook: boolean;
}) {
  const [seenMarks, setSeenMarks] = useState<SeenMarks | null>(null);
  // The memory starts from everything there is, and what the player opens is seen.
  // 英語ノート's entries, read again when an answer, a record or a word learned changes (the records' content is checked).
  const englishKey = useMemo(
    () => (game ? englishNoteKeys(ENGLISH_NOTE_SHOWN ? metQuestions(game, learning) : [], learnedWords) : []).join("\n"),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [!!game, game?.battleRecords, game?.pastBattleIds, game?.activeBattle?.battleId, game?.activeBattle?.contentHash, game?.activeBattle?.answers, learning.data.records, learnedWords],
  );
  const englishIds = englishKey ? englishKey.split("\n") : [];
  const albumIds = game?.album.map((photo) => photo.imageId) ?? [];
  const snsIds = game ? snsArrivedIds(game) : [];
  useEffect(() => {
    if (game && !seenMarks) setSeenMarks(seenAll({ items: heldItemIds(game.inventory), clues: game.discoveredClueIds, english: englishIds, glossary: metTerms(game), album: albumIds, sns: snsIds }));
  });
  useEffect(() => {
    if (notebook && game) setSeenMarks((marks) => marks && markSeen(marks, "clues", game.discoveredClueIds));
  }, [notebook, game]);
  const see = useCallback((kind: MarkKind, ids: readonly string[]) => setSeenMarks((marks) => marks && markSeen(marks, kind, ids)), []);
  const forget = useCallback(() => setSeenMarks(null), []);
  const questionMarks = englishIds.filter((id) => !isWordMark(id));
  const wordMarks = englishIds.filter(isWordMark);
  // 旅の図鑑's terms met in play: its dot while one has not been seen there.
  const metGlossary = game ? metTerms(game) : [];
  return {
    marks: seenMarks, see, forget, englishKey, questionMarks, wordMarks, albumIds, snsIds, metGlossary,
    // 旅の記録's 「写真」: its dot while a photo taken in play has not been shown there (2026-11-25); 旅の記録 then opens on it.
    albumNew: unseenIds(seenMarks?.album, albumIds).length > 0,
    // 旅の記録's 「SNS」: its dot while a post or comment that arrived in play has not been shown there (2026-11-27); a new
    // comment's own red dot there; 旅の記録 then opens on it.
    snsNewIds: unseenIds(seenMarks?.sns, snsIds),
    cluesNew: !!game && unseenIds(seenMarks?.clues, game.discoveredClueIds).length > 0,
    englishNew: unseenIds(seenMarks?.english, questionMarks).length > 0,
    wordsNew: unseenIds(seenMarks?.english, wordMarks).length > 0,
    glossaryNew: unseenIds(seenMarks?.glossary, metGlossary).length > 0,
  };
}
