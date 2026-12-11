import type { FormEvent, ReactNode, Ref } from "react";
import { SceneView } from "../components/SceneView";
import { titleImageFile } from "../content/code-images";
import { titleBackdrop } from "../content/title-backdrop";
import type { TitleArt } from "../content/journey-catalog";
import type { Difficulty } from "../domain/difficulty-levels";
import { DifficultyFields } from "../features/journey/DifficultyFields";
import { TitleNameFields } from "../features/journey/TitleNameFields";
import type { LoadResult } from "../persistence";
import type { TitleAction } from "./save-recovery";
import { LanguageChoice } from "./LanguageChoice";
import { t } from "../i18n";

/**
 * The title screen, shown while there is no game (GameApp's): the journey's title art in the colour of the device's time
 * of day, the lead, a save that cannot be opened (`problem`: what it is, what can be done, its 保存データを消去する and,
 * when the list has something, 古い保存データの整理), the journey's choice and its offline lines (`journeyChoice`), the
 * journey's slots (`saveSlots`), the start (names, difficulty and 「操作の案内を見る」) and 出典・権利の一覧. Display only: GameApp keeps the
 * state and decides what each press does.
 */
export function TitleScreen({ art, problem, journeyChoice, saveSlots, start, autoSave, onCredits }: {
  art: { artwork?: TitleArt; tint: { period: string; color: string | null } };
  /** The save of this journey's slot that cannot be opened (its message), or null. */
  problem: {
    loaded: LoadResult; message: string;
    deletion: TitleAction; onDelete: () => void;
    /** 古い保存データの整理's way in: only while its list has something. */
    onOldData?: () => void;
  } | null;
  journeyChoice?: ReactNode;
  saveSlots?: ReactNode;
  start: {
    action: TitleAction;
    /** Started before the journey's content was in: the button says 「読み込み中…」 until it begins (GameApp). */
    waiting?: boolean;
    /** The difficulty's fold open at first (EarlyTitle left it open). */
    difficultyOpen?: boolean;
    player: string; heroine: string; onPlayer: (name: string) => void; onHeroine: (name: string) => void;
    playerRef?: Ref<HTMLInputElement>;
    difficulty: Difficulty; onDifficulty: (difficulty: Difficulty) => void; journeyId: string;
    /** 「操作の案内を見る」 (2026-11-30): the guide over the first free time (usePlayGuide). */
    guide: boolean; onGuide: (on: boolean) => void;
    onBegin: (event: FormEvent) => void;
  };
  /** 「ゲームの進行を自動保存する」 (the start's words and the problem's advice follow it). */
  autoSave: boolean;
  onCredits: () => void;
}) {
  const loaded = problem?.loaded;
  return <>
    <div className="intro-art" data-testid="title-art" data-time-of-day={art.tint.period}>
      <SceneView compact fallback={titleBackdrop.fallback} image={art.artwork ? titleImageFile(start.journeyId) : titleBackdrop.imagePath ?? undefined}
        imagePosition={art.artwork ? art.artwork.imagePosition : titleBackdrop.imagePosition}
        caption={art.artwork?.captionJa ?? titleBackdrop.captionJa} tint={art.tint.color ?? undefined} />
    </div>
    <section className="paper intro ds-glass ds-card">
      <p className="eyebrow">{t("旅のはじまり")}</p>
      <h1>
        {t("予定のない午後を、")}
        <br />
        {t("きみと。")}
      </h1>
      <p className="lead">
        {t("街の風景に立ち止まり、奇妙な人々と出会う。")}
        <br />
        {t("そのあとは、ふたりで街歩き。")}
      </p>
      {problem && (
        <div className="notice warning ds-glass ds-card" role="alert">
          <strong>{loaded?.status === "invalid" && loaded.kind === "newer"
            ? t("新しいバージョンの保存データです")
            : t("保存データを読み込めませんでした")}</strong>
          <p>{problem.message}</p>
          {loaded?.status === "invalid" && loaded.kind === "journey" ? <p>
            {t("旅行編を切り替え、元の編のデータを確認してください。")}
          </p> : loaded?.status === "invalid" && loaded.kind !== "language" && loaded.raw !== null && <p>
            {autoSave
              ? t("元のデータは残っています。バックアップを保存してから新しく始めるか、保存データの消去を選べます。")
              : t("元のデータは残っています。新しく始めた場合、手動セーブ時に元のデータをバックアップします。")}
          </p>}
          {problem.deletion !== "hidden" && <button
            className="secondary"
            type="button"
            onClick={problem.onDelete}
            disabled={problem.deletion === "disabled"}
          >
            {t("保存データを消去する")}
          </button>}
          {problem.onOldData && <button type="button" className="text-button old-data-entry"
            onClick={problem.onOldData}>{t("古い保存データの整理")}</button>}
        </div>
      )}
      {journeyChoice}
      {saveSlots}
      {start.action !== "hidden" && <form onSubmit={start.onBegin} className="name-form">
        <TitleNameFields player={start.player} heroine={start.heroine} onPlayer={start.onPlayer} onHeroine={start.onHeroine}
          playerRef={start.playerRef} />
        <DifficultyFields value={start.difficulty} onChange={start.onDifficulty} journeyId={start.journeyId} initialOpen={start.difficultyOpen} />
        <label className="play-guide-choice">
          <input type="checkbox" name="playGuide" checked={start.guide} onChange={(event) => start.onGuide(event.target.checked)} />
          {t("操作の案内を見る")}
        </label>
        <button
          className="primary"
          data-testid="title-start"
          disabled={start.action === "disabled"}
        >
          {start.waiting ? t("読み込み中…") : <>
            {problem
              ? autoSave ? t("元のデータを退避して新しく始める") : t("元のデータを残して新しく始める")
              : t("旅をはじめる")}
            <span aria-hidden="true"> →</span>
          </>}
        </button>
        {/* Said aloud too: the pressed button, now unpressable, may lose the keyboard, and its new words go unheard. */}
        <p className="sr-only" role="status">{start.waiting ? t("読み込み中…") : ""}</p>
      </form>}
      <p className="fine-print">
        {autoSave ? t("このブラウザに進行を自動保存します。") : t("進行は手動でセーブできます。")}
        <br />
        {t("名前はあとから「メニュー」の「ゲームの設定」で変更できます。")}
      </p>
      <button type="button" className="text-button credits-entry" onClick={onCredits}>{t("出典・権利の一覧")}</button>
      <LanguageChoice />
    </section>
  </>;
}
