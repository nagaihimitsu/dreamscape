import type { Condition } from "../src/content/condition-schemas";
import { parseConditionText } from "../src/content/condition-text";

// A scene's in-text conditions (the unified event design, stage 2a): `cond("…")` in a scene's
// Ink reads one condition written as text (condition-text.ts, the same words as the head tags'
// `# when:`) and gives true or false; no number reaches Ink. The game binds `cond`
// (src/story/runtime.ts) and judges each text with `meets`. content:build reads the texts
// (readSceneConditions), checks them like every other condition and walks each scene's
// story with the texts set true and false (condWalk): all false, all true and each text
// alone true (representative paths, not every combination). A place file calls `cond` through the
// game's modules.ink, which declares it (a story of one scene in its own file declared it itself
// until docs/16 stage 4c-5).
// Light module (no content loading): unit tests use it directly.

/**
 * The texts of the `cond("…")` calls of a story source (comments skipped), in the order
 * written, once each. Throws for a call that does not take one literal text.
 */
export function readSceneConditions(source: string): string[] {
  const code = source.replace(/\/\*[\s\S]*?\*\//gu, (comment) => comment.replace(/[^\n]/gu, " ")).replace(/\/\/.*$/gmu, "");
  const texts: string[] = [];
  code.split("\n").forEach((line, index) => {
    for (const call of line.matchAll(/\bcond\s*\(/gu)) {
      const literal = /^\s*"([^"\\]*)"\s*\)/u.exec(line.slice(call.index + call[0].length));
      if (!literal) throw new Error(`cond takes one condition written as text in quotes, like cond("money >= 300") (line ${index + 1})`);
      if (!texts.includes(literal[1])) texts.push(literal[1]);
    }
  });
  return texts;
}

/** Each text's JSON condition; throws, naming the text, for one that is not a condition. */
export function parseSceneConditions(texts: readonly string[]): Record<string, Condition> {
  return Object.fromEntries(texts.map((text) => {
    try { return [text, parseConditionText(text)]; }
    catch (error) { throw new Error(`cond("${text}"): ${error instanceof Error ? error.message : String(error)}`, { cause: error }); }
  }));
}

/** The truth values one walk gives the texts. */
export type CondAssignment = Readonly<Record<string, boolean>>;

/**
 * The assignments a walk goes through (representative, not every combination): all false, all true
 * and each text alone true, so every text is true and false at least once.
 */
export function condWalk(texts: readonly string[]): { assignments: CondAssignment[] } {
  const all = (value: boolean) => Object.fromEntries(texts.map((text) => [text, value]));
  const alone = texts.length > 1 ? texts.map((text) => ({ ...all(false), [text]: true })) : [];
  return { assignments: texts.length ? [all(false), all(true), ...alone] : [{}] };
}
