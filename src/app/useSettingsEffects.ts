import { useState } from "react";
import type { usePresentationSettings } from "../components/usePresentationSettings";
import { useVoiceSettings } from "../components/useVoice";
import { useSoundEffectSettings } from "../audio/sound-effects";
import { canVibrate, useVibrationSetting } from "../audio/vibration";
import { useBgmSettings } from "../audio/bgm";
import { useAmbienceSettings } from "../audio/ambience";

type Settings = ReturnType<typeof usePresentationSettings>["value"];

/**
 * ≡メニュー's settings of the sounds, the voices and the vibration, applied to the device's players (GameApp).
 * Says which of them this browser can do at all, as known when the page starts: their settings show only where it can.
 */
export function useSettingsEffects(settings: Settings) {
  // 「台詞の声を出す」 and 「声の大きさ」 for every line's `# voice:` (useVoice.ts).
  useVoiceSettings(settings.voice, settings.voiceVolume);
  // 「効果音を出す」 and 「効果音の大きさ」 for the game's sounds and every line's `# se:` (src/audio/sound-effects.ts).
  useSoundEffectSettings(settings.se, settings.seVolume);
  // 「振動する」 (src/audio/vibration.ts): the setting only where the browser can vibrate.
  const [vibrationAvailable] = useState(() => canVibrate(typeof navigator === "undefined" ? undefined : navigator));
  useVibrationSetting(vibrationAvailable && settings.vibration);
  // 「BGMを流す」 and 「BGMの大きさ」 for the background music (src/audio/bgm.ts).
  useBgmSettings(settings.bgm, settings.bgmVolume);
  // 「環境音を流す」 for the places' ambience, at half of 「BGMの大きさ」 (src/audio/ambience.ts).
  useAmbienceSettings(settings.ambience, settings.bgmVolume);
  return { vibrationAvailable };
}
