import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `karnak_seven` (a skin of `rhythm_tap`): the Karnak sacred lake's scarab, counted in silence. She walks round the stone
 * scarab seven times (she has decided to, after the player's question), the player stands at the lake's edge and
 * counts her laps without a word, and so does she, on her fingers. Only the count is played: what she wishes is never said.
 *
 * One tap each time she passes in front of the scarab's head (a dashed ring on the ground that flashes as she passes).
 * Her laps are slow and not even (the game is watching, not keeping time): about two seconds a lap, a longer one when a
 * tour group crosses the path and she stands still for them (a rest: a tap there is a count too many), two quicker laps
 * as she passes the old men ahead, and a seventh, the longest, as she slows, shy. Another walker passes the scarab's head
 * twice (not hers: rests too), the second right before her last lap comes round. Under the ring, her fingers (seven
 * rounds that fill as she passes) and the player's (a round for each tap, the eighth and ninth heavier).
 *
 * `counted_seven` (all seven laps met and not one tap more) and `miscounted` (any other count: one too many, one too few, or
 * none). The story's lines follow at once (the heroine stops and turns round); only the line before them says whether the
 * player's count and her seventh finger agree. The result never touches the relationship (docs/13 4.4), never what she
 * wished for; only the story's `miscounted` line (she walks an eighth lap) sets the flag `eg_luxor_scarab_eight`.
 *
 * Accessibility: 「数える」 is 64px at the bottom (thumb reach), Space and Enter count; the lane's marks show her laps. The
 * rounds, the gate's flash and the figures all say it (not colour alone); with less motion the gate does not flash
 * (the figures and rounds still move). The host reads out the outcome. No practice: the story's walk is its own count.
 */
export const karnakSeven = defineMiniGame({
  id: "karnak_seven",
  engine: "rhythm_tap",
  titleJa: "七回を数える",
  howToJa: "池のほとりで、彼女がスカラベのまわりを七回歩くのを、口に出さずに数える。彼女が石のスカラベの頭の前を通るたびに「数える」を押す。ほかの人が通るとき、団体客が横切って彼女が立ち止まるときは数えない。七回目は彼女が少しゆっくりになる（約17秒）",
  outcomes: [
    { id: "counted_seven", labelJa: "七回、彼女と同じに数えた", noteJa: "彼女の七回すべてに合わせ、余計に押さなかった", finishJa: "七回！", finishTone: "good",
      reaction: { kind: "surprise" } },
    { id: "miscounted", labelJa: "数えが、彼女とずれた", noteJa: "押しすぎ（ほかの人や団体で押したのも）、数え足りない、または一度も押さなかった",
      finishJa: "あれ？", finishTone: "plain", reaction: { kind: "oops" } },
  ],
  defaultAuto: "counted_seven",
  params: () => z.object({}).strict(),
  examples: [{}],
  startJa: "数えはじめる",
  hintJa: "彼女がスカラベの頭の前を通るたびに「数える」。ほかの人や団体は数えない",
  goalJa: "彼女がスカラベの頭の前を通るたびに「数える」。ほかの人が通るとき、団体が横切るときは数えない",
  controls: "rhythm",
  durationSec: 17,
  // She starts walking in the field on her own (no 3・2・1 of the host's): a tap before her first pass is turned away.
  countdown: "own",
  // No beat to keep: the laps are long and the scene's track is the sound of the lake's edge, left as it is.
  music: "scene",
  timed: true,
  keysJa: "Space・Enter で数える",
  sounds: ["footstep", "ui_tap"],
  quietScene: false,
  art: [],
  artSlots: [
    { id: "temple", kind: "backdrop", labelJa: "聖なる池の向こう側に見えるカルナック神殿の壁と空（場の上の約4割に、横長で入る。池・スカラベ・人はゲームが描く）" },
  ],
  load: () => import("./play"),
});
