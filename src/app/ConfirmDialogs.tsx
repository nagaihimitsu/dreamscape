import type { ReactNode } from "react";
import { ConfirmActionButton } from "../components/ConfirmActionButton";
import { Modal, ModalAnswers, ModalTitle } from "../components/Modal";
import { getJourney } from "../content/journeys";
import { getTransportMode } from "../content/transport";
import type { GameState } from "../domain/game";
import type { Difficulty } from "../domain/difficulty";
import type { MemoryLoad } from "../persistence";
import { DifficultyFields } from "../features/journey/DifficultyFields";
import { DepartureLuggage } from "../features/journey/JourneyMoments";
import { departureLuggage } from "../features/journey/journey-moments";
import { getRoundTripCity } from "../domain/city-travel";

/**
 * A confirmation (UI rules: no 「×」, its two answers at the foot): its question as the title, what it changes, 「戻る」 (or
 * `cancel`) focused first and the action beside it. `settlePresses` when it opens under the finger that opened it (from
 * ≡メニュー's panel). Closing by Esc is the cancel.
 */
export function ConfirmDialog({ id, title, eyebrow, children, cancel = "やめる", action, onCancel, onAction, settlePresses = false }: {
  id: string;
  title: ReactNode;
  eyebrow?: ReactNode;
  children: ReactNode;
  cancel?: string;
  action: string;
  onCancel: () => void;
  onAction: () => void;
  settlePresses?: boolean;
}) {
  return <Modal labelledBy={id} onClose={onCancel} settlePresses={settlePresses}>
    <ModalTitle id={id} eyebrow={eyebrow}>{title}</ModalTitle>
    {children}
    <ModalAnswers
      cancel={<button type="button" className="secondary" autoFocus onClick={onCancel}>{cancel}</button>}
      action={<button type="button" className="primary" onClick={onAction}>{action}</button>} />
  </Modal>;
}

/**
 * 保存データの消去's confirmation (from セーブ・ロード or the title): what goes and what stays, by where the save is (`sharedKept`:
 * a slot of a journey whose other slots share the learning record), or Debug's isolated data. The action waits a moment
 * after it opens (ConfirmActionButton), so the second tap of a double tap deletes nothing.
 */
export function DeleteSaveDialog({ debug, journeyJa, slot, sharedKept, offlineNote, onCancel, onConfirm }: {
  debug: boolean;
  journeyJa: string;
  slot: number;
  sharedKept: boolean;
  /** What deleting does not do to the journeys kept for 「オフラインで遊ぶ」 (offline-summary.ts), when there is something to say. */
  offlineNote?: ReactNode;
  onCancel: () => void;
  onConfirm: () => void;
}) {
  return <Modal labelledBy="delete-title" onClose={onCancel}>
    <ModalTitle id="delete-title">{debug ? "Debug用の一時データを消去しますか？" : "保存データを消去しますか？"}</ModalTitle>
    {debug ? <p>Debug用の進行とクイズと旅のことばの記録を消去して、Debugで開いた場面を最初から開き直します。通常のセーブ・クイズと旅のことばの記録・表示設定は消去しません。</p>
      : sharedKept ? <>
        <p>このブラウザに保存された{journeyJa}のセーブ{slot}の名前、旅の進行、恋愛・クイズの記録、旅の記録の写真、旅の思い出を消去します。元には戻せません。</p>
        <p className="fine-print">
          ほかのセーブの枠と、枠で共有するクイズの英語の記録・旅のことば・対訳設定・既読の記録は消去しません。文字の速さなどの表示設定、以前に退避したバックアップ、ほかの旅行編の保存データ、ほかの端末やブラウザにも影響しません。
        </p>
      </> : <>
        <p>このブラウザに保存された{journeyJa}の名前、旅の進行、恋愛・クイズの記録、旅の記録の写真、クイズの英語の記録・旅のことばと対訳設定、既読の記録、旅の思い出を消去します。元には戻せません。</p>
        <p className="fine-print">
          文字の速さなどの表示設定、以前に退避したバックアップ、ほかのサイトのデータは消去しません。ほかの旅行編の保存データ、ほかの端末やブラウザにも影響しません。
          {offlineNote}
        </p>
      </>}
    <ModalAnswers
      cancel={<button type="button" className="secondary" autoFocus onClick={onCancel}>消去せず戻る</button>}
      action={<ConfirmActionButton className="danger-button" onClick={onConfirm}>
        {debug ? "Debug用の一時データを消去する" : "保存データを消去する"}
      </ConfirmActionButton>} />
  </Modal>;
}

