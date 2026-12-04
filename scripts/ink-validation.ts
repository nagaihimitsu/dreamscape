import { Compiler, CompilerOptions, JsonFileHandler } from "inkjs/compiler/Compiler";
import { RELATIONSHIP_TONES } from "../src/domain/romance-tone";

export const commonDateEffect = /^common_date_(first|second)_(attentive|playful|honest|bold|provocative)$/;

/**
 * The one length check of a scene's Ink (decision 38): a path that reads more than this many
 * lines without reaching a choice or its end stops the build (it loops without end). Scenes
 * have no length limit by kind; the runtime's own guard (src/story/runtime.ts) is separate.
 */
export const MAX_LINES_WITHOUT_CHOICE = 1000;
/** Call with the count of lines read since the last choice (or the start); throws past the limit. */
export function checkLinesWithoutChoice(count: number): void {
  if (count > MAX_LINES_WITHOUT_CHOICE)
    throw new Error(`Story reads more than ${MAX_LINES_WITHOUT_CHOICE} lines without a choice or an end (an endless loop?)`);
}

/** The stand-in the build walks a story with for player_name_latin, the player's name in Latin letters (src/story/modules.ink). */
const LATIN_NAME_STAND_IN = "Kensho";
/**
 * The values of player_name_latin the build walks a compiled story with: the stand-in, and also "" (a name with no
 * Latin form: src/story/runtime.ts nameVariables) where the story reads the variable, so the lines written for that
 * case are walked too, as both of romance_result's results are.
 */
export function latinNameValues(compiled: string, standIn = LATIN_NAME_STAND_IN): string[] {
  return compiled.includes('{"VAR?":"player_name_latin"}') ? [standIn, ""] : [standIn];
}

/** Compile Ink; `includes` are the files an INCLUDE line may name (a place file's modules.ink). */
export function compileInk(source: string, filename = "story.ink", includes: Record<string, string> = {}): string {
  const compiler = new Compiler(
    source,
    new CompilerOptions(
      filename,
      [],
      false,
      null,
      new JsonFileHandler({ ...includes, [filename]: source }),
    ),
  );
  try {
    const compiled = compiler.Compile();
    if (compiler.errors.length) throw new Error(compiler.errors.join("\n"));
    const output = compiled.ToJson();
    if (typeof output !== "string")
      throw new Error("Ink compiler returned no JSON");
    return output;
  } catch (error) {
    throw new Error(
      `Ink compilation failed: ${filename}\n${compiler.errors.join("\n")}`,
      { cause: error },
    );
  }
}

/** Reject Ink's own randomness; player-visible reaction rolls belong to the saved game.
 * Inspect compiled instructions, not raw text: Ink removes comments and encodes
 * dialogue/string literals separately, so mentioning RANDOM in prose is safe. */
export function validateNoInkRandom(compiled: string): void {
  // `seq` is a shuffle's pick ({~a|b}), Ink's own roll as RANDOM is (2026-11-30: it passed, and a confession could
  // be decided by chance; the other sequences, {a|b}, {&a|b} and {!a|b}, follow the visits and stay allowed).
  const forbidden = new Map([["rnd", "RANDOM"], ["srnd", "SEED_RANDOM"], ["lrnd", "LIST_RANDOM"], ["seq", "{~…} (a shuffle)"]]);
  const inspect = (value: unknown): void => {
    if (Array.isArray(value)) {
      for (const item of value) {
        const command = typeof item === "string" ? forbidden.get(item) : undefined;
        if (command)
          throw new Error(`Ink randomness is forbidden in romance reactions: ${command}`);
        inspect(item);
      }
    } else if (value !== null && typeof value === "object") {
      for (const child of Object.values(value)) inspect(child);
    }
  };
  inspect(JSON.parse(compiled));
}

/** Ink may compare the derived tone, but its spelling and updates belong to TS. */
export function validateRelationshipToneSource(source: string): void {
  // Remove comments before inspecting code so explanatory examples do not
  // become requirements. Tone conditions use direct comparisons to literals.
  const code = source.replace(/\/\*[\s\S]*?\*\//g, "").replace(/\/\/.*$/gm, "");
  const variable = "relationship_tone(?:_before|_after)?";
  const valid = new Set<string>(RELATIONSHIP_TONES);
  const comparison = new RegExp(`\\b${variable}\\s*(?:==|!=)\\s*"([^"]*)"`, "g");
  const reversed = new RegExp(`"([^"]*)"\\s*(?:==|!=)\\s*\\b${variable}\\b`, "g");
  const declaration = new RegExp(`^\\s*VAR\\s+${variable}\\s*=\\s*"([^"]*)"`, "gm");
  for (const pattern of [comparison, reversed, declaration]) {
    for (const match of code.matchAll(pattern))
      if (!valid.has(match[1])) throw new Error(`Unknown relationship tone: ${match[1]}`);
  }
  if (new RegExp(`^\\s*~\\s*${variable}\\s*=`, "m").test(code))
    throw new Error("Relationship tone is derived by the game and cannot be assigned in Ink");
  // Reject Ink's alternative switch form and dynamic comparisons: their
  // labels cannot be checked against the common list by the linter above.
  for (const line of code.split("\n")) {
    if (!new RegExp(`\\b${variable}\\b`).test(line)) continue;
    if (/^\s*VAR\s+/.test(line)) {
      if (!new RegExp(`^\\s*VAR\\s+${variable}\\s*=\\s*"[^"]*"\\s*$`).test(line))
        throw new Error("Relationship tone must be declared with a quoted allowed ID");
      continue;
    }
    const stripped = line.replace(new RegExp(comparison.source, "g"), "")
      .replace(new RegExp(reversed.source, "g"), "");
    if (new RegExp(`\\b${variable}\\b`).test(stripped))
      throw new Error("Compare relationship tone to a quoted allowed ID");
  }
}
