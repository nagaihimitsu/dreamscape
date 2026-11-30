import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `galabeya_haggle` (a skin of `step_pick` with moods): the white galabeya's haggle in Luxor's cloth stall (2026-11-30). The
 * story's choice (「Seven hundred?」) has already fixed what is paid, so the play decides how the haggle goes, never the
 * price: the seller's counters come down EGP 850, 750, 700 with one landed 「七百」 each, and the player takes 700 at the
 * last. Unlike raju_haggle (read from the boy's own tells, over and over), this one is read from the heroine: she watches the
 * seller from the side and winks just before his small real sigh, the only moment a 「七百」 lands. His folding of the cloth,
 * his big stage sigh with a hand on his chest (no wink came before it), and her wink itself bounce a push; at EGP 750 he turns
 * to the shelf behind as if to check his stock, a bluff which a push calls at once (the price drops to 700). At EGP 700 every
 * push bounces: the player takes it. Three bounces and he turns away from the haggler, and so do a long while of nothing and
 * 「彼女に任せる」: she steps in and closes it with a smile (`she_closed`). Taken at 700 without a bounce is `clean_deal`, after
 * a bounce or two `ground_deal`. An attitude, not a skill: no rating, no practice, no finish word; and every outcome pays
 * what the story pays. His moods follow the numbers and what the player did, never the seed (docs/13 2.8).
 *
 * Accessibility: 「七百」と言う (64px, middle, the focus starts there), 「これで決める」 with the price on it (64px, right; its
 * name says the price; it works at EGP 700 only, and says why while it does not) and 「彼女に任せる」 (48px, left) sit at the
 * bottom in thumb reach, Tab between them and Enter or Space presses. The band shows the counter on show, never his mood; a
 * screen reader hears what is happening (his look, her wink) as a live line, so the cue is not only seen: her badge lights
 * and enlarges, she leans in, and his body and words change with each look. With less motion the poses are still (no bob, nod,
 * flinch or lean). The host reads out the outcome.
 */
export const galabeyaHaggle = defineMiniGame({
  id: "galabeya_haggle",
  engine: "step_pick",
  titleJa: "白いガラベーヤの値段",
  howToJa: "彼女が目配せした後の、主人の小さなため息に「七百」と言うと、値札が850・750・700と下がる。布をたたんでいる時や、目配せのない大げさなため息、目配せの最中に言うと効かない（3回効かないと、彼女が代わる）。750では奥の棚を見るふりをする（その時に言うと見抜けて、一気に700）。700まで下がったら「これで決める」。払う金額は物語のとおり（10〜20秒）",
  outcomes: [
    { id: "clean_deal", labelJa: "ため息に合わせて、七百まで下がった", noteJa: "効かない「七百」なしで、700まで下げて決めた", finishJa: null,
      reaction: { kind: "tease", linesJa: ["ほらね、息を吐く前に肩が下がるの"] } },
    { id: "ground_deal", labelJa: "粘って、七百まで下げた", noteJa: "効かない「七百」を1〜2回言ったが、700まで下げて決めた", finishJa: null,
      reaction: { kind: "laugh", linesJa: ["ふふ、よく粘ったね"] } },
    { id: "she_closed", labelJa: "彼女が代わって、七百で決まった", noteJa: "3回効かなかった、「彼女に任せる」を押した、何もしなかった、または700の前に決めた。彼女がにこっと笑って七百にした", finishJa: null,
      reaction: { kind: "cheer", linesJa: ["七百で、お願いします"] } },
  ],
  defaultAuto: "clean_deal",
  params: () => z.object({}).strict(),
  examples: [{}],
  startJa: "値札を見る",
  hintJa: "彼女が目配せした後の、主人の小さなため息に「七百」",
  goalJa: "彼女の目配せの後、主人が小さく息を吐いた瞬間に「七百」と言う。七百まで下がったら「これで決める」",
  controls: "tap",
  durationSec: 14,
  music: "scene",
  timed: true,
  keysJa: "Tab で選び、Enter・Space で押す（最初は「七百」と言う）",
  sounds: ["ui_page", "ui_tap", "cloth_flap"],
  quietScene: false,
  art: [],
  artSlots: [],
  load: () => import("./play"),
});