/** 「…へ出発」's confirmation (free time's or the night screen's 出発): what stays in this city, and the luggage that goes on. */
export function DepartureDialog({ game, cityJa, onStay, onDepart }: {
  game: GameState;
  /** The next city's name. */
  cityJa: string;
  onStay: () => void;
  onDepart: () => void;
}) {
  // A round trip (行き来できる都市, 2026-11-29): the party may come back at any time, and every item goes along.
  const roundTrip = !!getRoundTripCity(game);
  return <Modal labelledBy="departure-title" onClose={onStay}>
    <ModalTitle id="departure-title">{cityJa}へ出発</ModalTitle>
    <p>{roundTrip ? "この街へは、いつでも戻って来られます。品物は、すべて持って行けます。" : "次の街へ進みます。この街でしか使えない未使用の品物は、持って行けません。"}
      {game.travel.rentedModeIds.length > 0 &&
      `借りている${game.travel.rentedModeIds.map((modeId) => getTransportMode(game.currentCityId, modeId)?.nameJa ?? modeId).join("・")}は返します。`}</p>
    <DepartureLuggage {...departureLuggage(game, roundTrip)} />
    <ModalAnswers
      cancel={<button type="button" className="secondary" onClick={onStay}>この街に残る</button>}
      action={<button type="button" className="primary" onClick={onDepart}>出発する</button>} />
  </Modal>;
}

/**
 * 「もう一度この旅を」's confirmation (旅の思い出's screen): what starts again and what stays, with the memory it would replace
 * (`memory`, read as it opens), at the difficulty chosen here (`difficulty`). `onBegin` gets the memory's raw value (null
 * for none). Nothing starts when this browser's storage cannot be read.
 */
export function AgainDialog({ game, journeyId, memory, difficulty, onDifficulty, onCancel, onBegin }: {
  game: GameState;
  journeyId: string;
  memory: MemoryLoad;
  difficulty: Difficulty;
  onDifficulty: (difficulty: Difficulty) => void;
  onCancel: () => void;
  onBegin: (memory: string | null, difficulty: Difficulty) => void;
}) {
  return <Modal labelledBy="again-title" onClose={onCancel}>
    <ModalTitle id="again-title">もう一度この旅を</ModalTitle>
    <p>{game.playerName}と{game.heroineName}の名前で、{getJourney(journeyId)?.nameJa ?? "この旅行編"}を最初から始めます。進行・旅行予算・品物・手がかり・ふたりの関係は、最初からになります。旅の記録の写真・旅の図鑑・旅のことばは、そのまま引き継ぎます。</p>
    <p>今の旅は「旅の思い出」として残り、新しい旅の「旅の記録」から見返せます。既読の記録も、そのまま残ります。
      {memory.status === "loaded" && "前に残した旅の思い出は、今の旅に置き換わります。"}
      {memory.status === "invalid" && memory.raw !== null && "前に残した旅の思い出は今の版では読み込めないため、今の旅に置き換わります。"}</p>
    <div className="name-form">
      <DifficultyFields value={difficulty} onChange={onDifficulty} journeyId={journeyId} />
    </div>
    {memory.status === "invalid" && memory.raw === null && <p role="alert">このブラウザの保存領域を読み取れないため、始められません。ブラウザの保存設定を確認してください。</p>}
    <ModalAnswers
      cancel={<button type="button" className="secondary" autoFocus onClick={onCancel}>やめる</button>}
      action={<button type="button" className="primary" data-testid="again-confirm"
        disabled={memory.status === "invalid" && memory.raw === null}
        onClick={() => onBegin(memory.status === "empty" ? null : memory.raw, difficulty)}>最初から始める</button>} />
  </Modal>;
}
