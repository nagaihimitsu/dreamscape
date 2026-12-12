import { z } from "zod";
import { defineMiniGame } from "../contract";
import { t } from "../../i18n";
import {
  CANOPY_ART_JA, CHILD_ART_JA, CUSTOMER_ART_JA, PARASOL_CANOPY_ART, PARASOL_CHILD_ART, PARASOL_CUSTOMER_ART, PARASOL_STALL_ART, STALL_ART_JA,
} from "./art";

/**
 * `parasol_search` (a skin of `search`): Hawa Mahal's upper floor, a lattice window over the old city's street. Looking
 * down, the street is full of round umbrellas and parasols: five stalls on each pavement, three people walking with them,
 * a cow, an auto-rickshaw and a cycle-rickshaw. Three rounds, the three things the heroine later tells the vegetable
 * seller she saw (2026-11-13 playtest), each a different kind of looking (round 3, 2026-11-14: 「難しく、楽しく」):
 * compare — her old parasol (the tag's `at`: left, middle or right on the near pavement; two other old parasols and two
 * other vegetable stalls make the player look at both clues); watch — the customer arguing with her over the price, whose
 * argument comes in bursts (arms up and the ₹! burst) while three others throw an arm or both up about them, two of them
 * shouting in the same burst with no ₹ (the feints, the first before the first burst); catch, the climax — she hands a
 * tomato to the child in front of her stall, and the children run off (red balls and flowers about it), the tomato child
 * to the side street's mouth at 4.3 s (the round's own time: 「あ、行っちゃう！」, she points it out). The hints never say where. The player taps to look (a wrong one is only looked at, and the
 * round goes on), or presses 「どこ？」, or does nothing until she points it out (8 s; 4 s in the rounds after one the
 * player left to her), and the next round comes either way. Outcomes: all three found by the player with at most one
 * wrong look in all (`found`), with more (`found_slow`), or any of them pointed out by her (`pointed`). ★3 asks for no
 * wrong look and the whole look within 5.1 s (the search bot, when tuned: about 3 in 10 average players, 7 in 10
 * skilled ones, under 1 in 10 careless ones). Nothing is random (the seed only shuffles which other stall stands where
 * and who does what); the street claims nothing about the place (an ordinary street from above).
 *
 * The practice (2026-11-16: shorter and simpler than the real look, never its preview) is a look of its own (`warmup`):
 * one round, four plain umbrellas of different colours on the far pavement, the blue one to find (about a second; not
 * found within 4 s, she points it out). It teaches the tap and 「どこ？」 only: no old parasols, no customers, no
 * children, and nothing of the real look's places (its finds are all on the near side).
 *
 * Accessibility: each round's things are buttons in the tab order (the next round's first takes the focus), named by what
 * is drawn there (an umbrella's colour and the stall or walker under it; a customer's stall and what they do; what a
 * child holds), the same clues the picture gives, never by whose it is; Enter or Space looks at it; 「どこ？」 is a 56px
 * button at the bottom; the top band says the round and the looks. With less motion the walkers, children and traffic
 * stand still, and a looked-at umbrella moves aside at once instead of sliding. The outcome is read out by the host.
 */
