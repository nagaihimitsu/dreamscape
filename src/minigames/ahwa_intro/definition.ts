import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `ahwa_intro` (a skin of `cue_tap`): the alley café in Khan el-Khalili. Karim's old radio plays the long intro of a song
 * (never named), and the three at the table (Karim, the heroine, the player) put a hand up at the moment the singer's voice
 * comes in. The radio's little screen shows the music as bars that rise with each beat; at the voice the bars have
 * gathered into one thin line. One tap puts the player's hand up: with the voice, together with Karim (`with_karim`); ahead
 * of it, before Karim (`before_karim`); after it, behind him (`after_karim`); no hand (`none`). A tap before the music's
 * first beat does not count.
 *
 * The intro's fake-outs (rules.ts ahwaPlan): the heroine's hand starts up and comes down (a feint); the music stops for a
 * beat and the bars lie flat, the beat the pattern expects not coming (a rest: the quiet looks like the place for a voice);
 * a customer at the next table lifts a fist and coughs (a decoy: a figure and a word at another table, never the radio's
 * wave). Then the music comes back in a faster phrase; Karim draws his breath (his shoulders lift: the tell, well before),
 * the bars thin, and the voice comes in as one line. Karim's hand goes up with it, the heroine's a moment after. Taps at the
 * fake-outs are far before the voice (`before_karim`), and the card's score names them (「彼女の手につられて上げた」
 * 「前奏の休みで上げた」「咳払いで上げた」).
 *
 * Practice (shorter and simpler than the real intro, never its rehearsal): the `warmup` key, a few beats at one pace and the
 * voice (about 3.6 s), wider windows; no early hand, no stop, no cough, nothing said.
 *
 * The host's flow (docs/13 2.6): 3・2・1 (the intro starts with its first beat a second after), the play ends as the field
 * shows the outcome (★ from the tap: clean ★3, a little off ★2, far off ★1, no hand none), and the heroine's face and
 * line, never what the story says next. The song itself is never sounded: the game's own soft ticks keep the beat.
 *
 * Accessibility: 「手を上げる」 is 64px at the bottom (thumb reach), Space and Enter put the hand up; no meter: the
 * radio's screen and Karim's breath are the gauge (the bars' look says what: tall bars with a beat, flat for the rest, one
 * thin line for the voice; the cough is a figure and a word, never colour alone); with less motion Karim's shoulders stay
 * lifted after his breath, the customer does not shake and the hands move without easing (the bars, the line and the hands'
 * heights still show); the outcome is read out by the host.
 */
export const ahwaIntro = defineMiniGame({
  id: "ahwa_intro",
  engine: "cue_tap",
  titleJa: "歌い出し",
  howToJa: "ラジオの画面の波が一本の細い線になって歌が入る瞬間に、「手を上げる」を1回押す。前奏の休み・彼女の手・隣の卓の咳払いにはつられない。歌の前に、カリームが息を吸う（約8秒）",
  outcomes: [
    { id: "with_karim", labelJa: "カリームと同時に手を上げた", noteJa: "歌い出しの瞬間に上げた（カリームの手と同時）", finishJa: "せーの！",
      reaction: { kind: "cheer", linesJa: ["そろった！"] } },
    { id: "before_karim", labelJa: "歌より先に手を上げた", noteJa: "歌が入る前に上げた（前奏の休み・彼女の手・咳払いにつられたときも）", finishJa: "あっ！", finishTone: "plain",
      reaction: { kind: "surprise", linesJa: ["あっ、まだ……！"] } },
    { id: "after_karim", labelJa: "カリームより遅れて手を上げた", noteJa: "歌が入った後に上げた", finishJa: "遅い！", finishTone: "plain",
      reaction: { kind: "laugh", linesJa: ["わたしも遅れた！"] } },
    { id: "none", labelJa: "手を上げなかった", noteJa: "最後まで上げなかった", finishJa: "終わり", finishTone: "plain",
      reaction: { kind: "tease", linesJa: ["見てただけ？"] } },
  ],
  defaultAuto: "with_karim",
  params: () => z.object({
    warmup: z.enum(["yes"]).optional().describe("練習用の短く簡単な遊び（yes。数拍の前奏の後に歌が入るだけ。練習が自動で使う。物語の札には書かない）"),
  }).strict(),
  examples: [{}],
  startJa: "ラジオを聴く",
  hintJa: "歌い出しの瞬間に「手を上げる」",
  goalJa: "歌い出しの瞬間に手を上げる",
  controls: "timing",
  durationSec: 8,
  practice: { params: { warmup: "yes" } },
  countdown: "host",
  music: "calm",
  timed: true,
  keysJa: "Space・Enter で手を上げる",
  sounds: ["ui_tap", "clue_new"],
  quietScene: false,
  art: [],
  artSlots: [
    { id: "lane", kind: "backdrop", labelJa: "路地のアフワの壁と通り（場の上の約7割に、横長で入る。ラジオ・卓・人はゲームが描く）" },
  ],
  load: () => import("./play"),
});
