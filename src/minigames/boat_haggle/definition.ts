import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `boat_haggle` (a skin of `step_pick` with moods): the carved boat at Adly's stall in Khan el-Khalili, on the evening of the
 * arrival in Cairo (the Egypt remake, 2026-12-07). The heroine has noticed the one boat whose sail is tied with real rope,
 * and haggles for the first time in her life; the player reads the stall owner's face and gives her the cue for her line
 * (「この縄、本物ですよね」). When his eyes go to the rope knot (he knows it is real), the line lands and the tag comes down
 * EGP 600, 500, 400, 300; while he boasts of the boat or calls to the street, it bounces. At 500 he turns his back
 * (「全部売れる店だ」: a bluff), which a cue calls at once. At 300 nothing lands: the player buys. A bounced line makes him
 * stubborn (he goes no lower than 400, and the tags say so). Three bounces, 「任せる」 or a long while of nothing, and she
 * haggles by herself, shyly but firmly (`her_own_deal`). Bought at 300 without a bounce is `rope_deal`; at 400, or after a
 * bounce, `ground_deal`. An attitude, not a skill: no rating, no practice, no finish word. The story pays what it pays for
 * each outcome; the play never passes a number. His moods follow the numbers and what the player did, never the seed
 * (docs/13 2.8).
 *
 * Accessibility: 「合図する」 (64px, middle, the focus starts there), 「これで買う」 (64px, right; it works from 400 and says
 * why while it does not) and 「任せる」 (48px, left) sit at the bottom in thumb reach, Tab between them and Enter or Space
 * presses. The band shows the tag on show, never his mood; a screen reader hears his look as a live line, so the cue is not
 * only seen: as his eyes go to the knot, a dotted line runs from him to the bow and the knot gets a white ring, and his body
 * leans to the boat (each look is its own pose, never colour alone). With less motion the poses are still and the knot's
 * ring does not pulse. The host reads out the outcome.
 */
export const boatHaggle = defineMiniGame({
  id: "boat_haggle",
  engine: "step_pick",
  titleJa: "はじめての値切り",
  howToJa: "露店の主人の目が、舟の帆の綱の結び目に行った時に「合図する」と、彼女が「この縄、本物ですよね」と言って、値札が600・500・400・300と下がる。主人が舟を自慢している時や、通りの客に声をかけている時は効かない（効かないと、主人は400より下げなくなる。3回効かないと、彼女が自分で値切る）。500では「全部売れる店だ」と背を向ける（その時に合図すると見抜けて、値が下がる）。400か300で「これで買う」。払う金額は物語のとおり（10〜20秒）",
  outcomes: [
    { id: "rope_deal", labelJa: "縄の話で、三百まで下がった", noteJa: "外れた合図なしで、300まで下げて買った", finishJa: null,
      reaction: { kind: "cheer", linesJa: ["値切れた……！ わたし、初めて"] } },
    { id: "ground_deal", labelJa: "粘って、四百で買った", noteJa: "合図が1〜2回外れた（主人は400より下げなくなる）か、400で買った", finishJa: null,
      reaction: { kind: "laugh", linesJa: ["ふふ、四百でも、ちゃんと下がったね"] } },
    { id: "her_own_deal", labelJa: "{heroine_name}が自分で値切った", noteJa: "3回外れた、「任せる」を押した、または何もしなかった。彼女が照れながらも、自分で値切る", finishJa: null,
      reaction: { kind: "tease", linesJa: ["……わたし、自分で言ってみる"] } },
  ],
  defaultAuto: "rope_deal",
  params: () => z.object({}).strict(),
  examples: [{}],
  startJa: "舟を見る",
  hintJa: "主人の目が縄の結び目に行ったら「合図する」",
  goalJa: "主人の目が舟の縄の結び目に行った瞬間に「合図する」。三百まで下がったら「これで買う」",
  controls: "tap",
  durationSec: 14,
  music: "scene",
  timed: true,
  keysJa: "Tab で選び、Enter・Space で押す（最初は「合図する」）",
  sounds: ["ui_page", "ui_tap"],
  quietScene: false,
  art: [],
  artSlots: [],
  load: () => import("./play"),
});
