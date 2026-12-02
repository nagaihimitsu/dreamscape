import { z } from "zod";
import { defineMiniGame } from "../contract";
import { t } from "../../i18n";

/**
 * `mehndi_hidden_name` (a skin of `search`): the Jaipur hotel's night, her palm with the mehndi drawn at Jal Mahal (since
 * 2026-12-02 in 3D with three.js, its henna after the album's photos of that night: palm3d.ts, pattern.ts). The night is
 * dim; a small lamp, its light, brings out the letters where it is held. Somewhere in the pattern there is writing that
 * pretends to be pattern (the tag's `target`: the thumb's base, the peacock feather's base, the central vine). Round 3
 * (2026-11-14) made the look a hunt: the lamp's pool is small; the real writing glints now and then; her hand is the
 * hot and cold (her fingers curl in with the lamp near the writing, and she teases 「ふふ……どうかな」 and more, or, where she
 * does not know what is there, 「ん？　そこ、何か……」; the lamp held long elsewhere, 「そこ、じっと見すぎ」; again and again,
 * a few seconds apart). Round 4 (2026-11-17, the user: 「既存のものではかんたんすぎる」): decorations that look like letters
 * lie all over the pattern (marks.ts): Fasol SP letters laid over each other, mirrored or turned, in the name's hand,
 * colour and size, read as no word; one counts as the place it belongs to (pointing at it is a wrong place: her word about
 * decorations, a dashed ring round it), and the writing is pointed at on its letters too. The player drags the lamp over
 * her palm and taps where the writing is (`found`), or holds the lamp still over it (a ring: 「離すと、ここ」) and lifts the
 * finger: what is lit is what is pointed at (2026-11-14 playtest). A place where there is none gets her word ("only a
 * petal") and the look goes on; finding the writing after one is `wrong_spot` (the story remembers it). Her words follow
 * the wrong things pointed at, places and decorations alike, each once (2026-11-17: a player cannot see which place a
 * decoration belongs to): at the second she warns (「次も外れたら、教えちゃうね」), and from the third she only hints the
 * area (a dotted ring that holds no decoration, 「このへん、かな」): the find is always the player's (2026-11-14).
 * Or the player presses 「明日にする」 (`later`). No time limit (2026-11-13): only those end the look, so the game does not
 * run on time (`timed: false`: a hidden page needs no 「続ける」; no `durationSec` on its card). The scene's own music goes
 * on (`music: "scene"`: the hotel night's waltz, a quiet romance scene). An attitude, not a
 * skill (it may stand for how the player looks at her hand): no rating and no practice (a practice would show the place).
 * The writing (`text`, docs/13 2.10): `player` the player's name in Latin letters (names.playerLatin; the user's decision
 * of 2026-11-16: no Japanese letters in the pattern), in the Fasol SP Demo hand (the user's decision of 2026-11-17; letters
 * only, writing.ts) and drawn as text, never as HTML, or, with no Latin form of it (a name in kanji whose reading was not
 * caught as it was typed), the mark of `illegible` (no letters are made up);
 * `illegible` a deliberately unreadable mark under a top line, where the story says Hindi letters (no letters are made up);
 * `farhana` the Latin letters FARHANA over a row of small unreadable marks (the story's phone number, never a number).
 *
 * Accessibility: the six places are buttons (named by the pattern there, never by what hides in it) in the tab order; a
 * focused one brings the lamp to it, Enter or Space points at what lies there (the run of decorations on it, if there is
 * one: her word is about what the lamp shows; else the place); her word at a wrong place is read out (a status by it);
 * the decorations are part of the picture (hidden from the screen reader, no buttons of their own: Tab goes by the places);
 * 「明日にする」 is a 56px button at the bottom. With less motion the lamp jumps instead of gliding, its light does not
 * flicker and nothing pulses; the writing, which cannot glint then, keeps a faint steady sheen in the lamp's light (the
 * decorations have none). The outcome is read out by the host.
 */
