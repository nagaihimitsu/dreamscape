import { LEARNING_KEY, SAVE_KEY, isKeptForOther, loadGame, sameGameState, type LoadResult, type StorageLike } from "../persistence";
import type { SaveBaseline } from "./save-recovery";

import { t } from "../i18n";
/** `sharedKept`: another save slot holds a save, so only this slot's save is deleted (the notes and records stay). */
export type DeleteSnapshot = { game: string | null; learning: string | null; sharedKept: boolean };
export type DeleteRequest = { snapshot?: DeleteSnapshot; notice?: string };

/** What this tab knows about the save it shows. */
export type DeleteSession = SaveBaseline & {
  hasGame: boolean;
  /** Result of loading the slot when the page opened. */
  loaded: LoadResult;
};

/**
 * Before asking for confirmation, require that storage still holds exactly what this tab last
 * observed, so an older tab cannot delete progress saved by another one. The returned snapshot is
 * checked again by `deleteSaveData` when the player confirms.
 */
export function checkDeleteRequest(storage: StorageLike, session: DeleteSession): DeleteRequest {
  const { hasGame, savedGame, protectedOriginal, loaded } = session;
  try {
    const current = loadGame(storage);
    // Another journey's save found in this slot stays protected: it is never deleted from this
    // journey's screens (the title does not offer it either, titleSaveActions).
    if (current.status === "invalid" && isKeptForOther(current)) return { notice: current.message };
    if (hasGame) {
      if (savedGame === null
        ? protectedOriginal === null
          ? current.status !== "empty"
          : current.status !== "invalid" || current.raw !== protectedOriginal
        : current.status !== "loaded" || !sameGameState(current.state, savedGame)) {
        return { notice: t("別のタブでセーブが更新されています。ページを読み込み直してからやり直してください。") };
      }
    } else if (loaded.status !== "invalid" || current.status !== "invalid" || current.raw === null || current.raw !== loaded.raw) {
      return { notice: t("保存データを確認できません。ページを読み込み直してからやり直してください。") };
    }
    return { snapshot: { game: storage.getItem(SAVE_KEY), learning: storage.getItem(LEARNING_KEY), sharedKept: storage.otherSlotsInUse?.() ?? false } };
  } catch {
    return { notice: t("保存データを読み取れませんでした。ブラウザの保存設定を確認してください。") };
  }
}
