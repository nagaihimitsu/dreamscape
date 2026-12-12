import { useState, type ReactNode, type RefCallback } from "react";
import { balance } from "../content";
import { inEnglish } from "../i18n";
import { Modal, ModalTitle } from "../components/Modal";
import { SettingCheck, VolumeSetting } from "../components/SettingCheck";
import type { usePresentationSettings } from "../components/usePresentationSettings";
import { difficultyOf, economyLevelLabel } from "../domain/difficulty";
import type { GameState } from "../domain/game";

import { t } from "../i18n";

/**
 * ゲームの設定's 「制作者向け」 (2026-11-14 user decision): Debug mode and its tools, folded away for players; open as
 * ゲームの設定 opens while Debug mode is on. It stays as the player leaves it while ゲームの設定 is open (turning Debug
 * mode off inside it does not fold it under the finger).
 */
function CreatorSettings({ initiallyOpen, children }: { initiallyOpen: boolean; children: ReactNode }) {
  const [open, setOpen] = useState(initiallyOpen);
  return <details className="settings-creator" open={open} onToggle={(event) => setOpen(event.currentTarget.open)}>
    <summary>{t("制作者向け")}</summary>
    {children}
  </details>;
}

/**
 * ゲームの設定 (2026-11-14 user decision; regrouped 2026-11-19 and 2026-11-20): only the player's preferences, in groups under
 * their headings, the most used first — 文字と演出, 英語 (English play only), 音と振動, 旅 — then the creator's tools, folded
 * away (open while Debug mode is on). The saved data (自動保存, 保存データの消去, 古い保存データの整理, オフラインで遊ぶ) and
 * the switch of journeys are セーブ・ロード's; the credits are 「画面の出典」's (≡メニュー) and the title's (2026-11-20 user
 * decision). The quizzes are in the game's language (docs/16 stage 4b): no English level, reading aloud or translation.
 * A note or a volume under a checkbox is indented under its label (setting-note, setting-sub). The first focus is the title
 * bar's 「× 閉じる」 (the first control). A form is in it: a tap beside it does not close it.
 */