/**
 * How to play, one line during the play, and the start card's (`goalJa`) in the same words (2026-11-13 playtest: they said
 * it two ways). The start card adds that there are decorations that look like letters (2026-11-17 review: only Debug's
 * `howToJa` said so, and the first decoration pointed at already makes the outcome `wrong_spot`), not how to tell them
 * apart. The play's line does not repeat it: longer, it takes a second line on a phone and the palm is drawn smaller for it
 * (on a 320 × 568 phone, 210px wide for 223px), where the letters are already small.
 */
export const MEHNDI_HINT_JA = t("なぞって灯りを動かし、模様にまぎれた文字を押す");

export const mehndiHiddenName = defineMiniGame({
  id: "mehndi_hidden_name",
  engine: "search",
  titleJa: t("手のひらの模様"),
  howToJa: "暗い中で小さな灯りを動かし、手のひらの模様にまぎれた文字を探して押す（灯りを止めて輪が出たら、指を離しても、照らしている所を指せる）。模様のあちこちに、文字に似せた飾りがある（本物は時々光る。動きを減らしているときは、うっすら光ったまま。灯りが近いと彼女の指が動く）。違う所や飾りを指すと彼女が答え、2つ目で「次も外れたら、教えちゃうね」、3つ目からはだいたいの場所を教えてくれる（見つけるのは自分）。「明日にする」でやめる（時間の制限は無い）",
  // An attitude more than a skill: no finish word, flash or sound, no ★, no practice (a practice would show the place). Her
  // face on the result card only: the story goes on with her own words about what was written.
  outcomes: [
    { id: "found", labelJa: t("見つけた"), noteJa: "隠した文字の所を押した", finishJa: null, reaction: { kind: "cheer" } },
    { id: "wrong_spot", labelJa: t("違う所も指して、見つけた"), noteJa: "文字の無い模様や、文字に似せた飾りを押してから、文字を見つけた（違う所や飾りの3つ目からは彼女がだいたいの場所を教える。見つけるのはいつも遊ぶ人）。物語は過去のこととして書く",
      finishJa: null, reaction: { kind: "tease" } },
    { id: "later", labelJa: t("明日にする"), noteJa: "「明日にする」を押した", finishJa: null, reaction: { kind: "tease" } },
  ],
  defaultAuto: "found",
  params: () => z.object({
    target: z.enum(["thumb", "peacock", "vine"]).default("thumb")
      .describe("文字を隠した所（thumb 親指の付け根の蔓・peacock 孔雀の羽の付け根・vine 真ん中の蔓。書かなければ thumb）"),
    text: z.enum(["player", "illegible", "farhana"]).default("player")
      .describe("隠した文字（player 主人公の名前をローマ字で、Fasol SP の字で〈ローマ字が無ければ読めない印〉・illegible 読めない線〈ヒンディー語の文字と書かれた所。字は作らない〉・farhana FARHANA と読めない小さな印の列。書かなければ player）"),
  }).strict(),
  // The story's three uses, then the name at the other two places (Debug's room shows the name among the decorations everywhere).
  examples: [
    { target: "thumb", text: "player" }, { target: "peacock", text: "illegible" }, { target: "vine", text: "farhana" },
    { target: "peacock", text: "player" }, { target: "vine", text: "player" },
  ],
  startJa: t("手のひらを見る"),
  hintJa: MEHNDI_HINT_JA,
  goalJa: t("指でなぞって灯りを動かし、模様にまぎれた文字を見つけて押す（文字に似せた飾りもある）"),
  controls: "drag",
  // A quiet night for two: the scene's waltz goes on (docs/13 2.11).
  music: "scene",
  // The result card high, over the fingertips: the writing (in the palm and at the thumb) stays in view below it.
  resultAnchor: "top",
  timed: false,
  keysJa: t("Tab で模様を選び（灯りが来る）、Enter・Space で指す"),
  sounds: ["clue_new", "ui_tap"],
  quietScene: false,
  art: [],
  artSlots: [
    { id: "palm", kind: "sprite", labelJa: "差し出されたヒロインの右の手のひらと手首、メヘンディの模様（文字は描かない。背景は透明）" },
    { id: "lamp", kind: "sprite", labelJa: "手に持つ小さな真鍮のランプ（灯りの輪の右上に出る。背景は透明）" },
  ],
  load: () => import("./play"),
});
