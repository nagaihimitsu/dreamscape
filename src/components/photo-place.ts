/**
 * Where a line's print stands over the talk (PhotoShow.tsx). Over a line's choices the photo is as large as over a line
 * without them (2026-11-29 user decision: 「選択肢のない台詞と同じ大きさ」): the talk (its choices and its window) goes down
 * for it into the room its window keeps under it, as far as the print needs and that room allows. Where the print is still
 * over the talk's top then, its picture is made smaller by as much (`over`), so it never rises under the header.
 *
 * `printTop`: the print's highest top; `printHeight`: its height; `talkTop`: the talk's top where it stands without going
 * down; `roomBelow`: how far it may go down; `gap`: the room between the print and the talk. CSS px.
 */
export function printPlace({ printTop, printHeight, talkTop, roomBelow, gap }: {
  printTop: number;
  printHeight: number;
  talkTop: number;
  roomBelow: number;
  gap: number;
}): { drop: number; over: number } {
  const needed = Math.max(0, Math.ceil(printTop + printHeight + gap - talkTop));
  const drop = Math.min(needed, Math.max(0, Math.floor(roomBelow)));
  return { drop, over: needed - drop };
}