export const parasolSearch = defineMiniGame({
  id: "parasol_search",
  engine: "search",
  titleJa: t("日傘を探す"),
  howToJa: "格子の窓から見下ろした通りで、古い日傘（似た傘がある）・値段で揉める客（言い争いは時々。₹ の印が目じるしで、腕を上げて叫ぶだけの人もいる）・トマトをもらった子ども（走って通りを出ていく）を順に押して見つける。「どこ？」で彼女に教えてもらう（約10秒）",
  // The finish word for the player's own find; her face (and a word that does not get ahead of the story's next lines: the
  // narration of what the seller did, then her thought about the window) on the result card.
  outcomes: [
    { id: "found", labelJa: t("すぐに見つけた"), noteJa: "3つとも自分で見つけ、違うものを見たのは合わせて1つまで", finishJa: t("見つけた！"),
      reaction: { kind: "cheer", linesJa: [t("ちゃんと、見えたね")] } },
    // Found all the same (★1 for the wrong looks): 「見つけた！」 finishes as a good end, not the whistle (docs/13 2.6).
    { id: "found_slow", labelJa: t("何度か見間違えて見つけた"), noteJa: "3つとも自分で見つけ、違うものを2つ以上見た", finishJa: t("見つけた！"),
      finishTone: "good", reaction: { kind: "cheer", linesJa: [t("ふう……目がまわりそう")] } },
    // Her name in the label: two women are on the scene (the heroine and the seller).
    { id: "pointed", labelJa: t("{heroine_name}と一緒に見つけた"), noteJa: "どれかで「どこ？」を押したか、8秒何もしなかったか、トマトの子が横道の入口まで行った（4.3秒。彼女が「あ、行っちゃう！」と指さす）。彼女が指さすと次へ進む（任せた次からは4秒）",
      finishJa: null, reaction: { kind: "tease" } },
  ],
  defaultAuto: "found",
  params: () => z.object({
    at: z.enum(["left", "middle", "right"]).default("middle")
      .describe("古い日傘の場所（手前の歩道の left 左・middle 真ん中・right 右。書かなければ middle）"),
    rounds: z.coerce.number().int().min(1).max(3).default(3)
      .describe("見つける物の数（1 古い日傘だけ・2 値段で揉める客まで・3 トマトをもらう子どもまで。書かなければ 3）"),
    warmup: z.enum(["yes"]).optional()
      .describe("練習用の短く簡単な遊び（yes。向かいの歩道の4つの傘から青い傘を1つ押すだけ。練習が自動で使う。物語の札には書かない）"),
  }).strict(),
  examples: [{}, { at: "left" }, { at: "right" }, { at: "left", rounds: "1" }],
  startJa: t("見下ろす"),
  hintJa: t("格子の窓から、古い日傘から順に3つ見つけて押す"),
  goalJa: t("古い日傘、値段で揉める客、トマトをもらった子どもを、順に押して見つける"),
  controls: "tap-target",
  durationSec: 10,
  // The practice: a short, simple look of its own (one round, the blue umbrella among four plain ones on the far
  // pavement), not a rehearsal of the real one: none of its look-alikes, bursts, feints or children, none of its places.
  practice: { params: { warmup: "yes" } },
  // The ★ counts the time: the host's 3・2・1 starts it for everyone alike.
  countdown: "host",
  music: "calm",
  // The result card high, over the far pavement: the find (her stall, the customer, the child, near the window) stays in view.
  resultAnchor: "top",
  timed: true,
  keysJa: t("Tab で選び、Enter・Space で見る"),
  sounds: ["clue_new", "ui_tap"],
  quietScene: false,
  art: [],
  artSlots: [
    { id: "street", kind: "backdrop", labelJa: "格子の窓から真下に見下ろす旧市街の通り（上から、向かいの店先・歩道・車道・手前の歩道。傘・屋台・人・子どもはゲームが描くので描かない。窓はおよそ 4:5 の縦長で、横長の絵は左右が切れる）" },
    // The street's things from above (2026-12-02: the parts sheets ⑥〜⑨). Each slot left empty keeps the drawn one.
    ...PARASOL_CANOPY_ART.map((kind) => ({ id: `canopy_${kind}`, kind: "sprite" as const, labelJa: `${CANOPY_ART_JA[kind]}を真上から（8本の骨の丸い傘だけ。背景は透明、正方形の絵いっぱい）` })),
    ...PARASOL_STALL_ART.map((ware) => ({ id: `stall_${ware}`, kind: "sprite" as const, labelJa: `${STALL_ART_JA[ware]}の屋台の布と品を真上から（横長、左右2つの山。背景は透明）` })),
    { id: "seller", kind: "sprite", labelJa: "ガウラを真上から、あぐらで座る（赤いサリーの端を白髪にかける。背景は透明、正方形に近い）" },
    { id: "handover", kind: "sprite", labelJa: "トマトを持って上へ伸ばすガウラの腕を真上から（手が上の端、赤いサリーの袖が下の端。背景は透明、細長い縦）" },
    { id: "vendor_man", kind: "sprite", labelJa: "あぐらで座る男の売り手を真上から（白いクルタ。背景は透明、正方形に近い）" },
    { id: "vendor_woman", kind: "sprite", labelJa: "あぐらで座る女の売り手を真上から（緑のサリー。背景は透明、正方形に近い）" },
    ...PARASOL_CUSTOMER_ART.map((name) => ({ id: `customer_${name}`, kind: "sprite" as const,
      labelJa: `${CUSTOMER_ART_JA[name]}（高い窓から見下ろした全身、頭が上。300×250 の絵に、体の真ん中を横の中央、足を下の端から4pxに置く。対の2枚は同じ置き方で、腕だけが違う。背景は透明）` })),
    ...PARASOL_CHILD_ART.map((name) => ({ id: `child_${name}`, kind: "sprite" as const,
      labelJa: `${CHILD_ART_JA[name]}（真上から見た後ろ姿、両腕を上の端へ伸ばす。180×230 の絵に、体の真ん中を横の中央、頭を下の端から4pxに置く。背景は透明）` })),
    { id: "jali", kind: "backdrop", labelJa: "窓の周りの石の格子（ジャーリー）の、並べて継ぎ目の出ない四角（六角の穴が横4つ・縦4段。穴は白く光る）" },
    { id: "arch", kind: "sprite", labelJa: "窓の上のアーチ（桃色の砂岩、下の縁が花形の連なり。開いた所は透明。およそ 3:1 で、ゲームが窓の幅に伸ばす）" },
    { id: "sill", kind: "sprite", labelJa: "窓台（桃色の砂岩の横長の板の真ん中。ゲームが窓の幅に伸ばす）" },
  ],
  load: () => import("./play"),
});
