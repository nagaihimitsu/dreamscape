// The parasol's picture slots (2026-12-02: the parts sheets ⑥〜⑨ of the art request), shared by the definition (the slots
// and their words) and the skin (which picture stands for which drawn thing). Each slot left empty keeps the drawn thing.

/** The umbrellas, one picture each (the skin's ParasolKind). */
export const PARASOL_CANOPY_ART = [
  "juice", "chai", "fruit", "bangles", "spices", "greens", "old", "marigold", "old_garland", "new_greens", "black", "floral", "white",
] as const;
export type ParasolCanopyArt = (typeof PARASOL_CANOPY_ART)[number];
export const CANOPY_ART_JA: Record<ParasolCanopyArt, string> = {
  juice: "赤白の縞の傘", chai: "古い日傘（チャイの屋台）", fruit: "青い傘", bangles: "黄色い傘", spices: "茶色の傘", greens: "緑の傘",
  old: "ガウラの古い日傘（繕いの布が手前）", marigold: "橙の傘", old_garland: "古い日傘（縁が裂けた、花輪の店）", new_greens: "新しい日傘（古い日傘と同じ色の新品）",
  black: "黒い傘", floral: "花柄の日傘", white: "白い傘",
};

/** The stalls' cloths and wares: the two vegetable stalls share one, as do the two garland stalls (the decoys). */
export const PARASOL_STALL_ART = ["juice", "chai", "fruit", "bangles", "spices", "greens", "vegetables", "garlands"] as const;
export type ParasolStallArt = (typeof PARASOL_STALL_ART)[number];
export const STALL_ART_JA: Record<ParasolStallArt, string> = {
  juice: "ジュース（さとうきびと搾り車）", chai: "チャイ（こんろとやかん、小さなグラス）", fruit: "果物（荷車にバナナ、ざくろとオレンジ）",
  bangles: "腕輪（ガラスの腕輪の束）", spices: "香辛料（口を折った麻袋）", greens: "野菜（カリフラワー、なすと玉ねぎ）",
  vegetables: "ガウラの野菜（大根、トマトとオクラ。新しい日傘の店も同じ）", garlands: "花輪（橙と黄のマリーゴールド）",
};

/** The customers (round 2): the four who throw their arms up have a picture with the arms down and one with them up (`_act`). */
export const PARASOL_CUSTOMER_ART = [
  "argue", "argue_act", "cheer", "cheer_act", "stretch", "stretch_act", "wave", "wave_act", "ask", "laugh", "basket",
] as const;
export type ParasolCustomerArt = (typeof PARASOL_CUSTOMER_ART)[number];
export const CUSTOMER_ART_JA: Record<ParasolCustomerArt, string> = {
  argue: "値段で揉める客、腕を下ろす（からし色のクルタの男）", argue_act: "同じ客、両腕を振り上げる",
  cheer: "喜ぶ客、腕を下ろす（橙のサリーの女）", cheer_act: "同じ客、両腕を上げる",
  stretch: "伸びをする客、腕を下ろす（紫のシャツの男）", stretch_act: "同じ客、両腕を頭の上で合わせる",
  wave: "手を振る客、腕を下ろす（空色のシャツの白髪の男）", wave_act: "同じ客、右腕を上げて振る",
  ask: "指を3本立てて聞く客（えんじのサリーの女）", laugh: "口に手を当てて笑う客（桃色のクルタの女）", basket: "野菜のかごを頭に載せた客（白いサリーの女）",
};

/** The children (round 3): the tomato child before and after the handover, and the others by what they hold. */
export const PARASOL_CHILD_ART = ["tomato_empty", "tomato", "kite", "ball", "red_ball", "flower"] as const;
export type ParasolChildArt = (typeof PARASOL_CHILD_ART)[number];
export const CHILD_ART_JA: Record<ParasolChildArt, string> = {
  tomato_empty: "トマトをもらう前の子（黄色いTシャツ、空の両手）", tomato: "同じ子、両手にトマト", kite: "凧を持つ子（水色のTシャツ）",
  ball: "青いボールを持つ子（桃色のTシャツ）", red_ball: "赤いボールを持つ子（灰色のTシャツ）", flower: "赤い花を持つ子（紫のTシャツ）",
};
