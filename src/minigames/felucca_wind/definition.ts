import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `felucca_wind` (a skin of `cue_tap`): the Nile felucca date in Cairo. Mid-river the wind has dropped; Abbas hands the
 * player the sail's rope, the heroine has the tiller (she asked for it herself), and the player hauls the rope in with
 * one tap as the next gust, a dark patch coming across the water from the north, reaches the boat: right then, the sail
 * takes it with a bang (`caught`); a moment early, the gust hits a sail pinned tight and the boat heels (`heeled`); late,
 * the sail flogs before the haul (`flapped`); far too early (at one of the river's fake-outs) or not at all, Abbas takes
 * the rope and does it (`abbas`). A haul before the calm is over does not count.
 *
 * The river's fake-outs (rules.ts feluccaPlan): the pennant at the mast head lifts in a puff (a feint); a small pale
 * patch comes at the same pace and fades short of the boat, the heroine calling 「来た？」 as it comes (a rest: the arrival
 * its pace promised does not come); a motor boat crosses far out and its wake's white lines roll in and rock the hull (a
 * decoy, lines and not a dark patch all along). Then the real gust, whose front races ahead where the fake one faded
 * (it arrives sooner than its pace said). Taps at them are far early: Abbas takes the rope (「まだだ。貸しな」), and the
 * card's score names the fake-out (「旗のはためきで引いた」「消えた風で引いた」「波で引いた」).
 *
 * Practice (2026-11-16 user decision: shorter and simpler than the real haul, never its rehearsal): the `warmup` key, one plain patch
 * that comes straight across and arrives (rules.ts FELUCCA_WARMUP, about 2.9 s), wider windows; no pennant, no fake, no
 * boat, nothing said.
 *
 * The host's flow (docs/13 2.6): 3・2・1 (the calm is short), the play ends as the field shows the outcome (★ from the haul:
 * clean ★3, a little off ★2, far off ★1, no haul none), and the heroine's face and line: her first breath at the sail
 * (the story's lines follow at once), never what she says next. Abbas's 「ヤッラ」 is the story's, never the game's.
 *
 * Accessibility: 「綱を引く」 is 64px at the bottom (thumb reach), Space and Enter haul; no meter: a dashed white line on the
 * water by the hull marks where a patch reaches the boat and brightens as the wake or the gust is about to (the patch's
 * look says which: dark with a white rim and glints, pale and soft, or white lines; never colour alone); with less motion
 * the boat does not rock or heel, the sail does not flog and the pennant does not flutter (the patches, the boat far out
 * and the wake still move); the outcome is read out by the host.
 */
export const feluccaWind = defineMiniGame({
  id: "felucca_wind",
  engine: "cue_tap",
  titleJa: "風をつかむ",
  howToJa: "水面を右から渡ってくる風の影（暗いさざ波）が、船のそばの点線に届く瞬間に、「綱を引く」を1回押して帆に風を入れる。旗だけ揺れる・小さな影が途中で消える・ほかの船の波が来る、にはつられない。本物の風は、最後に前の端が走って早く来る（約9秒）",
  outcomes: [
    { id: "caught", labelJa: "帆が一度で風をつかんだ", noteJa: "風の影が点線に届く瞬間に引いた", finishJa: "ばん！",
      reaction: { kind: "cheer", linesJa: ["ばんって鳴った！", "今の、気持ちいい！"] } },
    { id: "heeled", labelJa: "早く引いて、船が傾いた", noteJa: "風が届く少し前に引いた（張りつめた帆に風がぶつかる）", finishJa: "ぐらっ！", finishTone: "plain",
      reaction: { kind: "surprise", linesJa: ["わっ、傾いた……！"] } },
    { id: "flapped", labelJa: "遅れて、帆がばたついた", noteJa: "風が届いた後に引いた", finishJa: "ばたばた！", finishTone: "plain",
      reaction: { kind: "laugh", linesJa: ["すごい音……！"] } },
    { id: "abbas", labelJa: "アッバースが綱を引いた", noteJa: "早すぎた（旗・消える風・波で引いたときも）か、最後まで引かなかった。アッバースが綱を取って引く", finishJa: "アッバースさん！", finishTone: "plain",
      reaction: { kind: "tease", linesJa: ["ふふ、アッバースさんの番だった"] } },
  ],
  defaultAuto: "caught",
  params: () => z.object({
    warmup: z.enum(["yes"]).optional().describe("練習用の短く簡単な遊び（yes。練習が自動で使う。物語の札には書かない）"),
  }).strict(),
  examples: [{}],
  startJa: "綱を持つ",
  hintJa: "風の影が船に届く瞬間に「綱を引く」",
  goalJa: "旗や消える風や波につられず、風の影が船のそばの点線に届いた瞬間に「綱を引く」",
  controls: "timing",
  durationSec: 9,
  practice: { params: { warmup: "yes" } },
  countdown: "host",
  music: "bright",
  // The sail and the water are the middle and the top of the field; the hands and the hull at the bottom: the card sits high.
  resultAnchor: "top",
  timed: true,
  keysJa: "Space・Enter で綱を引く",
  sounds: ["cloth_grab", "cloth_flap", "impact_thud"],
  quietScene: false,
  art: [],
  artSlots: [
    { id: "river", kind: "backdrop", labelJa: "ファルーカの上から見た、ナイルの向こう岸と空（場の上の約半分に、横長で入る。帆・旗・水面・船・人はゲームが描く）" },
  ],
  load: () => import("./play"),
});
