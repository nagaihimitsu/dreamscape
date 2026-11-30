import { lazy } from "react";
import { getJourney } from "../content/journeys";
import { LazyDialog } from "../components/LazyDialog";
import type { usePresentationSettings } from "../components/usePresentationSettings";
import { JourneySelection } from "../features/journey/JourneySelection";
import { SaveLoadDialog } from "../features/journey/SaveSlots";
import { oldDataContext, type KeyedStorage } from "../persistence/old-data";
import type { StorageLike } from "../persistence";
import type { SaveSlots } from "./app-storage";
import { ConfirmDialog, DeleteSaveDialog } from "./ConfirmDialogs";
import { autoSaveLine } from "./journey-hud-text";
import { offlineDeleteNote } from "./offline-summary";
import { slotSummaries, summarizeSlot } from "./save-slots";
import type { useGameSession } from "./useGameSession";
import type { useOfflineEntries } from "./useOfflineEntries";
import type { useSaveLoad } from "./useSaveLoad";

import { t } from "../i18n";
// Opened from a button, its own file, loaded when first opened (LazyDialog shows nothing while it loads and says so if it
// cannot be loaded).
const OldDataCleanup = lazy(() => import("./OldDataCleanup").then((module) => ({ default: module.OldDataCleanup })));

/**
 * The dialogs of useSaveLoad (GameApp): 「セーブ・ロード」 itself, the confirmations of a load, a slot's or a journey's switch
 * and 保存データの消去 that open over it (or over the title), and 「古い保存データの整理」. `loadSavedGame`: GameApp's own
 * load of the played slot, once the player has confirmed losing unsaved play.
 */
export function SaveLoadDialogs({ saveLoad, session, saves, storage, journeyId, isDebug, onSwitchJourney, displaySettings, offline, oldDataStorage, loadSavedGame }: {
  saveLoad: ReturnType<typeof useSaveLoad>;
  session: ReturnType<typeof useGameSession>;
  saves: SaveSlots | undefined;
  storage: StorageLike;
  journeyId: string;
  isDebug: boolean;
  onSwitchJourney: ((id: string) => void) | undefined;
  displaySettings: ReturnType<typeof usePresentationSettings>;
  offline: ReturnType<typeof useOfflineEntries>;
  oldDataStorage: KeyedStorage | undefined;
  loadSavedGame: () => void;
}) {
  const offlineEntries = offline.entries;
  return <>
    {saveLoad.confirmLoad && <ConfirmDialog id="load-title" title={t("保存した場面を読み込みますか？")} action={t("ロードする")} settlePresses
      onCancel={() => saveLoad.setConfirmLoad(false)} onAction={() => { saveLoad.setConfirmLoad(false); loadSavedGame(); }}>
      <p>{t("まだ保存していない進行は失われます。")}</p>
    </ConfirmDialog>}
    {saveLoad.deleteSnapshot && <DeleteSaveDialog debug={isDebug} journeyJa={getJourney(journeyId)?.nameJa ?? t("この旅行編")} slot={saves?.slot ?? 1}
      sharedKept={saveLoad.deleteSnapshot.sharedKept} offlineNote={offlineEntries ? offlineDeleteNote(offline.offline) : undefined}
      onCancel={() => saveLoad.setDeleteSnapshot(null)}
      onConfirm={() => {
        if (!session.deleteConfirmed(saveLoad.deleteSnapshot!, saveLoad.deleteReport)) {
          saveLoad.setDeleteSnapshot(null);
          return;
        }
        window.location.reload();
      }} />}
    {saveLoad.openedAt !== null && <SaveLoadDialog current={saveLoad.playedSlot} debug={isDebug}
      readSlots={() => saves ? slotSummaries(saves.base, journeyId) : [summarizeSlot(storage, journeyId, 1)]}
      autoSave={{ on: displaySettings.value.autoSave, disabled: !!displaySettings.error, onChange: saveLoad.setAutoSave,
        savedLine: autoSaveLine(session.savedAt, saveLoad.openedAt) }}
      notice={saveLoad.notice} onSave={saveLoad.saveIntoSlot} onLoad={saveLoad.loadFromSlot} onDelete={saveLoad.requestDelete}
      more={<>
        {/* オフライン (2026-11-17): what this device keeps of the journeys, in one line (a status region that stays
            mounted; how far a run is shows beside it and is not announced), and the way into the dialog that does the rest. */}
        {offlineEntries && <>
          <p role="status" className="offline-summary" data-testid="offline-summary">
            {offline.line.text}{offline.line.live && <span className="offline-summary-live" aria-hidden="true">{offline.line.live}</span>}
          </p>
          {offline.entryShown && <div className="settings-data-links">
            <button type="button" className="text-button offline-entry" data-testid="offline-save-load-entry" onClick={() => offline.setOpen(true)}>{t("オフラインで遊ぶ")}</button>
          </div>}
        </>}
        {saveLoad.oldData && <div className="settings-data-links">
          <button type="button" className="text-button old-data-entry" onClick={() => saveLoad.setOldDataOpen(true)}>{t("古い保存データの整理")}</button>
        </div>}
        {/* Another journey (from ゲームの設定 until 2026-11-20): its slots are its own; set apart from the saved data by a thin rule. */}
        {!isDebug && onSwitchJourney && <div className="save-load-journey">
          <JourneySelection value={journeyId} onChange={saveLoad.requestJourneySwitch} />
        </div>}
      </>}
      onClose={saveLoad.close} />}
    {saveLoad.switchSlotTo !== null && saves && <ConfirmDialog id="switch-slot-title" title={t("セーブ{slot}に切り替える", { slot: saveLoad.switchSlotTo })} action={t("切り替える")}
      onCancel={() => saveLoad.setSwitchSlotTo(null)} onAction={() => saves.onSwitch(saveLoad.switchSlotTo!)}>
      <p>{t("手動セーブしていない進行は失われます。切り替えますか？")}</p>
    </ConfirmDialog>}
    {saveLoad.switchJourneyTo && <ConfirmDialog id="switch-journey-title" title={t("旅行編を切り替える")} action={t("切り替える")}
      onCancel={() => saveLoad.setSwitchJourneyTo(null)} onAction={() => onSwitchJourney?.(saveLoad.switchJourneyTo!)}>
      <p>{t("手動セーブしていない進行は失われます。切り替えますか？")}</p>
    </ConfirmDialog>}
    {/* From the title's notice, or over セーブ・ロード (closing goes back to it, where it was). */}
    {saveLoad.oldDataOpen && oldDataStorage && <LazyDialog onClose={() => saveLoad.setOldDataOpen(false)}>
      <OldDataCleanup storage={oldDataStorage} context={oldDataContext(journeyId)} onClose={() => saveLoad.setOldDataOpen(false)} />
    </LazyDialog>}
  </>;
}
