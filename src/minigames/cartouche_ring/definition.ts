import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `cartouche_ring` (a skin of `shape_drag`): the papyrus stall in Cairo (2026-11-30). Shaimaa has written the heroine's name on
 * the dry sheet and hands the player her thin brush: 「輪は、自分で描くといい」. The ring is a loop of ink that starts small,
 * round and short of the name; each one-finger stroke pulls the part of the loop under the finger along the finger's way
 * (the engine's pin), so the player stretches it along the name and above and below it, and the ink lasts five strokes
 * (the band counts them down; the ink pot in the corner empties with them). The loop is read against the name's plate, a
 * fixed rectangle in the middle (so any name reads alike): closed with air round all four corners (`closed_ring`), closed
 * but the name touches its edge (`wobbly_ring`), or a corner of the plate pokes out (`open_ring`). A corner that pokes out
 * shows a cross; closed with air, the plate's frame turns solid and white, and the line over the button says so (not the
 * frame alone). An attitude, not a skill: no practice, no ★, no finish word; the story goes on from any of them
 * (Shaimaa adds a stroke when the ring is open). Nothing is random: the same strokes give the same ring.
 *
 * Accessibility: 「輪を閉じる」 is 64px at the bottom (thumb reach); the arrows stretch the ring through the centre (Shift:
 * the diagonal) and Enter and Space press 「輪を閉じる」; the status band shows the strokes left as a number; the line over the
 * button says what the ring does to the name (not the cross or the frame alone); with less motion the ink and the pot do
 * not animate. The outcome is read out by the host.
 */
export const cartoucheRing = defineMiniGame({
  id: "cartouche_ring",
  engine: "shape_drag",
  titleJa: "名前の輪",
  howToJa: "紙の真ん中にヒロインの名前が書いてある。細い筆で、名前のまわりに輪を描く。指でなぞると、輪がなぞった向きへ広がる。墨は5回分。名前が輪からはみ出すと、その角に×が出る。名前のまわりに余白ができたら「輪を閉じる」（5〜15秒）",
  outcomes: [
    { id: "closed_ring", labelJa: "名前のまわりに輪が閉じた", noteJa: "四つの角すべてが、輪の内側に余白をあけて収まった", finishJa: null,
      reaction: { kind: "cheer", linesJa: ["わたしの名前、真ん中に入ってる"] } },
    { id: "wobbly_ring", labelJa: "名前に輪がくっついて閉じた", noteJa: "輪は名前を囲んだが、どこかの角が輪の縁にくっついている（余白が足りない）", finishJa: null,
      reaction: { kind: "laugh", linesJa: ["ふふ、名前がぎゅうぎゅう"] } },
    { id: "open_ring", labelJa: "名前が輪からはみ出した", noteJa: "名前の角が、輪の外に出ている（なぞらずに閉じたときも）", finishJa: null,
      reaction: { kind: "oops", linesJa: ["あ、名前の端が外に出ちゃった"] } },
  ],
  defaultAuto: "closed_ring",
  params: () => z.object({}).strict(),
  examples: [{}],
  startJa: "筆を持つ",
  hintJa: "名前のまわりに、横へ、上へ、下へなぞって輪を広げる",
  goalJa: "細い筆で、名前のまわりに輪をなぞって広げる。名前が輪の真ん中に収まったら「輪を閉じる」",
  controls: "drag",
  durationSec: 10,
  music: "calm",
  // The paper fills the middle of the field; the card sits high so the ring stays in view.
  resultAnchor: "top",
  timed: false,
  keysJa: "矢印で輪を広げる（Shift で斜め）・Enter で「輪を閉じる」",
  sounds: ["cloth_grab"],
  quietScene: false,
  art: [],
  artSlots: [],
  load: () => import("./play"),
});
