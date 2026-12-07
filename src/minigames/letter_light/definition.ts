import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `letter_light` (a skin of `search`): the night sleeper from Cairo to Luxor. The heroine holds her grandmother's
 * tea-stained letter against the berth lamp; where the ink washed away, the pen's pressure left grooves, and they glint as
 * the swaying lamp's light passes over them. The player finds the washed patch with the grooves before she does. Two
 * rounds: 「上りと下り」 among tea rings, a blotch and a fold crease (the crease glints as one long line, never short
 * strokes); 「二つそろえて」 among the back's writing showing through (always seen, mirrored, never glinting) and others.
 * Each round has her own time: not found by then, she finds it (「あ、ここ……！」). A wrong one is only a look (she says
 * what it is). 「どこ？」 hands her the round. Outcomes: both found by the player (`both_read`), one found by her
 * (`one_read`), both found by her (`her_read`).
 *
 * Practice (shorter and simpler than the real game, never its preview): the `warmup` key, one round of four patches, the
 * grooves to find (four seconds, then she points them out); none of the real rounds' patches.
 *
 * The host's flow (docs/13 2.6): 3・2・1 (her race starts with it), the game ends at the last round's find (★: both found
 * with no wrong look within 9 s ★3, both found ★2, one ★1, none not rated), and the heroine's face and line.
 *
 * Accessibility: the patches are buttons named by number (「にじみ1」…), never which is the find (docs/13 2.13); Tab
 * chooses, Enter and Space look; 「どこ？」 is at the bottom in thumb reach; the find differs by what glints in the light
 * (short strokes, against one long line or nothing), never colour; what was read is shown as words of the screen and said
 * in a live line (「読めた：「上りと下り」」); with less motion the lamp still sways (the light is the game) but the patches
 * come and go without fading; the outcome is read out by the host.
 */
export const letterLight = defineMiniGame({
  id: "letter_light",
  engine: "search",
  titleJa: "手紙を灯りに透かす",
  howToJa: "揺れる灯りが手紙の上を通る。インクが消えたにじみのうち、灯りが通った時にペンの跡（短い線）が光るものを、彼女より先に押して見つける。折り目は一本の長い線で光り、裏から透けた字は光らない。少しすると彼女が先に見つける。「どこ？」で彼女に任せる（約15秒）",
  outcomes: [
    { id: "both_read", labelJa: "二つとも読めた", noteJa: "2つとも、彼女より先に自分でペンの跡を見つけた", finishJa: "読めた！",
      reaction: { kind: "surprise", linesJa: ["目、いいね。……ちゃんと読めた"] } },
    { id: "one_read", labelJa: "二人で読んだ", noteJa: "1つは自分で、もう1つは彼女が先に見つけた（「どこ？」を押したときも）", finishJa: "読めた！", finishTone: "good",
      reaction: { kind: "cheer", linesJa: ["二人で読んだね"] } },
    { id: "her_read", labelJa: "{heroine_name}が読んだ", noteJa: "2つとも、彼女が先に見つけた（「どこ？」を押したときも）", finishJa: "読めた！", finishTone: "good",
      reaction: { kind: "laugh", linesJa: ["ふふ、わたしの番だったね"] } },
  ],
  defaultAuto: "both_read",
  params: () => z.object({
    warmup: z.enum(["yes"]).optional()
      .describe("練習用の短く簡単な遊び（yes。4つのにじみから、ペンの跡が光るものを1つ押すだけ。練習が自動で使う。物語の札には書かない）"),
  }).strict(),
  examples: [{}],
  startJa: "手紙を透かす",
  hintJa: "灯りが通った時に、ペンの跡が光るにじみを押す",
  goalJa: "消えた字のペンの跡を、彼女より先に押して見つける",
  controls: "tap-target",
  durationSec: 15,
  practice: { params: { warmup: "yes" } },
  // Her race (each round's own time) starts with the host's 3・2・1, for everyone alike.
  countdown: "host",
  music: "calm",
  timed: true,
  keysJa: "Tab で選び、Enter・Space で見る",
  sounds: ["clue_new", "ui_tap"],
  quietScene: false,
  art: [],
  artSlots: [],
  load: () => import("./play"),
});
