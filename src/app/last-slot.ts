import type { StorageLike } from "../persistence/keys";
import { isSaveSlot, type SaveSlot } from "../persistence/journey-storage";

/**
 * The save slots of a journey (2026-11-19 user decision): which one this device played last, and what each holds, for
 * the list of saves (SaveSlots.tsx). The slot played last is a per-device preference beside the saves (like the
 * journey last opened, last-journey.ts), never part of a save; Debug's isolated storage neither reads nor writes it.
 */
export const lastSlotKey = (journeyId: string): string => `dreamscape.journey.${journeyId}.last-slot.v1`;

/** The slot this device played last in the journey; slot 1 when none is remembered or the storage cannot be read. */
export function readLastSlot(storage: Pick<StorageLike, "getItem">, journeyId: string): SaveSlot {
  try {
    const value = Number(storage.getItem(lastSlotKey(journeyId)));
    return isSaveSlot(value) ? value : 1;
  } catch {
    return 1;
  }
}

/** Remember the slot played; a storage that refuses the write is ignored (the journey then opens slot 1). */
export function rememberSlot(storage: Pick<StorageLike, "setItem">, journeyId: string, slot: SaveSlot): void {
  try {
    storage.setItem(lastSlotKey(journeyId), String(slot));
  } catch {
    // A preference only.
  }
}
