import { createContext } from "react";

/**
 * 「日本語訳あり」 (2026-11-30 user request; ゲームの設定, English play only): whether a tap on a line said in English turns
 * the dialogue window over to its Japanese (DialogueText). GameApp gives it to the scenes.
 */
export const JapaneseTapContext = createContext(false);
