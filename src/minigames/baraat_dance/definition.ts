import { z } from "zod";
import { defineMiniGame } from "../contract";
import { t } from "../../i18n";

/**
 * `baraat_dance` (a skin of `rhythm_tap`): the Jaipur finale's last moment, dancing in the groom's procession. The
 * band's drum counts four (taps then are not counted), then plays dance phrases (round 3, 2026-11-14): four on the beat,
 * the 3-3-2 groove (one off the beat), a double-time burst, a break (the band stops: two rests not to tap), three at the
 * faster 108 and a stop, and the finale (the groove again, then the big 「ドン・ドン」); the player taps 「踊る」 on each
 * beat and holds still at the rests. Most beats met with few extra taps is `in_step` (a tap at a rest is an extra tap);
 * mashing (extra taps at least as many as the beats met, or many with most beats met), `stumble`; no tap at all,
 * `stood_still`; anything else, `off_beat_together` (the finale's own words: 「下手なのは、二人とも同じだから」). The
 * outcome changes only the closing lines' colour, never the ending.
 *
 * The beat is the game's own drum, not the scene's music (docs/13 2.11; quietScene lowers the music while it plays):
 * the lane's marks and the drum on the field show each beat, so it plays the same with the sound off; a rest is a
 * hollow bar on the lane, the drum silent with its stick up and the dancers frozen. A beat met rings the dancers'
 * bangles over the drum; a missed one does not. Each phrase is said a beat before it comes (「ずらして」「細かく」
 * 「止まって！」「テンポが上がる！」「ラスト！」).
 *
 * The host's flow (docs/13 2.6): practice (the finale's dance carries no relationship effects and every outcome joins the
 * same closing lines) is a warm-up of its own, never a rehearsal of the dance (2026-11-16, the user's decision; params
 * `warmup yes`, rules.ts BARAAT_WARMUP_PHRASES): the drum counts two at a calmer 80, then five even beats to tap with wider
 * windows, none of the dance's groove, burst, break, faster tempo or big ending (5.6 s, the dance's 17); it ends by itself
 * and the host's 「次は本番！」 starts the dance. Then the drum's own count-in in place of the host's 3・2・1, ★ from the
 * beats right on the drum and the rests held (rules.ts), a finish word per outcome (none for standing still; 「踊りきった！」
 * rings as a good end though it is ★1, a stumble as a mishap) and her face on the card. While the player mashes, a beat
 * met shows no success and the dancers stagger (「もつれそう」). Her reaction lines are her first breath at the end; the story's lines (Kamla's, then
 * hers) follow at once and are never repeated here.
 *
 * Accessibility: 「踊る」 is 64px at the bottom (thumb reach), Space and Enter tap; the drum stands right over the lane's
 * ring (one glance holds both); the ring lights on a beat met (brighter and thicker; white and thicker still right on the
 * beat: not colour alone) and a word says how (ぴったり, いいね; a rest held ピタッ！, tapped おっと！). The count-in's beats
 * pass on the lane as crosses, the rests as bars, the big beats as bigger marks. With less motion nobody sways or
 * freezes and the drum does not swell (its face still lights on each beat; the stick still lifts at a rest; the lane's
 * marks still move). The host reads out the outcome.
 */
export const baraatDance = defineMiniGame({
  id: "baraat_dance",
  engine: "rhythm_tap",
  titleJa: t("花婿の行列で踊る"),
  howToJa: "楽隊の太鼓が4つ数えてから、太鼓が鳴るたびに「踊る」を押す。裏拍、細かい連打、太鼓が止まる休み（押さない）、テンポが上がって最後の大きな2つ。連打すると足がもつれる（約17秒）",
  outcomes: [
    { id: "in_step", labelJa: t("拍に乗って踊れた"), noteJa: "20拍のうち18拍以上に合わせ、余計な押し（休みで押すのも）は4回まで", finishJa: t("決まった！"),
      reaction: { kind: "surprise", linesJa: [t("いつ練習したの？")] } },
    // Her face only: the story's very next line says the drum would not wait, and hers after it (二人で同じだけずれてる) closes it.
    { id: "off_beat_together", labelJa: t("ずれたまま、二人で踊った"), noteJa: "押したが、合ったのは17拍まで（連打ではない）", finishJa: t("踊りきった！"),
      finishTone: "good", reaction: { kind: "laugh" } },
    { id: "stumble", labelJa: t("足がもつれた"), noteJa: "余計な押し（1拍に2回目からの押し、休みでの押し）が8回以上で、合った拍の数以上（連打）。または、18拍以上合わせても余計な押しが5回以上",
      finishJa: t("おっとっと！"), finishTone: "oops", reaction: { kind: "oops", linesJa: [t("わっ、足、足！")] } },
    // No call: nobody danced. Her face only: the story's very next line says the feet would not move, and her serious line
    // (she pulls the player in) follows.
    { id: "stood_still", labelJa: t("立ったままだった"), noteJa: "一度も押さなかった（太鼓が数える4拍の間の押しは数えない）", finishJa: null,
      reaction: { kind: "oops" } },
  ],
  defaultAuto: "off_beat_together",
  params: () => z.object({
    warmup: z.enum(["yes"]).optional().describe("練習用の短く簡単な遊び（yes。練習が自動で使う。物語の札には書かない）"),
  }).strict(),
  examples: [{}],
  startJa: t("輪に入る"),
  hintJa: t("太鼓が4つ数えたら、印が輪に重なるたびに「踊る」。棒の印（休み）では押さない"),
  goalJa: t("太鼓が4つ数えたら、印が輪に重なる拍ごとに「踊る」。太鼓が止まる休みでは押さない。連打すると足がもつれる"),
  controls: "rhythm",
  durationSec: 17,
  // A short, simple warm-up of its own (rules.ts BARAAT_WARMUP_PHRASES), not the dance.
  practice: { params: { warmup: "yes" } },
  // The drum counts four in the field (its own count): no 3・2・1 over it.
  countdown: "own",
  // The drum is the music (its own phrases at 96, then 108): the scene's track stays, lowered (quietScene).
  music: "scene",
  timed: true,
  keysJa: t("Space・Enter で踊る"),
  sounds: ["drum_beat", "bangles_clink"],
  quietScene: true,
  art: [],
  artSlots: [
    { id: "street", kind: "backdrop", labelJa: "夜の旧市街、照明に浮かぶハワー・マハルの前の通りと行列（遠景）" },
    // The drummer's pictures: the drumhead's centre at 66% across and 55% down (the count is written there, over the lane's
    // ring); both on one canvas, feet at the bottom.
    { id: "drummer", kind: "sprite", labelJa: "楽隊の太鼓を打つ人（大きな太鼓を体の前に下げた姿、背景は透明。太鼓の面の中心が絵の左から66%・上から55%）" },
    { id: "drummer_rest", kind: "sprite", labelJa: "同じ太鼓打ちが、ばちを頭の上へ上げて待つ姿（休みの間。drummer と同じ大きさの絵）" },
    { id: "hand", kind: "sprite", labelJa: "主人公の右手を高く上げ、手のひらを手前に向けた形（袖が下。背景は透明。左手は左右を返す）" },
    { id: "kamla", kind: "sprite", labelJa: "桃色のサリーで腕を上げて踊るカムラの全身（立ち絵の画風、背景は透明）" },
    { id: "heroine", kind: "sprite", labelJa: "ぎこちなく腕を上げて踊るヒロインの全身（立ち絵の画風、背景は透明）" },
  ],
  load: () => import("./play"),
});
