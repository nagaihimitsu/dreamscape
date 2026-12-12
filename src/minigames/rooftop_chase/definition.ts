import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `rooftop_chase` (a skin of `cue_tap`): the roofs of Khan el-Khalili at dusk (the Egypt remake, 2026-12-07). Musa, the debt
 * collector's nephew (polite, persistent), has seen the carved boat the heroine carries and comes after it; she leads across
 * the roofs and the player runs beside her. The small gaps are hopped as they come; the one jump the player makes is at
 * the last, widest gap over the lantern-lit alley, with one tap as the front foot reaches the dashed line at the edge:
 * right then, a long clean jump (`clean_escape`); a moment early or late, a scramble at the far edge with her hand
 * (`close_call`); far too early (at one of the roof's fake-outs), far too late or not at all, she spots a stair door and
 * pulls the player through it (`her_shortcut`). cue_tap has one tap a play, so the run's earlier gaps are hers to lead.
 *
 * The roof's fake-outs (rules.ts rooftopPlan): a satellite dish flashes in the low sun (a feint); a water tank stands
 * where the steady beat of the small gaps put the next one (a rest, in sight well before); a laundry line hangs across the
 * way and they duck under it (a decoy: cloth overhead, never a gap). Then Musa calls out (「お待ちください！」) and they
 * speed up: the edge comes sooner than the pace so far said. The card's score names the fake-out a jump fell for
 * (「アンテナの光で跳んだ」「小さな隙間で跳んだ」「給水タンクの前で跳んだ」「洗濯ひもで跳んだ」).
 *
 * Practice (shorter and simpler than the real jump, never its rehearsal): the `warmup` key, one plain gap at one pace
 * (rules.ts ROOFTOP_WARMUP, about 3.3 s), wider windows; no hops, no fake-outs, no Musa, nothing said.
 *
 * Accessibility: 「跳ぶ」 is 64px at the bottom (thumb reach), Space and Enter jump; no meter: the dashed white line at the
 * edge marks where the foot must be and brightens as it comes (the gap's look says it is the one: wide, the alley's lanterns
 * in it; never colour alone); with less motion the runners do not bob, teeter or slide (the roofs still scroll: they are the
 * play); the outcome is read out by the host.
 */
export const rooftopChase = defineMiniGame({
  id: "rooftop_chase",
  engine: "cue_tap",
  titleJa: "屋根の上の追いかけっこ",
  howToJa: "屋根の上を走って、ムーサから逃げる。小さな隙間は自動で跳ぶ。最後の大きな隙間（下に路地のランタン）の手前の点線に足が届く瞬間に、「跳ぶ」を1回押す。アンテナの光・給水タンク・洗濯ひもでは跳ばない。ムーサが呼ぶと、走るのが速くなる（約10秒）",
  outcomes: [
    { id: "clean_escape", labelJa: "大きな隙間を、一度で跳び越えた", noteJa: "点線に足が届く瞬間に跳んだ", finishJa: "跳んだ！",
      reaction: { kind: "cheer", linesJa: ["跳べた……！ 舟も、無事"] } },
    { id: "close_call", labelJa: "向こうの縁に、ぎりぎり届いた", noteJa: "少し早いか少し遅く跳んで、向こうの縁で彼女の手につかまった", finishJa: "ぎりぎり！", finishTone: "plain",
      reaction: { kind: "surprise", linesJa: ["わっ、危なかった……！"] } },
    { id: "her_shortcut", labelJa: "{heroine_name}が、階段の扉へ引っぱった", noteJa: "早すぎた（アンテナの光・小さな隙間・給水タンク・洗濯ひもで跳んだときも）か、遅すぎたか、跳ばなかった。彼女が屋上の階段の扉を見つけて、引っぱりこむ", finishJa: "こっち！", finishTone: "plain",
      reaction: { kind: "tease", linesJa: ["ふふ、近道、見つけちゃった"] } },
  ],
  defaultAuto: "clean_escape",
  params: () => z.object({
    warmup: z.enum(["yes"]).optional().describe("練習用の短く簡単な遊び（yes。練習が自動で使う。物語の札には書かない）"),
  }).strict(),
  examples: [{}],
  startJa: "走りだす",
  hintJa: "大きな隙間の点線に足が届く瞬間に「跳ぶ」",
  goalJa: "小さな隙間やアンテナの光・給水タンク・洗濯ひもにつられず、大きな隙間の点線に足が届いた瞬間に「跳ぶ」",
  controls: "timing",
  durationSec: 10,
  practice: { params: { warmup: "yes" } },
  countdown: "host",
  music: "bright",
  timed: true,
  keysJa: "Space・Enter で跳ぶ",
  sounds: ["footstep", "cloth_flap", "impact_thud", "door_open"],
  quietScene: false,
  art: [],
  artSlots: [],
  load: () => import("./play"),
});
