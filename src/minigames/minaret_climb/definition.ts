import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `minaret_climb` (a skin of `rhythm_tap`): the spiral stair of the Ibn Tulun minaret. She asked to climb it herself and
 * goes up ahead; the player is a step behind and takes each step as hers lands. Her gait is the beat and it follows the
 * stair: a slow few steps, a gust at the wall (she stops and puts a hand on the stone: not to tap), a quicker stretch on the
 * outer curve, a corner where she stops again (twice), and at the top a long last step as she turns and holds out a hand.
 * A tap in a gust or at the corner is one step too many. Nothing ends the climb early: the player who slips is only a step
 * (or more) behind her, and she waits at the top.
 *
 * `in_step` (13 of the 16 steps met, at most one extra tap at a stop), `paused` (the gusts caught the player's feet: a
 * second tap at a stop, or 8 steps met), `she_waited` (fewer, or no tap at all: she is at the top first and waits). The
 * outcome changes only the few lines after it (the story's), never the well scene. No relationship effects (docs/13 4.4).
 *
 * The beat is the game's own footsteps, not the scene's music (docs/13 2.11): the lane's marks and the figures on the stair
 * show each step, so it plays the same with the sound off. Her count-in is her first two steps (the lane's crosses). A stop
 * is a hollow bar on the lane; the gust shows in white dashes across the field, a hand on the wall and the tower's shadow
 * line shivering (never colour alone). With less motion the figures do not bob, the shadow line and the dashes stand still
 * (the lane's marks and the figures' places still move).
 *
 * Accessibility: 「上る」 is 64px at the bottom (thumb reach), Space and Enter climb; the host reads out the outcome. No
 * practice: the count-in's two steps are the warm-up, and the story's attitude (the climb itself) is not a skill to rehearse.
 */
export const minaretClimb = defineMiniGame({
  id: "minaret_climb",
  engine: "rhythm_tap",
  titleJa: "らせん階段を上る",
  howToJa: "塔の外のらせん階段を、彼女が一歩ずつ上る足どりに合わせて「上る」を押す。足どりは、ゆっくり・外側で速く・角で止まる、と変わる。強い風が来て彼女が壁に手をつくとき、角で立ち止まるときは押さない。最後の大きな一歩は、彼女が振り返って手を出す拍（約15秒）",
  outcomes: [
    { id: "in_step", labelJa: "彼女の足どりに合わせて上った", noteJa: "16歩のうち13歩以上に合わせ、風や角で止まるときの余計な押しは1回まで", finishJa: "上りきった！",
      reaction: { kind: "laugh", linesJa: ["足音、そろってたね"] } },
    { id: "paused", labelJa: "風で足が止まった", noteJa: "風や角で止まるときに2回押した、または8歩以上は合わせた",
      finishJa: "おっと！", finishTone: "oops", reaction: { kind: "oops", linesJa: ["今の風、すごかったね"] } },
    { id: "she_waited", labelJa: "彼女が上で待っていた", noteJa: "合わせた歩が少ない、または一度も押さなかった（上で彼女が待つ）",
      finishJa: "上までもう少し", finishTone: "plain", reaction: { kind: "tease", linesJa: ["待ってるよ、ゆっくりでいいから"] } },
  ],
  defaultAuto: "in_step",
  params: () => z.object({}).strict(),
  examples: [{}],
  startJa: "階段に足をかける",
  hintJa: "彼女の足が着く拍に「上る」。風と角で止まるときは押さない",
  goalJa: "彼女の足どりの拍に合わせて「上る」。風が来て彼女が止まるとき、角で止まるときは押さない",
  controls: "rhythm",
  durationSec: 15,
  // Her own count-in (the first two steps in the field): no 3・2・1 over it.
  countdown: "own",
  // The footsteps are the beat: the scene's track stays, lowered (quietScene).
  music: "scene",
  timed: true,
  keysJa: "Space・Enter で上る",
  sounds: ["footstep"],
  quietScene: true,
  art: [],
  artSlots: [],
  load: () => import("./play"),
});
