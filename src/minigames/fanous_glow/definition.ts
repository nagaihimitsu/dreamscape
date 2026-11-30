import { z } from "zod";
import { defineMiniGame } from "../contract";

/**
 * `fanous_glow` (a skin of `search`): the lantern stall in Khan el-Khalili. The seller has lit his lanterns, and their
 * pierced windows throw patterns on the board wall behind. The heroine asks about one (her idea: 「あの星の模様、どれから
 * 出てるの？」), and the player finds the lantern it comes from before she does. Two rounds: the wall's eight-pointed star
 * among a six-pointed star, a flower, a lattice, a crescent and dots (count the points); the wall's crescent, which opens
 * to the right, among a crescent that opens the other way and others (the direction). The seller sets the lanterns
 * swinging in turn, and the wall's pattern swings with its own lantern: a player who cannot tell the shapes watches for the
 * lantern that moves with the wall. Each round has her own time: not found by then, she finds it (「これだ！」), with a
 * warning first (「あ……もしかして」). A wrong one is only a look (she says what its window is). 「どこ？」 hands her the round.
 * Outcomes: both found by the player with at most one wrong look (`found`), both found but two or more wrong looks
 * (`found_slow`), one or both found by her (`pointed`).
 *
 * Practice (shorter and simpler than the real game, never its preview): the `warmup` key, one round of four lanterns, the
 * eight-pointed star to find (four seconds, then she points it out); none of the real rounds' lanterns.
 *
 * The host's flow (docs/13 2.6): 3・2・1 (her race starts with it), the game ends at the last round's find (★: both found
 * with no wrong look within 9 s ★3, both found ★2, one ★1, none not rated), and the heroine's face and line.
 *
 * Accessibility: the lanterns are buttons named by number (「ランタン1」…), never which is the find (docs/13 2.13); Tab
 * chooses, Enter and Space look; 「どこ？」 is at the bottom in thumb reach; the windows differ by shape (points, direction,
 * holes), never colour; the swing is a tilt of the lantern with the wall's pattern shifting together (with less motion the
 * swinging lantern and the wall's pattern stay tilted and shifted for as long as it swings); the outcome is read out by the host.
 */
export const fanousGlow = defineMiniGame({
  id: "fanous_glow",
  engine: "search",
  titleJa: "ランタンの模様",
  howToJa: "壁に映った模様（八つ角の星・向きのある三日月）と同じ窓を持つランタンを、彼女より先に押して見つける。似た窓（六つ角の星、向きが逆の三日月）がある。ランタンは順に揺れ、壁の模様は、それを映しているランタンと一緒に揺れる。少しすると彼女が先に見つける。「どこ？」で彼女に任せる（約15秒）",
  outcomes: [
    { id: "found", labelJa: "二つとも先に見つけた", noteJa: "2つとも、彼女より先に自分で見つけた（見間違いは1つまで）", finishJa: "見つけた！",
      reaction: { kind: "surprise", linesJa: ["目、いいね……！"] } },
    { id: "found_slow", labelJa: "迷いながら見つけた", noteJa: "2つとも自分で見つけたが、見間違いが2つ以上あった", finishJa: "見つけた！", finishTone: "good",
      reaction: { kind: "laugh", linesJa: ["似てるの、多かったね"] } },
    { id: "pointed", labelJa: "{heroine_name}が見つけた", noteJa: "どれかを彼女が先に見つけた（「どこ？」を押したときも）", finishJa: "これだ！", finishTone: "good",
      reaction: { kind: "cheer", linesJa: ["ふふ、こっちが先"] } },
  ],
  defaultAuto: "found",
  params: () => z.object({
    warmup: z.enum(["yes"]).optional()
      .describe("練習用の短く簡単な遊び（yes。4つのランタンから、壁の星と同じ窓を1つ押すだけ。練習が自動で使う。物語の札には書かない）"),
  }).strict(),
  examples: [{}],
  startJa: "ランタンを見る",
  hintJa: "壁に映った模様と同じ窓のランタンを、彼女より先に押す",
  goalJa: "壁の星と三日月を映しているランタンを、彼女より先に押して見つける",
  controls: "tap-target",
  durationSec: 15,
  practice: { params: { warmup: "yes" } },
  // Her race (each round's own time) starts with the host's 3・2・1, for everyone alike.
  countdown: "host",
  music: "calm",
  timed: true,
  keysJa: "Tab で選び、Enter・Space で見る",
  sounds: ["clue_new", "ui_tap"],
  quietScene: false,
  art: [],
  artSlots: [
    { id: "alley", kind: "backdrop", labelJa: "ランタンを吊るした路地の屋台まわりの、薄暗い横長の写真（場いっぱいに入り、暗いベールを重ねる。壁の模様とランタンはゲームが描く）" },
  ],
  load: () => import("./play"),
});
