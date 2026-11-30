import { useState } from "react";
import type { StorageLike } from "../persistence";
import { VOICE_RATE_DEFAULT, clampVoiceRate, parseVoiceRate } from "../audio/voice-rate";

/**
 * Debug mode (user decision 2026-11-08): anyone can turn it on in ゲームの設定 with the
 * password below. While it is on, this device's production build opens Debug's
 * 「場面の確認」 (`?debug`, src/main.tsx) and the game shows each choice's
 * relationship changes (src/domain/relationship-change.ts). It is this device's
 * preference, like the display settings and the remembered journey: never part
 * of a save, a backup, the English notes or Debug's own memory storage, and
 * neither 「保存データの消去」 nor 「古い保存データの整理」 touches it.
 */
import { DEBUG_MODE_KEY } from "./debug-mode-key";
export { DEBUG_MODE_KEY };

/**
 * The id of the sheet under a Debug session's bar (src/dev/DebugMode.tsx) where the game puts its Debug panels
 * (「この時点の候補」, SNS): they open over the scene from the bar's 「候補」, never pushing the scene down.
 */
export const DEBUG_PANEL_SLOT = "creator-panels";
const ON = "on";

/**
 * The password that turns Debug mode on. NOT a secret: anyone may see it (here, in
 * the built game, in the docs and the pull request), as the user decided
 * (「見られても全然構わない」). It only keeps a player from turning Debug mode on by
 * accident; it protects nothing, so it is compared as plain text (no hash).
 * 見られても構わないパスワードです。誤ってオンにしないための確認で、守るための仕組みではありません。
 */
export const DEBUG_MODE_PASSWORD = "adminmode";

/**
 * Whether `input` is the password. Lenient (user decision D2): surrounding spaces,
 * capital letters and full-width letters are accepted (NFKC, trim, lower case), as
 * phones capitalise the first letter and Japanese input often gives full-width letters.
 */
export function isDebugModePassword(input: string): boolean {
  return input.normalize("NFKC").trim().toLowerCase() === DEBUG_MODE_PASSWORD;
}

/** Whether Debug mode is on: only the stored value "on" is; nothing stored, another value or a storage that cannot be read is off. */
export function readDebugMode(storage: Pick<StorageLike, "getItem">): boolean {
  try {
    return storage.getItem(DEBUG_MODE_KEY) === ON;
  } catch {
    return false;
  }
}

type DebugModeStorage = Pick<StorageLike, "getItem" | "setItem"> & { removeItem(key: string): void };
export type DebugModeWrite = { ok: true } | { ok: false; message: string };

/**
 * Turn Debug mode on (store "on") or off (remove the key). A storage that refuses
 * leaves it as it was and says so; nothing else is written. A stored value other
 * than "on" reads as off and stays until the player turns the switch on.
 */
export function writeDebugMode(storage: DebugModeStorage, on: boolean): DebugModeWrite {
  try {
    if (on) storage.setItem(DEBUG_MODE_KEY, ON);
    else storage.removeItem(DEBUG_MODE_KEY);
    return { ok: true };
  } catch {
    return {
      ok: false,
      message: on
        ? "この端末に保存できなかったため、Debugモードをオンにできませんでした。"
        : "この端末の保存領域を変更できなかったため、Debugモードをオフにできませんでした。",
    };
  }
}

/**
 * The switch for ゲームの設定. `refresh` reads the stored value again (when the dialog
 * opens, so a change made in another tab shows; there is no live sync between tabs).
 */
export function useDebugMode(storage: DebugModeStorage) {
  const [on, setOn] = useState(() => readDebugMode(storage));
  const [message, setMessage] = useState("");
  function refresh() {
    setOn(readDebugMode(storage));
    setMessage("");
  }
  function change(next: boolean): "ok" | "failed" {
    const result = writeDebugMode(storage, next);
    if (!result.ok) {
      setMessage(result.message);
      return "failed";
    }
    setOn(next);
    setMessage("");
    return "ok";
  }
  return {
    on,
    /** A storage failure of the last change, or "". */
    message,
    refresh,
    turnOn: (password: string): "ok" | "wrong" | "failed" => isDebugModePassword(password) ? change(true) : "wrong",
    turnOff: () => change(false),
  };
}

/**
 * Debug's speed of the lines' voices (2026-11-13 user request; the rule: src/audio/voice-rate.ts): this device's Debug
 * preference beside the switch, under its own key, never part of a save, a backup, the English notes, the display
 * settings or Debug's memory storage (neither 「保存データの消去」 nor 「古い保存データの整理」 touches it). It counts only
 * while Debug mode is on (effectiveVoiceRate). 1× is stored as no key.
 */
export const DEBUG_VOICE_RATE_KEY = "dreamscape.debug-voice-rate.v1";

