/** Logical slot names. Browser journeys map them to per-journey keys (journey-storage.ts);
 * isolated Debug/test storage uses them as they are. schemaVersion controls compatibility. */
export const SAVE_KEY = "dreamscape.save.v1";
export const LEARNING_KEY = "dreamscape.learning.v1";
/** The lines this device has read (read-skip, src/components/read-skip.ts): a per-device record apart from the save and notes. */
export const READ_LINES_KEY = "dreamscape.read-lines.v1";
/**
 * The words of the country this device has learned (`# local_word:`, src/features/learning/local-words.ts): a per-device
 * record apart from the save, shown in the English notes and removed with them by 「保存データの消去」.
 */
export const LOCAL_WORDS_KEY = "dreamscape.local-words.v1";
/**
 * 旅の思い出 (2026-11-19 user decision; docs/01 「クリア後・難易度・複数のセーブ」): the journey last finished in this slot,
 * kept as it was when 「もう一度この旅を」 started a new one, so its end roll, album, music room and numbers can be seen again.
 * One per save slot (a later finish replaces it); removed with the slot's save by 「保存データの消去」.
 */
export const MEMORY_KEY = "dreamscape.memory.v1";

export interface StorageLike {
  getItem(key: string): string | null;
  setItem(key: string, value: string): void;
  physicalKey?(key: string): string;
  /** Absent for isolated debug/test storage; browser journey slots always set it. */
  journeyId?: string;
  /**
   * Whether another save slot of the journey holds a save (journey-storage.ts); absent for a storage of one slot. Its
   * English notes, read lines and words learned are shared by the slots, so deleting one slot's save keeps them then.
   */
  otherSlotsInUse?(): boolean;
}
