import type { DialogueExpressionCatalog } from "../src/content/dialogue-expressions";
import type { DialogueReactionCatalog } from "../src/content/dialogue-reactions";

// content:build's checks of the presentation lists that point at lines of the Ink (presentation/dialogue-expressions.json,
// presentation/dialogue-reactions.json): each entry names a static line of a story and its speaker. An entry whose story
// or line is gone, or that no walk of the story reaches with that speaker, is stale (a warning).

export type DialogueObserver = (text: string, speaker: string, explicitEmotion: boolean) => void;

/** One entry of such a list: the line's story, its text as written and its speaker. */
interface LineEntry {
  storyId: string;
  text: string;
  speaker: string;
}

/** What the walks of the stories report (observe) and what is left unreached at the end (finish). */
export interface DialogueLineValidator {
  observe(storyId: string, text: string, speaker: string): void;
  finish(): void;
}

/**
 * The checks of one list (`label`: "dialogue expression" or "dialogue reaction"): `check` throws for an entry's own values;
 * a line with `{` or `}` (not a static Ink line) throws; with `single`, so does a line written more than once in its story
 * (a frame keeps its rendered text, not where it came from).
 */
function lineEntryValidator<Entry extends LineEntry>(label: string, entries: readonly Entry[], sources: Record<string, string>,
  storyIds: readonly string[], check: (entry: Entry) => void, single = false): DialogueLineValidator {
  const capital = label[0].toUpperCase() + label.slice(1);
  const key = (storyId: string, text: string, speaker: string) => JSON.stringify([storyId, text, speaker]);
  const stale = (entry: Entry, why: string) => console.warn(`Stale ${label} (${why}): ${entry.storyId}/${entry.speaker}/${entry.text}`);
  const expected = new Set<string>();
  const seen = new Set<string>();
  for (const entry of entries) {
    check(entry);
    if (/[{}]/u.test(entry.text))
      throw new Error(`${capital} is not a static Ink line: ${entry.storyId}/${entry.text}`);
    if (!storyIds.includes(entry.storyId) || !sources[entry.storyId]) {
      stale(entry, "story no longer exists");
      continue;
    }
    // The whole source line must be static; rendered name substitutions or other Ink interpolation must not accidentally
    // match a test input.
    const matches = sources[entry.storyId].split(/\r?\n/u).filter((line) => line.trim() === entry.text).length;
    if (!matches) {
      stale(entry, "line no longer exists");
      continue;
    }
    if (single && matches > 1)
      throw new Error(`Ambiguous ${label} line: ${entry.storyId}/${entry.text}`);
    expected.add(key(entry.storyId, entry.text, entry.speaker));
  }
  return {
    observe(storyId, text, speaker) {
      const id = key(storyId, text, speaker);
      if (expected.has(id)) seen.add(id);
    },
    finish() {
      for (const entry of entries) {
        const id = key(entry.storyId, entry.text, entry.speaker);
        if (expected.has(id) && !seen.has(id)) stale(entry, "unreachable or speaker changed");
      }
    },
  };
}

/** The heroine's expressions by line: each names a known expression. */
export function createDialogueExpressionValidator(catalog: DialogueExpressionCatalog, sources: Record<string, string>,
  storyIds: readonly string[], emotionIds: readonly string[]): DialogueLineValidator {
  return lineEntryValidator("dialogue expression", catalog.entries, sources, storyIds, (entry) => {
    if (!emotionIds.includes(entry.emotion))
      throw new Error(`Unknown dialogue expression emotion: ${entry.storyId}/${entry.emotion}`);
  });
}

/** The reactions by line: each names a known character and, when it has one, a known expression; its line is written once. */
export function createDialogueReactionValidator(catalog: DialogueReactionCatalog, sources: Record<string, string>,
  storyIds: readonly string[], expressionIds: readonly string[], characterIds: readonly string[]): DialogueLineValidator {
  return lineEntryValidator("dialogue reaction", catalog.entries, sources, storyIds, (entry) => {
    if (!characterIds.includes(entry.targetCharacterId))
      throw new Error(`Unknown dialogue reaction target: ${entry.targetCharacterId}`);
    if (entry.expression && !expressionIds.includes(entry.expression))
      throw new Error(`Unknown dialogue reaction expression: ${entry.storyId}/${entry.expression}`);
  }, true);
}
