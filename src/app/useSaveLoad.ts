import { useMemo, useState } from "react";
import { playSe } from "../audio/sound-effects";
import type { usePresentationSettings } from "../components/usePresentationSettings";
import { refreshOffline } from "../offline/offline-status";
import { oldDataContext, readOldData, type KeyedStorage } from "../persistence/old-data";
import { journeyStorage, type SaveSlot } from "../persistence/journey-storage";
import type { SaveSlots } from "./app-storage";
import type { DeleteSnapshot } from "./save-deletion";
import { leaveStep } from "./unsaved-progress";
import type { useGameSession } from "./useGameSession";
import type { NoticeStore } from "./notice-store";

import { t } from "../i18n";
/**
 * 「セーブ・ロード」 (SaveSlots.tsx; GameApp) and the ways out of the game it holds: saving into a slot, loading one (another
 * slot or journey once the player has confirmed losing unsaved play), 保存データの消去 and 「古い保存データの整理」, and what
 * it says about its own actions. `loadSavedGame`: GameApp's own load of the played slot, which puts the loaded game in place.
 * A save that succeeded drops the ribbon onto the header's 「セーブ・ロード」 through the notices' store (`notices`).
 */
export function useSaveLoad({ session, notices, saves, journeyId, isDebug, oldDataStorage, onSwitchJourney, displaySettings, offlineEntries, loadSavedGame }: {
  session: ReturnType<typeof useGameSession>;
  notices: NoticeStore;
  saves: SaveSlots | undefined;
  journeyId: string;
  isDebug: boolean;
  oldDataStorage: KeyedStorage | undefined;
  onSwitchJourney: ((id: string) => void) | undefined;
  displaySettings: ReturnType<typeof usePresentationSettings>;
  /** The page shows 「オフラインで遊ぶ」's entries (useOfflineEntries). */
  offlineEntries: boolean;
  loadSavedGame: () => void;
}) {
  const { game, invalid, save, setNotice } = session;
  const [deleteSnapshot, setDeleteSnapshot] = useState<DeleteSnapshot | null>(null);
  // What セーブ・ロード says about its own actions (in ゲームの設定 until 2026-11-20): why automatic saving could not be turned
  // on, under its checkbox, or why the save data cannot be deleted, under 「保存データの消去」. Other words of the game stay on its page.
  const [notice, setSaveLoadNotice] = useState<{ text: string; at: "autosave" | "delete" } | null>(null);
  const [oldDataOpen, setOldDataOpen] = useState(false);
  // The title's way into 「古い保存データの整理」, beside its notice of a save it cannot open: only when the list has
  // something (read as the notice appears; the dialog says so if a cleanup has emptied it since).
  const titleOldData = useMemo(() => {
    if (game || !invalid || isDebug || !oldDataStorage) return false;
    try { return readOldData(oldDataStorage, oldDataContext(journeyId)).items.length > 0; } catch { return false; }
  }, [game, invalid, isDebug, oldDataStorage, journeyId]);
  const [switchJourneyTo, setSwitchJourneyTo] = useState<string | null>(null);
  // Its dialog (the time it opened, for the line of the last automatic save), and the slot whose switch waits for the
  // player to confirm losing unsaved play.
  const [openedAt, setOpenedAt] = useState<number | null>(null);
  const [switchSlotTo, setSwitchSlotTo] = useState<SaveSlot | null>(null);
  const [confirmLoad, setConfirmLoad] = useState(false);
  const playedSlot: SaveSlot = saves?.slot ?? 1;
  // セーブ・ロード's way into 「古い保存データの整理」 (in ゲームの設定 until 2026-11-20): only when the list has something, as
  // on the title (read as セーブ・ロード opens; the entry stays while it is open, where the cleanup gives the focus back, and
  // the cleanup says so if it has emptied the list since).
  const open = openedAt !== null;
  const oldData = useMemo(() => {
    if (!open || isDebug || !oldDataStorage) return false;
    try { return readOldData(oldDataStorage, oldDataContext(journeyId)).items.length > 0; } catch { return false; }
  }, [open, isDebug, oldDataStorage, journeyId]);
  /** ≡メニュー's 「セーブ・ロード」. */
  function openSaveLoad() {
    setSaveLoadNotice(null);
    // What the device keeps for 「オフラインで遊ぶ」 may have changed meanwhile (a run that ended, another tab).
    if (offlineEntries) void refreshOffline();
    setOpenedAt(Date.now());
  }
  function saveIntoSlot(slot: SaveSlot) {
    setOpenedAt(null);
    const saved = slot === playedSlot || !saves
      ? save()
      : session.saveTo(journeyStorage(saves.base, journeyId, slot), t("セーブ{slot}", { slot }));
    if (!saved) return;
    playSe("save");
    notices.markSaved();
  }
  function loadFromSlot(slot: SaveSlot) {
    setOpenedAt(null);
    if (slot === playedSlot) reload();
    else requestSlotSwitch(slot);
  }
  function requestSlotSwitch(slot: SaveSlot) {
    if (!saves) return;
    const step = leaveStep({ way: "switch_slot", from: saves.slot, to: slot }, session.hasUnsavedProgress());
    if (step === "ask") setSwitchSlotTo(slot);
    else if (step === "leave") saves.onSwitch(slot);
  }
  function requestJourneySwitch(id: string) {
    if (!onSwitchJourney) return;
    const step = leaveStep({ way: "switch_journey", from: journeyId, to: id }, session.hasUnsavedProgress());
    // In play its confirmation opens over セーブ・ロード (ゲームの設定 until 2026-11-20), whose 「戻る」 goes back to it.
    if (step === "ask") setSwitchJourneyTo(id);
    else if (step === "leave") onSwitchJourney(id);
  }
  /** Where a refusal to delete says why: under 「保存データの消去」 while セーブ・ロード is open, else the page's notice. */
  const deleteReport = openedAt !== null ? (text: string) => setSaveLoadNotice({ text, at: "delete" }) : undefined;
  /**
   * 保存データの消去 (「セーブ・ロード」's since 2026-11-20, or the title's): its confirmation opens over 「セーブ・ロード」, whose
   * 「消去せず戻る」 goes back to it (2026-11-14 user decision); why it cannot be asked is said where it was asked.
   */
  function requestDelete() {
    setSaveLoadNotice(null);
    const snapshot = session.prepareDelete(deleteReport);
    if (snapshot) setDeleteSnapshot(snapshot);
  }
  function reload() {
    if (leaveStep({ way: "load_save" }, session.hasUnsavedProgress()) === "ask") {
      setConfirmLoad(true);
      return;
    }
    loadSavedGame();
  }
  function setAutoSave(enabled: boolean) {
    setSaveLoadNotice(null);
    if (enabled && !session.persistCurrent((text) => setSaveLoadNotice({ text, at: "autosave" }))) return;
    if (displaySettings.update({ autoSave: enabled })) setNotice("");
  }
  return {
    openedAt, open, openSaveLoad, close: () => setOpenedAt(null), notice, playedSlot, oldData, titleOldData,
    oldDataOpen, setOldDataOpen, deleteSnapshot, setDeleteSnapshot, deleteReport, requestDelete, saveIntoSlot, loadFromSlot,
    requestSlotSwitch, switchSlotTo, setSwitchSlotTo, requestJourneySwitch, switchJourneyTo, setSwitchJourneyTo,
    confirmLoad, setConfirmLoad, setAutoSave,
  };
}
