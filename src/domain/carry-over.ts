import type { GameState } from "./game-state-schema";

// 「もう一度この旅を」 (2026-11-19 user decisions; docs/01 「クリア後・難易度・複数のセーブ」): what the journey begun again
// keeps of the finished one — what was collected, never what plays a part in the game: the album's photos and 旅の図鑑's
// terms, and 旅の展示室's exhibits (2026-12-13, collected like 旅の図鑑's terms). Progress, money, items, clues and the
// relationship start again. No condition reads any of them.

/** Each ID once, in the order first given. */
const union = (...lists: readonly (readonly string[])[]) => [...new Set(lists.flat())];

/**
 * The new journey `fresh` with what `finished` collected: its photos first (in the order taken, with where and when they
 * were taken then, marked `earlier`: the heroine's posts of the new journey do not use them), then any `fresh` already has;
 * its terms and its exhibits the same way.
 */
export function carryOver(finished: GameState, fresh: GameState): GameState {
  const photos = new Set(finished.album.map((photo) => photo.imageId));
  const glossary = union(finished.glossary ?? [], fresh.glossary ?? []);
  const exhibits = union(finished.exhibits ?? [], fresh.exhibits ?? []);
  return {
    ...fresh,
    album: [...finished.album.map((photo) => ({ ...photo, earlier: true as const })), ...fresh.album.filter((photo) => !photos.has(photo.imageId))],
    ...(glossary.length ? { glossary } : {}),
    ...(exhibits.length ? { exhibits } : {}),
  };
}
