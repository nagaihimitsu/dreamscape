import { Story } from "inkjs";
import { SimpleJson } from "inkjs/engine/SimpleJson";

/**
 * A story from its compiled JSON, the text read once (Ink's own reader, as the game's src/story/runtime.ts): the checks
 * build a story for every path they follow, and reading the text again each time was about 4 s of a content build
 * (2026-11-30). Ink builds its runtime from the object without changing it. The texts read last are kept (a test builds
 * its own stories, so the list does not grow with them).
 */
const read = new Map<string, Record<string, unknown>>();
const KEPT = 64;
export function storyFrom(compiled: string): Story {
  let json = read.get(compiled);
  if (!json) {
    json = SimpleJson.TextToDictionary(compiled);
    read.set(compiled, json);
    if (read.size > KEPT) read.delete(read.keys().next().value!);
  }
  return new Story(json);
}
