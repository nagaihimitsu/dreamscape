import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `train_knock` (a skin of `rhythm_tap`): the knock through the wall of the sleeper. One room each, one thin wall between
 * them; she said she would knock before sleeping (two knocks mean goodnight) and knocks, and the player knocks back the
 * same. The one game of the three that is call and answer: she knocks (a ring spreads out of the wall at her spot), then,
 * one bar of the track's joints later (four ticks, 2.4 s), the player knocks the same knocks at the same distances.
 * Four exchanges: two knocks; one, then a quick three; a syncopated three; and the two of 「おやすみ」, the last one big.
 * The attendant, Samir (who knocked twice at dinner and said three means a hurry), knocks three times at the door in the
 * second exchange, between her call and the answer: from the door, with the door shaking and three notches lighting on it
 * (rests: a tap there is an answer to the wrong knock).
 *
 * `answered` (9 of the 11 knocks met, none of Samir's answered, at most two taps on nothing), `mixed_up` (anything else
 * that was tried: out of step, or Samir answered), `silent` (no knock at all). The story's lines follow at once (the two
 * light sounds from the other side of the wall); only a line before them changes. The result never touches the
 * relationship (docs/13 4.4).
 *
 * The beat is the game's own knocks and the track's joint ticking every 0.6 s (a bar on the bottom pulsing), not the
 * scene's music (docs/13 2.11): the rings, the door and the two small figures that show whose turn it is carry it, so it
 * plays the same with the sound off. A tap before her first answer is turned away (she is still calling); a tap in her
 * later calls counts as a tap on nothing. With less motion the door does not shake, the lights stand still and the joint
 * does not pulse (the rings and the notches still show every knock).
 *
 * Accessibility: 「ノックする」 is 64px at the bottom (thumb reach), Space and Enter knock; the host reads out the outcome. No
 * practice: the first exchange (two knocks, nothing before it counted) is the warm-up, and the call and answer is the point, not a
 * skill to rehearse alone.
 */
export const trainKnock = defineMiniGame({
  id: "train_knock",
  engine: "rhythm_tap",
  titleJa: "壁ごしのノック",
  howToJa: "壁の向こうの彼女のノックを聞いて、線路の継ぎ目が4つ数えたあとに、同じ数、同じ間でノックを返す。四回のやりとりで、二回、一回と素早い三回、ずらした三回、最後のおやすみの二回。扉の方から来るサミールの3回のノックには返さない（約18秒）",
  outcomes: [
    { id: "answered", labelJa: "彼女のノックを、同じに返した", noteJa: "11回のうち9回以上に合わせ、サミールのノックには返さず、何もない所で押したのは2回まで", finishJa: "おやすみ！", finishTone: "good",
      reaction: { kind: "laugh" } },
    { id: "mixed_up", labelJa: "ノックが、ずれた", noteJa: "押したが、ずれた・多すぎた、またはサミールのノックに返した", finishJa: "あれ？", finishTone: "plain",
      reaction: { kind: "oops" } },
    { id: "silent", labelJa: "返さなかった", noteJa: "一度も押さなかった（壁の向こうが静かになる）", finishJa: null,
      reaction: { kind: "tease" } },
  ],
  defaultAuto: "answered",
  params: () => z.object({}).strict(),
  examples: [{}],
  startJa: "壁に耳をあてる",
  hintJa: "彼女のノックを聞いて、継ぎ目が4つ数えたあとに同じ間で「ノックする」。扉のノックには返さない",
  goalJa: "彼女の壁のノックを聞いて、次の小節で同じ数、同じ間で「ノックする」。扉の方から来るサミールのノックには返さない",
  controls: "rhythm",
  durationSec: 18,
  // Her first knock comes in the field on its own (no 3・2・1 of the host's): taps before her first answer are turned away.
  countdown: "own",
  // The track's joints are the beat (the night train's ambience stays, lowered: quietScene).
  music: "scene",
  timed: true,
  keysJa: "Space・Enter でノックする",
  sounds: ["door_knock"],
  quietScene: true,
  art: [],
  artSlots: [],
  load: () => import("./play"),
});