export function SettingsDialog({ game, display, vibrationAvailable, names, creator, onClose }: {
  game: GameState;
  /** The display settings of this device (usePresentationSettings). */
  display: ReturnType<typeof usePresentationSettings>;
  /** Whether the browser can vibrate. */
  vibrationAvailable: boolean;
  /** The names' form, or null while a conversation, a quiz or a sightseeing is open (the names cannot change then). */
  names: {
    player: string; heroine: string;
    onPlayer: (name: string) => void; onHeroine: (name: string) => void;
    /** The player's field, whose typing gives the name's reading (useNameReading). */
    playerRef: RefCallback<HTMLInputElement>;
    /** Saves the names (both filled in) and closes ゲームの設定. */
    onSave: () => void;
  } | null;
  /** 「制作者向け」: absent where it has nothing to show (a Debug session with Debug mode off). */
  creator?: { open: boolean; children: ReactNode };
  onClose: () => void;
}) {
  const { value, error, update } = display;
  const locked = !!error;
  return <Modal labelledBy="settings-title" onClose={onClose} settlePresses>
    <ModalTitle id="settings-title" onClose={onClose}>{t("ゲームの設定")}</ModalTitle>
    {/* Why the display settings cannot change (another tab changed them, or the browser refuses): above every group they belong to. */}
    {error && <p role="status">{error}</p>}
    <h3>{t("文字と演出")}</h3>
    <label className="translation-setting">
      {t("文字送り")} {" "}
      <select aria-label={t("文字送り")} value={value.dialogueSpeed} disabled={locked}
        onChange={(event) => update({ dialogueSpeed: Number(event.target.value) })}>
        <option value={45}>{t("ゆっくり")}</option>
        <option value={25}>{t("ふつう")}</option>
        <option value={0}>{t("一括表示")}</option>
      </select>
    </label>
    <SettingCheck checked={value.autoAdvance} disabled={locked} onChange={(on) => update({ autoAdvance: on })}>{t("自動送りする")}</SettingCheck>
    <SettingCheck checked={value.skipUnread} disabled={locked} onChange={(on) => update({ skipUnread: on })}
      note={value.skipUnread ? undefined : t("オフの間、高速送りはまだ読んでいない台詞で止まります。")}>{t("未読の台詞も高速送りする")}</SettingCheck>
    <SettingCheck checked={value.reduceMotion} disabled={locked} onChange={(on) => update({ reduceMotion: on })}>{t("演出を短縮する")}</SettingCheck>
    {/* English play: 「日本語訳あり」 (2026-11-30 user request), a tap on a line turns it over to its Japanese (DialogueText). */}
    {inEnglish && <>
      <h3>{t("英語")}</h3>
      <SettingCheck checked={value.japaneseOnTap} disabled={locked} onChange={(on) => update({ japaneseOnTap: on })}
        note={value.japaneseOnTap && t("台詞をタップすると、窓が裏返って日本語になります。もう一度タップすると英語に戻ります。")}>{t("日本語訳あり")}</SettingCheck>
    </>}
    {/* The voices, the sound effects and the music together, each with its own volume (shown while it is on), and the
        vibration where the browser can vibrate. */}
    <h3>{vibrationAvailable ? t("音と振動") : t("音")}</h3>
    {/* English play has no voices (2026-11-29 user decision: its stories leave out `# voice:`). */}
    {!inEnglish && <SettingCheck checked={value.voice} disabled={locked} onChange={(on) => update({ voice: on })}>{t("台詞の声を出す")}</SettingCheck>}
    {!inEnglish && value.voice && <VolumeSetting label={t("声の大きさ")} value={value.voiceVolume} disabled={locked} onChange={(volume) => update({ voiceVolume: volume })} />}
    <SettingCheck checked={value.se} disabled={locked} onChange={(on) => update({ se: on })}>{t("効果音を出す")}</SettingCheck>
    {value.se && <VolumeSetting label={t("効果音の大きさ")} value={value.seVolume} disabled={locked} onChange={(volume) => update({ seVolume: volume })} />}
    <SettingCheck checked={value.bgm} disabled={locked} onChange={(on) => update({ bgm: on })}>{t("BGMを流す")}</SettingCheck>
    {value.bgm && <VolumeSetting label={t("BGMの大きさ")} value={value.bgmVolume} disabled={locked} onChange={(volume) => update({ bgmVolume: volume })} />}
    <SettingCheck checked={value.ambience} disabled={locked} onChange={(on) => update({ ambience: on })}
      note={value.ambience && t("場所の音（雨・市場・鳥の声など）を、BGMの半分の大きさで流します。")}>{t("環境音を流す")}</SettingCheck>
    {vibrationAvailable && <SettingCheck checked={value.vibration} disabled={locked} onChange={(on) => update({ vibration: on })}
      note={value.vibration && t("品物や手がかりを手に入れたときに、端末が短く震えます。")}>{t("振動する")}</SettingCheck>}
    {/* 旅: the names, and how the journey plays — how tight money is (chosen at the title, kept for the journey)
        and the mini-games played for the player (2026-11-20: from 文字と演出). */}
    <h3>{t("旅")}</h3>
    {names ? <form className="name-form" onSubmit={(event) => {
      event.preventDefault();
      if (names.player.trim() && names.heroine.trim()) names.onSave();
    }}>
      <label>
        {t("主人公の名前")}
        <input ref={names.playerRef} className="ds-field" name="playerName" value={names.player} maxLength={balance.maxNameLength} required
          onChange={(event) => names.onPlayer(event.target.value)} autoComplete="off" />
      </label>
      <label>
        {t("ヒロインの名前")}
        <input className="ds-field" name="heroineName" value={names.heroine} maxLength={balance.maxNameLength} required
          onChange={(event) => names.onHeroine(event.target.value)} autoComplete="off" />
      </label>
      <button className="secondary" disabled={!names.player.trim() || !names.heroine.trim()}>{t("名前を保存")}</button>
    </form> : <p>{t("進行中の会話やクイズ・観光を閉じると、名前を変更できます。")}</p>}
    <p className="fine-print">{t("お金のきびしさ：{level}（旅の始めに決めたもので、変えられません）", { level: economyLevelLabel(difficultyOf(game).economy).labelJa })}</p>
    <SettingCheck checked={value.miniGameAuto} disabled={locked} onChange={(on) => update({ miniGameAuto: on })}
      note={value.miniGameAuto && t("ミニゲームは押さずに自動で進み、場面ごとに決まった結果になります。")}>{t("ミニゲームをおまかせにする")}</SettingCheck>
    {creator && <CreatorSettings initiallyOpen={creator.open}>{creator.children}</CreatorSettings>}
  </Modal>;
}
