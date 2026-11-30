import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `tower_lights` (a skin of `search`): the night date at the Cairo Tower. From the deck over the black river, the heroine
 * starts a game of spotting lights (her idea): she says what to look for, and whoever points at it first has found it. Three
 * rounds, each a stretch of the night city under the deck, each read another way (rules.ts): the river's boats, where the
 * small launch both drifts along and blinks (a moored boat, a ferry and a felucca only drift or stay lit, a marker light only
 * blinks); the hill's lit buildings under a haze that comes and goes, where the mosque with two minarets is plain only in the
 * clear stretches (among a one-minaret mosque, a dome hall, a tower block and a hotel); and the lines of lights (the climax),
 * where the road bridge with cars streaming both ways is the one that crosses the river with cars on it (a rail bridge with a
 * standing lit train, a bridge of lamps and no cars, a road along the river, a flyover that never crosses). Each round has her
 * own time: not found by then, she finds it (「見つけた！」), with a warning first (「あ……もしかして」). A wrong one is only a
 * look (she says what it is). 「どこ？」 hands her the round. Outcomes: all three found by the player (`all_you`), some by her
 * (`together`), all by her (`all_her`).
 *
 * Practice (shorter and simpler than the real game, never its preview): the `warmup` key, one round of four boats on the
 * river, the one that blinks to find (four seconds, then she points it out); none of the real rounds' places.
 *
 * The host's flow (docs/13 2.6): 3・2・1 (her race starts with it), the game ends at the last round's find (★: all found with
 * no wrong look within 9 s ★3, all found ★2, some ★1, none not rated), and the heroine's face and line.
 *
 * Accessibility: the things are buttons named by number (「川の灯り1」「丘の明かり1」「灯りの線1」…), never which is the find
 * (docs/13 2.13); Tab chooses, Enter and Space look; 「どこ？」 is at the bottom in thumb reach; what tells them apart is
 * drawn as well as moved (a boat's wake behind it says it drifts; a blinking lamp has a halo that goes on and off, slower
 * than a strobe; two minarets against one; cars as long dashes in two lanes against a train's square windows and a bridge's
 * round lamps), never colour alone; with less motion the boats and the streaks stand still (the wakes and the dashes still
 * tell them) and the lamps still blink; the haze still comes and goes; the outcome is read out by the host.
 */
export const towerLights = defineMiniGame({
  id: "tower_lights",
  engine: "search",
  titleJa: "夜の灯り探し",
  howToJa: "展望台から見下ろした夜の街で、彼女が言う灯り（動きながらちかちかする川の船・丘の上の塔が二本ある明かり・川をまたいで車が流れる橋）を、彼女より先に押して見つける。似た灯り（止まって光る船、塔が一本の明かり、止まった電車の橋、灯りだけの橋）がある。丘には霞が出たり引いたりする。少しすると彼女が先に見つける。「どこ？」で彼女に任せる（約15秒）",
  outcomes: [
    { id: "all_you", labelJa: "三つとも先に見つけた", noteJa: "3つとも、彼女より先に自分で見つけた", finishJa: "全部見つけた！",
      reaction: { kind: "surprise", linesJa: ["夜なのに、すごい", "わたしの番、なかった……"] } },
    { id: "together", labelJa: "{heroine_name}と分けあって見つけた", noteJa: "どれかを自分で、どれかを彼女が先に見つけた（「どこ？」を押したときも）", finishJa: "見つけた！", finishTone: "good",
      reaction: { kind: "cheer", linesJa: ["いい勝負だったね"] } },
    { id: "all_her", labelJa: "三つとも{heroine_name}が先に見つけた", noteJa: "3つとも、彼女が先に見つけた（何もしなかったか、「どこ？」を押した）", finishJa: "見つけた！", finishTone: "good",
      reaction: { kind: "laugh", linesJa: ["ふふ、全部わたし"] } },
  ],
  defaultAuto: "together",
  params: () => z.object({
    warmup: z.enum(["yes"]).optional()
      .describe("練習用の短く簡単な遊び（yes。川の4つの船から、ちかちかする灯りを1つ押すだけ。練習が自動で使う。物語の札には書かない）"),
  }).strict(),
  examples: [{}],
  startJa: "見下ろす",
  hintJa: "彼女より先に、言われた灯りを見つけて押す",
  goalJa: "川の船、丘の塔が二本の明かり、川をまたぐ橋を、彼女より先に押して見つける",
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
