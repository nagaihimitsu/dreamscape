import { compileInk } from "../../scripts/ink-validation";
import { stories } from "../../src/content";
import { registerKnotFiles } from "../../src/content/story-address";

/**
 * A test's own story, written whole (its lines from the top), as the game starts a scene (docs/16 stage 4c-3): the knot
 * `knot` of its own file `encounters/<knot>`, the file's top diverting to it. It is compiled into the game's stories and
 * its knot registered; the scene's address is `knot`. Returns the file's story ID (to delete it from `stories` after).
 */
export function putKnotStory(knot: string, source: string): string {
  const lines = source.split("\n");
  const body = lines.findIndex((line) => {
    const text = line.trim();
    return text !== "" && !text.startsWith("//") && !/^(?:VAR|CONST|EXTERNAL|INCLUDE)\s/u.test(text);
  });
  lines.splice(body < 0 ? lines.length : body, 0, `-> ${knot}`, `=== ${knot} ===`);
  const storyId = `encounters/${knot}`;
  stories[storyId] = compileInk(lines.join("\n"), `${storyId}.ink`);
  registerKnotFiles({ [knot]: storyId });
  return storyId;
}
