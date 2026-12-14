// The notices under the header (notice-store.ts): the session's word goes by itself after its time (a new one starts it
// again), the clue words wait in their order and are dropped only from the head, a load empties the words, and one
// notice shows at a time in the order the session's word, the clue's word, 「…を手に入れました」.
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { createNoticeStore, noticeHolds, SESSION_TOAST_MS } from "./notice-store";

beforeEach(() => { vi.useFakeTimers(); });
afterEach(() => { vi.useRealTimers(); });

describe("the session's word", () => {
  it("shows at once, tells the listeners and goes by itself after SESSION_TOAST_MS", () => {
    const store = createNoticeStore();
    const stop = store.run();
    const listener = vi.fn();
    store.subscribe(listener);
    store.showToast("現在の場面を保存しました。");
    expect(store.getSnapshot().toast?.text).toBe("現在の場面を保存しました。");
    expect(listener).toHaveBeenCalledTimes(1);
    vi.advanceTimersByTime(SESSION_TOAST_MS - 1);
    expect(store.getSnapshot().toast).not.toBeNull();
    vi.advanceTimersByTime(1);
    expect(store.getSnapshot().toast).toBeNull();
    expect(listener).toHaveBeenCalledTimes(2);
    stop();
  });

  it("a new word takes the place of the last with a new key, and its time starts again", () => {
    const store = createNoticeStore();
    store.run();
    store.showToast("保存しました。");
    const first = store.getSnapshot().toast!;
    vi.advanceTimersByTime(SESSION_TOAST_MS - 100);
    store.showToast("保存しました。");
    const second = store.getSnapshot().toast!;
    expect(second.text).toBe(first.text);
    expect(second.key).not.toBe(first.key);
    vi.advanceTimersByTime(SESSION_TOAST_MS - 1);
    expect(store.getSnapshot().toast).toBe(second);
    vi.advanceTimersByTime(1);
    expect(store.getSnapshot().toast).toBeNull();
  });

  it("stopping (the game screen gone) leaves no timer; running again gives a word still there its full time", () => {
    const store = createNoticeStore();
    const stop = store.run();
    store.showToast("保存しました。");
    stop();
    expect(vi.getTimerCount()).toBe(0);
    vi.advanceTimersByTime(SESSION_TOAST_MS * 2);
    expect(store.getSnapshot().toast).not.toBeNull();
    store.run();
    vi.advanceTimersByTime(SESSION_TOAST_MS);
    expect(store.getSnapshot().toast).toBeNull();
  });
});

describe("the clue words", () => {
  it("wait in their order, and only the head is dropped", () => {
    const store = createNoticeStore();
    store.pushClueWord("一つ目");
    store.pushClueWord("二つ目");
    const [first, second] = store.getSnapshot().clueWords;
    expect([first.text, second.text]).toEqual(["一つ目", "二つ目"]);
    store.dropClueWord(second.key);
    expect(store.getSnapshot().clueWords).toEqual([first, second]);
    store.dropClueWord(first.key);
    expect(store.getSnapshot().clueWords).toEqual([second]);
    store.dropClueWord(first.key);
    expect(store.getSnapshot().clueWords).toEqual([second]);
  });

  it("a load empties them and leaves the session's word and the save's ribbon", () => {
    const store = createNoticeStore();
    store.run();
    store.pushClueWord("一つ目");
    store.markSaved();
    store.showToast("保存した場面から再開しました。");
    store.clearClueWords();
    const now = store.getSnapshot();
    expect(now.clueWords).toEqual([]);
    expect(now.toast?.text).toBe("保存した場面から再開しました。");
    expect(now.saveMark).toBe(1);
  });

  it("changes nothing (and tells no one) when there is nothing to drop or clear", () => {
    const store = createNoticeStore();
    const listener = vi.fn();
    store.subscribe(listener);
    const before = store.getSnapshot();
    store.clearClueWords();
    store.dropClueWord(1);
    expect(store.getSnapshot()).toBe(before);
    expect(listener).not.toHaveBeenCalled();
  });
});

describe("the save's ribbon", () => {
  it("counts each save", () => {
    const store = createNoticeStore();
    store.markSaved();
    store.markSaved();
    expect(store.getSnapshot().saveMark).toBe(2);
  });
});

describe("one notice at a time (noticeHolds)", () => {
  it("the session's word holds the clue's word and the item notices", () => {
    const store = createNoticeStore();
    store.run();
    store.pushClueWord("手がかり");
    store.showToast("保存しました。");
    expect(noticeHolds(store.getSnapshot(), false)).toMatchObject({ clueHeld: true, itemHeld: true });
    vi.advanceTimersByTime(SESSION_TOAST_MS);
    // The word has gone: the clue's word shows, and still holds the item notices behind it.
    const holds = noticeHolds(store.getSnapshot(), false);
    expect(holds.clueWord?.text).toBe("手がかり");
    expect(holds).toMatchObject({ clueHeld: false, itemHeld: true });
    store.dropClueWord(holds.clueWord!.key);
    expect(noticeHolds(store.getSnapshot(), false)).toEqual({ clueWord: null, clueHeld: false, itemHeld: false });
  });

  it("a clue word held by something else (a photo card, a quiet line) still holds the item notices", () => {
    const store = createNoticeStore();
    store.pushClueWord("手がかり");
    expect(noticeHolds(store.getSnapshot(), true)).toMatchObject({ clueHeld: true, itemHeld: true });
    expect(noticeHolds(createNoticeStore().getSnapshot(), true)).toEqual({ clueWord: null, clueHeld: true, itemHeld: true });
  });
});
