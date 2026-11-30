import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `balloon_spotting` (a skin of `search`): the dawn balloon date in Luxor. From the basket over the west bank, the heroine
 * starts a game of spotting (her idea): she names a place below, and whoever points at it first has found it. Three
 * rounds, each a stretch of the bank drifting under the basket (rules.ts): the two seated colossi among other pairs in the
 * fields; the queen's temple of three terraces under the cliff among other steps and blocks; the child waving both arms
 * at the balloons among people in the fields (the climax: the waves come in bursts, a farmer's hoe and a man shading his
 * eyes lift one arm between them). Each round has her own time: not found by then, she finds it (「見っけ！」), with a
 * warning first (「あ……もしかして」). A wrong one is only a look (she says what it is). 「どこ？」 hands her the round.
 * Outcomes: all three found by the player (`all_you`), some by her (`together`), all by her (`all_her`).
 *
 * Practice (shorter and simpler than the real game, never its preview): the `warmup` key, one round of four other
 * balloons below, the striped one to find (four seconds, then she points it out); none of the real rounds' places.
 *
 * The host's flow (docs/13 2.6): 3・2・1 (her race starts with it), the game ends at the last round's find (★: all found
 * with no wrong look within 7.5 s ★3, all found ★2, some ★1, none not rated), and the heroine's face and line.
 *
 * Accessibility: the things below are buttons named by number (「畑のもの1」…), never which is the find (docs/13 2.13);
 * Tab chooses, Enter and Space look; 「どこ？」 is at the bottom in thumb reach; the waving child's arms and the feints are
 * drawn (both arms crossing against one arm up), never colour alone; the practice's balloons differ by pattern; with less
 * motion the rounds change without drifting and the child's arms rise without swinging (the bursts still come and go);
 * the outcome is read out by the host.
 */
export const balloonSpotting = defineMiniGame({
  id: "balloon_spotting",
  engine: "search",
  titleJa: "気球から見つけっこ",
  howToJa: "気球のかごから見下ろした西岸で、彼女が言う物（並んで座る二つの巨像・崖の下の三段の神殿・気球に両手を振る子）を、彼女より先に押して見つける。似た物（二つ並んだ木や小屋、崖の岩の段、片手を上げる人）がある。少しすると彼女が先に見つける。「どこ？」で彼女に任せる（約15秒）",
  outcomes: [
    { id: "all_you", labelJa: "三つとも先に見つけた", noteJa: "3つとも、彼女より先に自分で見つけた", finishJa: "全部見つけた！",
      reaction: { kind: "surprise", linesJa: ["目、よすぎない？", "わたしの番、なかった……"] } },
    { id: "together", labelJa: "{heroine_name}と分けあって見つけた", noteJa: "どれかを自分で、どれかを彼女が先に見つけた（「どこ？」を押したときも）", finishJa: "見つけた！", finishTone: "good",
      reaction: { kind: "cheer", linesJa: ["いい勝負だったね"] } },
    { id: "all_her", labelJa: "三つとも{heroine_name}が先に見つけた", noteJa: "3つとも、彼女が先に見つけた（何もしなかったか、「どこ？」を押した）", finishJa: "見っけ！", finishTone: "good",
      reaction: { kind: "laugh", linesJa: ["ふふ、全部わたし"] } },
  ],
  defaultAuto: "together",
  params: () => z.object({
    warmup: z.enum(["yes"]).optional()
      .describe("練習用の短く簡単な遊び（yes。下に見える4つの気球から縞の気球を1つ押すだけ。練習が自動で使う。物語の札には書かない）"),
  }).strict(),
  examples: [{}],
  startJa: "見下ろす",
  hintJa: "彼女より先に、言われた物を見つけて押す",
  goalJa: "巨像、崖の下の神殿、手を振る子を、彼女より先に押して見つける",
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
