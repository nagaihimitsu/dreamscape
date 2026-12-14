import { z } from "zod";
import { defineMiniGame } from "../contract";
import { t } from "../../i18n";

/**
 * `cloth_flap` (a skin of `cue_tap`): Agrasen ki Baoli, the pigeon's part. Hidden in a niche by the stairs, the player
 * spreads the cloth with one tap as Jasmeet, coming down, stands on the target step in front of the niche (`perfect`: she
 * stands on it through the whole window); spread before (`early`: she sees it coming) or as she steps off it and later
 * (`late`: behind her back); no tap (`frozen`). A tap before she starts down does not count. Every outcome ends in her
 * real scream in the story.
 *
 * Round 3 (rules.ts clothPlan): she knows a pigeon waits somewhere, so she comes down warily — three steady steps (the
 * count), a stop on the third (？) while a boy runs down past her and the niche (a decoy: smaller, a red cap, quicker,
 * lighter steps, no mark lights for him), a step to the fourth where she freezes instead of stepping on (…, hands at her
 * chest: the beat the count expects does not come), a foot reached toward the target step and drawn back (a feint), a step
 * back up (its mark goes out), bobbing in time, a held bob, then a leap two steps down onto the target step, off the beat.
 * A flap at any of them is early. The heroine whispers 「まだ……」 as Jasmeet freezes.
 *
 * Practice (2026-11-16 user decision: shorter and simpler than the real flap, never its rehearsal): one play with the `warmup` key, a
 * short plain walk of its own (rules.ts CLOTH_WARMUP_PLAN, about 2.6 s): already two steps down, she comes down three
 * steady steps onto the target step and one on past it, with wider windows; no stop, no boy, no freeze, no feint, no bobs,
 * no leap, and no whisper. It teaches the one tap only.
 *
 * The host's flow (docs/13 2.6): practice once (no finish word, no result card; it ends as she reacts, like the real
 * one), the host's cut-in 「次は本番！」, then the real flap by itself; no 3・2・1 (her steps are the count); the real flap ends
 * as she reacts (★ from the tap: clean ★3, a little off ★2, far off ★1, no tap none; the score names the fake-out a flap fell
 * for: 「男の子で広げた」「立ち止まりで広げた」「踏み出しかけで広げた」「はずみの途中で広げた」), the finish word a sound or a call, and the
 * heroine's face and line from beside the niche: her first breath at the prank (Jasmeet's scream and the story's lines
 * follow at once), never what she says next.
 *
 * Accessibility: 「広げる」 is 64px at the bottom (thumb reach), Space and Enter spread the cloth; in place of a meter, a
 * numbered mark for each step lights up to the one she stands on (on the stairs and under the field; the target one is larger
 * and glows, not colour alone), with a footstep sound on each (the target one a little higher; the boy's lighter); every
 * tell is drawn (her pose and its mark), never sound alone; with less motion she does not bob on her steps (her held
 * crouch still shows), the cloth spreads at once without fluttering and the pigeon shows in two places instead of flying
 * across (her steps and the marks still move); the outcome is read out by the host.
 */
export const clothFlap = defineMiniGame({
  id: "cloth_flap",
  engine: "cue_tap",
  titleJa: t("鳩の役"),
  howToJa: "階段を下りてくる人（ジャスミート）が、くぼみの前の白く光る段に立った瞬間に、「広げる」を1回押して布を広げる。警戒して、途中で立ち止まる・踏み出しかけて戻る・一段上がる・はずみをつけて二段跳ぶ。駆け下りる男の子にはつられない（約8秒）",
  outcomes: [
    { id: "perfect", labelJa: t("目の前で広げた"), noteJa: "白く光る段に立っている間に押した", finishJa: t("ばさっ！"),
      reaction: { kind: "laugh", linesJa: [t("鳩、上手すぎ！"), t("今の、完璧な鳩だった")] } },
    { id: "early", labelJa: t("早すぎた"), noteJa: "白く光る段に立つ前に押した（男の子・立ち止まり・踏み出しかけ・はずみの途中も）", finishJa: t("バレた！"), finishTone: "plain",
      reaction: { kind: "tease", linesJa: [t("ふふ、せっかちな鳩")] } },
    { id: "late", labelJa: t("遅すぎた"), noteJa: "白く光る段から足が離れてから押した", finishJa: t("後ろから！"), finishTone: "plain",
      reaction: { kind: "laugh", linesJa: [t("後ろから来る鳩、初めて見た")] } },
    { id: "frozen", labelJa: t("広げられなかった"), noteJa: "最後まで押さなかった", finishJa: t("固まった！"),
      reaction: { kind: "tease", linesJa: [t("……鳩、固まってる？")] } },
  ],
  defaultAuto: "perfect",
  params: () => z.object({
    warmup: z.enum(["yes"]).optional().describe("練習用の短く簡単な遊び（yes。練習が自動で使う。物語の札には書かない）"),
  }).strict(),
  examples: [{}],
  startJa: t("隠れる"),
  hintJa: t("白く光る段に立った瞬間に「広げる」"),
  goalJa: t("立ち止まりや後戻りにつられず、白く光る段に立った瞬間に「広げる」で驚かせる"),
  controls: "timing",
  durationSec: 8,
  practice: { params: { warmup: "yes" } },
  // Her steps are the count (the marks light one a step): no 3・2・1 before her walk (she stands at the top first).
  countdown: "own",
  finishAnchor: "top",
  music: "bright",
  timed: true,
  keysJa: t("Space・Enter で広げる"),
  sounds: ["footstep", "cloth_flap", "pigeon_flutter"],
  quietScene: false,
  art: [],
  artSlots: [
    { id: "stairs", kind: "backdrop", labelJa: "階段井戸の壁のくぼみの中から見た、左上から右下へ下りる石の階段と向かいの壁（手前にくぼみのアーチの縁）" },
    { id: "wall", kind: "backdrop", labelJa: "階段の向こうの、向かいの壁だけ（くぼみの並ぶ石積み。階段・人・布はゲームが上に描く。縦3:4、上が明るく下ほど暗い）" },
    { id: "walker", kind: "sprite", labelJa: "右へ向かって階段を下りる若い女性の横向きの全身（クルタ姿、背景は透明）" },
    { id: "cloth_spread", kind: "sprite", labelJa: "上の2つの角を持って広げた白いドゥパッター（正面から、下の縁に房。背景は透明。枠いっぱいに伸ばす）" },
    { id: "cloth_folded", kind: "sprite", labelJa: "たたんだ白いドゥパッター（両手の幅ほどの包み。背景は透明）" },
    { id: "fist", kind: "sprite", labelJa: "布の角を握る主人公の左の拳、後ろから見て（布の先が左上へ出る。袖口まで、背景は透明。右は左右を返す）" },
    { id: "pigeon_up", kind: "sprite", labelJa: "右向きに飛ぶ鳩、羽を上げた形（背景は透明）" },
    { id: "pigeon_down", kind: "sprite", labelJa: "同じ鳩の、羽を下げた形（pigeon_up と同じ大きさの絵で、くちばしの位置をそろえる）" },
    { id: "boy", kind: "sprite", labelJa: "右へ坂を駆け下りる男の子の横向きの全身（赤い帽子、青緑のTシャツ。背景は透明、足が下の端）" },
  ],
  load: () => import("./play"),
});
