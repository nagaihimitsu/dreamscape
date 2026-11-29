import { getJourney } from "../content/journeys";
import { isJourneyComplete } from "../domain/city-travel";
import { difficultyOf, type Difficulty } from "../domain/difficulty";
import { loadGame, MEMORY_KEY, replaceWithNewJourney, type SaveResult, type StorageLike } from "../persistence";
import type { GameState } from "../domain/game";
import { SAVE_SLOTS, journeyStorage, type SaveSlot } from "../persistence/journey-storage";

import { t } from "../i18n";
// The slot played last (lastSlotKey, readLastSlot, rememberSlot) lives in last-slot.ts: the title reads it without the game.
export { lastSlotKey, readLastSlot, rememberSlot } from "./last-slot";

/** What a slot holds, as the list of saves shows it. Relationship values are never shown. */
export type SlotSummary =
  | { slot: SaveSlot; status: "empty" }
  | { slot: SaveSlot; status: "saved"; playerName: string; heroineName: string; cityJa: string; day: number; finished: boolean;
      difficulty: Difficulty }
  | { slot: SaveSlot; status: "unreadable" };

/** Each slot of the journey in order: empty, a save this version loads (names, city, day), or one it cannot read. */
export function slotSummaries(base: StorageLike & { removeItem(key: string): void }, journeyId: string): SlotSummary[] {
  return SAVE_SLOTS.map((slot) => summarizeSlot(journeyStorage(base, journeyId, slot), journeyId, slot));
}

/** What one slot's storage holds (also Debug's isolated storage, shown as its only slot). */
export function summarizeSlot(storage: StorageLike, journeyId: string, slot: SaveSlot): SlotSummary {
  const loaded = loadGame(storage);
  if (loaded.status === "empty") return { slot, status: "empty" };
  if (loaded.status === "invalid") return { slot, status: "unreadable" };
  const { state } = loaded;
  const cities = getJourney(journeyId)?.cities ?? [];
  return {
    slot, status: "saved", playerName: state.playerName, heroineName: state.heroineName,
    cityJa: cities.find((city) => city.id === state.currentCityId)?.nameJa ?? "",
    day: state.travel.day, finished: isJourneyComplete(state), difficulty: difficultyOf(state),
  };
}

/**
 * 「セーブ・ロード」's セーブ into a slot other than the one played (2026-11-19 user decision): the game as it is now goes
 * into `target` in place of what it holds (an empty slot, or a save the player chose to overwrite), with the played
 * slot's 旅の思い出, so the slot becomes a copy of this play. Play goes on in the slot played. A slot this version cannot
 * read is never written over (replaceWithNewJourney refuses it).
 */
export function saveToAnotherSlot(from: StorageLike & { removeItem(key: string): void }, target: StorageLike & { removeItem(key: string): void },
  state: GameState): SaveResult {
  const before = loadGame(target);
  if (before.status === "invalid") return { ok: false, message: t("読み込めないセーブを保護するため、上書きしませんでした。") };
  const written = replaceWithNewJourney(target, state, before.status === "loaded" ? before.state : null);
  if (!written.ok) return written;
  try {
    const memory = from.getItem(MEMORY_KEY);
    if (memory === null) target.removeItem(MEMORY_KEY);
    else target.setItem(MEMORY_KEY, memory);
  } catch {
    // The slot's former 旅の思い出 belonged to the journey just written over: it does not stay beside this play's save.
    try { target.removeItem(MEMORY_KEY); } catch { /* the notice says the copy failed */ }
    return { ok: false, message: t("セーブは保存しましたが、旅の思い出を写せませんでした。空き容量やブラウザの保存設定を確認してください。") };
  }
  return { ok: true };
}
