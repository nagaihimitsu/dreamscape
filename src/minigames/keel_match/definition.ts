import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `keel_match` (a skin of `shape_drag`): the felucca's deck at Luxor at sunset. Two rubbings of the boats' keels each carry
 * half of a sign: one lies on the deck bow up, the other is in the player's hand, the other way round. A one-finger stroke
 * pulls the loose rubbing along the finger's way, and it turns its bow (the pointed end) the way it was pulled. Laid on the
 * deck's rubbing bow up, the halves make one sign (「窯」) and the play ends there. A pull that lays it on hers the wrong way
 * round is a misplacement (she says so once; the line over the button says so each time). Twelve pulls at most.
 * Outcomes: matched within five pulls with at most one misplacement (`matched`), matched otherwise (`matched_slow`: counted
 * in pulls, never in time), never matched (`her_match`: 「任せる」 or the twelve pulls used up; she slides it into place).
 * An attitude, not a skill: no practice, no ★; the story goes on from any of them. Nothing is random.
 *
 * Accessibility: 「任せる」 is 64px at the bottom (thumb reach); the arrows pull the rubbing (Shift: the diagonal clockwise
 * of it; Shift+↓ twice and ↑ lay it) and Enter and Space press 「任せる」; the status band shows the pulls left as a number;
 * the bow is a shape (the pointed end), never a colour, and the line over the button says when it lies the wrong way round
 * and when it matches (not the drawing alone); with less motion the rubbing moves without gliding. The outcome is read out
 * by the host.
 */
export const keelMatch = defineMiniGame({
  id: "keel_match",
  engine: "shape_drag",
  titleJa: "竜骨の拓本",
  howToJa: "二枚の竜骨の拓本に、字が半分ずつ写っている。手元の拓本を指で引いて、甲板の拓本に重ねる。拓本は、引いた向きに舳先（とがった方）が向く。舳先をそろえてぴったり重なると、字が一つになる。12回まで引ける。「任せる」で彼女に任せる（5〜15秒）",
  outcomes: [
    { id: "matched", labelJa: "すぐに重ねられた", noteJa: "5回以内に引いて、舳先をそろえて重ねた（向き違いで重ねたのは1回まで）", finishJa: "重なった！", finishTone: "good",
      reaction: { kind: "surprise", linesJa: ["わ、ぴったり。……一つの字になった"] } },
    { id: "matched_slow", labelJa: "何度か試して重ねた", noteJa: "重ねられたが、6回以上引いたか、向き違いで2回以上重ねた", finishJa: "重なった！", finishTone: "plain",
      reaction: { kind: "laugh", linesJa: ["ふふ、くるくる回ってたね"] } },
    { id: "her_match", labelJa: "{heroine_name}が重ねた", noteJa: "重ねないまま「任せる」を押したか、12回引き終えた。彼女が重ねた", finishJa: null,
      reaction: { kind: "tease", linesJa: ["貸して。……ほら、こっち向き"] } },
  ],
  defaultAuto: "matched",
  params: () => z.object({}).strict(),
  examples: [{}],
  startJa: "拓本を持つ",
  hintJa: "拓本を引いて、下の拓本に重ねる。引いた向きに舳先が向く",
  goalJa: "手元の拓本を引いて、舳先をそろえて甲板の拓本に重ねる",
  controls: "drag",
  durationSec: 12,
  music: "calm",
  // The rubbings fill the middle of the field; the card sits high so the sign stays in view.
  resultAnchor: "top",
  timed: false,
  keysJa: "矢印で拓本を引く（Shift で斜め）・Enter で「任せる」",
  sounds: ["ui_page"],
  quietScene: false,
  art: [],
  artSlots: [],
  load: () => import("./play"),
});