/** The stored speed on its scale: 1 when nothing (or no number) is stored or the storage cannot be read. */
export function readDebugVoiceRate(storage: Pick<StorageLike, "getItem">): number {
  try {
    return parseVoiceRate(storage.getItem(DEBUG_VOICE_RATE_KEY));
  } catch {
    return VOICE_RATE_DEFAULT;
  }
}

/** Stores the speed (on its scale; 1× removes the key). A storage that refuses keeps what it had and says so. */
export function writeDebugVoiceRate(storage: DebugModeStorage, rate: number): DebugModeWrite {
  const next = clampVoiceRate(rate);
  try {
    if (next === VOICE_RATE_DEFAULT) storage.removeItem(DEBUG_VOICE_RATE_KEY);
    else storage.setItem(DEBUG_VOICE_RATE_KEY, String(next));
    return { ok: true };
  } catch {
    return { ok: false, message: "この端末に保存できなかったため、この声の速さはページを開き直すと元に戻ります。" };
  }
}

/**
 * The speed for Debug's control (≡メニュー, 音と演出の見本): a change applies at once, also when the storage refuses it
 * (then `message` says it will not stay). `refresh` reads the stored value again (when ≡メニュー opens, as the switch).
 */
export function useDebugVoiceRate(storage: DebugModeStorage) {
  const [rate, setRate] = useState(() => readDebugVoiceRate(storage));
  const [message, setMessage] = useState("");
  return {
    /** The stored speed (it plays only while Debug mode is on: effectiveVoiceRate). */
    rate,
    /** A storage failure of the last change, or "". */
    message,
    refresh() {
      setRate(readDebugVoiceRate(storage));
      setMessage("");
    },
    change(next: number) {
      const result = writeDebugVoiceRate(storage, next);
      setRate(clampVoiceRate(next));
      setMessage(result.ok ? "" : result.message);
    },
  };
}

/**
 * Debug's 撮影の形 (shot mode, 2026-11-16: screenshots that should look like play had been taken with Debug's styles or code
 * changed for the time being): while it is on, the play screens leave out Debug's own marks (the relationship-change strip and the
 * scene's conditions, the locked cards, the mini-games' 「結果を選ぶ」, 「移動画面に戻る（Debug）」, 「未入手」 in 旅の図鑑, and on
 * Debug's page its bar and 「この時点の候補」), so a screenshot looks like play; turned off, they come back as they are now.
 * This device's Debug preference beside the switch, under its own key, never part of a save, a backup, the English notes,
 * the display settings or Debug's memory storage (neither 「保存データの消去」 nor 「古い保存データの整理」 touches it). It
 * counts only while Debug mode is on. Off is stored as no key.
 */
export const DEBUG_SHOT_KEY = "dreamscape.debug-shot.v1";

/** Whether 撮影の形 is stored as on: only "on" is; nothing, another value or a storage that cannot be read is off. */
export function readDebugShot(storage: Pick<StorageLike, "getItem">): boolean {
  try {
    return storage.getItem(DEBUG_SHOT_KEY) === ON;
  } catch {
    return false;
  }
}

/** Stores 撮影の形 (off removes the key). A storage that refuses keeps what it had and says so. */
export function writeDebugShot(storage: DebugModeStorage, on: boolean): DebugModeWrite {
  try {
    if (on) storage.setItem(DEBUG_SHOT_KEY, ON);
    else storage.removeItem(DEBUG_SHOT_KEY);
    return { ok: true };
  } catch {
    return { ok: false, message: "この端末に保存できなかったため、撮影の形はページを開き直すと元に戻ります。" };
  }
}

/**
 * 撮影の形 for its control (ゲームの設定's 「制作者向け」, Debug's 場面の確認): a change applies at once, also when the storage
 * refuses it (then `message` says it will not stay). `launched`: a Debug launch URL's `shot=1` (src/dev/debug-query.ts), on for
 * this page without being stored, until the control changes it. `refresh` reads the stored value again (when ≡メニュー opens,
 * as the switch).
 */
export function useDebugShot(storage: DebugModeStorage, launched = false) {
  const [fromUrl, setFromUrl] = useState(launched);
  const [on, setOn] = useState(() => launched || readDebugShot(storage));
  const [message, setMessage] = useState("");
  return {
    /** Whether it is on (it hides Debug's marks only while Debug mode is on). */
    on,
    /** A storage failure of the last change, or "". */
    message,
    refresh() {
      setOn(fromUrl || readDebugShot(storage));
      setMessage("");
    },
    change(next: boolean) {
      const result = writeDebugShot(storage, next);
      setFromUrl(false);
      setOn(next);
      setMessage(result.ok ? "" : result.message);
    },
  };
}
/** What the game's screens read of 撮影の形 (useDebugShot). */
export type DebugShot = ReturnType<typeof useDebugShot>;
