import { readExhibitFocus, type Exhibit, type ListedExhibit } from "../src/content/exhibits";
import type { ContentWarning } from "./content-report";
import { displayPath, type ContentSources } from "./content-sources";
import { layerOfFile } from "./image-rights";
import { taggedLines } from "./line-tag-text";

// content:build's 旅の展示室 (2026-12-13 user decision; src/content/exhibits.ts): the exhibits of every journey's
// gallery/exhibits.json (written in the scenarios' `::: exhibit` blocks) with their journeys, and the `# exhibit:` and
// `# exhibit_focus:` tags of the journeys' stories, read statically from the Ink source (line-tag-text.ts: a line in a
// branch no walk takes counts too). It stops only what would break the screen or the save: an exhibit the tag names that
// is not there or is another journey's, a picture that is not registered, a focus that is not four numbers inside the
// picture or has no exhibit beside it, an ID twice. An exhibit's picture of another journey is content-ownership.ts's.
// Light module (no content loading): unit tests use it directly. Japanese first, English after.

const CATALOG = "gallery/exhibits.json";

/**
 * Every exhibit of the loaded catalogs, with the journey whose folder lists it (in the order of the merged catalog).
 * Throws one error listing every problem: an ID twice (in one journey or two: a tag names one exhibit of the whole
 * build) and a picture (`imageId`) that tourism/catalog.json `assets` does not have.
 */
export function exhibitsOf(sources: Pick<ContentSources, "root" | "layers" | "catalogs">, exhibits: readonly Exhibit[],
  assetIds: ReadonlySet<string>): ListedExhibit[] {
  const files = sources.catalogs[CATALOG]?.provenance.items.exhibits ?? [];
  const show = (index: number) => (files[index] ? displayPath(sources.root, files[index]) : CATALOG);
  const errors: string[] = [];
  const firstOf = new Map<string, number>();
  const listed: ListedExhibit[] = [];
  exhibits.forEach((exhibit, index) => {
    const first = firstOf.get(exhibit.id);
    if (first !== undefined) {
      errors.push(`同じIDの展示が2つあります：${show(first)} と ${show(index)} の "${exhibit.id}"。ID はすべての旅行編で1つだけにします` +
        `（Duplicate exhibit ID: ${exhibit.id}）。`);
      return;
    }
    firstOf.set(exhibit.id, index);
    if (!assetIds.has(exhibit.imageId))
      errors.push(`展示の写真が登録されていません：${show(index)} の "${exhibit.id}" の image "${exhibit.imageId}" が tourism/catalog.json の assets にありません。` +
        "写真や模写は出典つきで、同じ旅行編の tourism/catalog.json の assets に登録してください" +
        `（Unregistered exhibit image: ${exhibit.imageId} is not an asset of tourism/catalog.json）。`);
    listed.push({ ...exhibit, journeyId: files[index] ? layerOfFile(sources.layers, files[index]).id : "core" });
  });
  if (errors.length) throw new Error(errors.join("\n"));
  return listed;
}

/** The `# exhibit:` and `# exhibit_focus:` tags of an Ink source with the lines they belong to (a choice's ends at its bracket). */
export const exhibitTagsOf = (source: string) =>
  taggedLines(source, ["exhibit", "exhibit_focus"]).map((tag) => ({ ...tag, value: tag.value.replace(/\].*$/u, "").trim() }));

/**
 * Throws at the first `# exhibit:` of a story of the journey `journeyId` that names no exhibit of that journey (an empty
 * tag, an ID that no journey's gallery/exhibits.json has: `exhibitJourneys`, exhibit ID → its journey; another journey's,
 * as a journey folder must stay removable on its own), at the first `# exhibit_focus:` that is not four numbers inside
 * the picture or has no `# exhibit:` for the same line, and at a line with two of either tag.
 */
export function checkExhibitTags(source: string, journeyId: string, exhibitJourneys: ReadonlyMap<string, string>): void {
  const tags = exhibitTagsOf(source);
  for (const { key, value, line, knot, textLine, choice } of tags) {
    const where = `${knot ? `knot ${knot} の` : ""}${line}行目の # ${key}:${value ? ` ${value}` : ""}`;
    if (textLine !== null && tags.filter((other) => other.key === key && other.textLine === textLine && other.choice === choice).length > 1)
      throw new Error(`1つの行に # ${key}: が2つあります：${where}。1つにしてください（Duplicate ${key} tag on one line）。`);
    if (key === "exhibit_focus") {
      try {
        readExhibitFocus(value);
      } catch (error) {
        throw new Error(`${where}：${(error as Error).message}`);
      }
      if (!tags.some((other) => other.key === "exhibit" && other.textLine === textLine && other.choice === choice))
        throw new Error(`展示のない # exhibit_focus: です：${where}。囲む所は、同じ行の # exhibit: の写真に示します。同じ行に # exhibit: <展示のID> を書いてください` +
          `（# exhibit_focus: without # exhibit: on its line）。`);
      continue;
    }
    if (!value)
      throw new Error(`展示の ID がありません：${where}。# exhibit: <展示のID>（::: exhibit の欄）と書いてください（# exhibit: without an ID）。`);
    const owner = exhibitJourneys.get(value);
    if (owner === undefined)
      throw new Error(`旅の展示室の展示がありません：${where} の展示が、この旅行編の ::: exhibit の欄（gallery/exhibits.json）にありません。先に欄を書いてください` +
        `（Unknown exhibit in # exhibit: ${value}）。`);
    if (owner !== journeyId)
      throw new Error(`ほかの旅行編の展示です：${where} は、旅行編 ${owner} の展示です。この旅行編の ::: exhibit の欄に書いた展示を使ってください` +
        `（Exhibit of another journey in # exhibit: ${value} is an exhibit of ${owner}）。`);
  }
}

/**
 * The notes that do not stop the build (kind "exhibit"): an exhibit that no `# exhibit:` of its journey's stories names (it can
 * never be met in play; Debug's 旅の展示室 shows it all the same).
 */
export function exhibitWarnings(sources: Pick<ContentSources, "storyFiles">, exhibits: readonly ListedExhibit[]): ContentWarning[] {
  const tagged = new Set(sources.storyFiles.flatMap((story) =>
    exhibitTagsOf(story.source).filter((tag) => tag.key === "exhibit" && tag.value).map((tag) => `${story.layer}\u0000${tag.value}`)));
  return exhibits.filter((exhibit) => !tagged.has(`${exhibit.journeyId}\u0000${exhibit.id}`)).map((exhibit) => ({
    kind: "exhibit",
    message: `どの行にも札がない展示です：旅行編 ${exhibit.journeyId} の "${exhibit.id}"。遊ぶ間は旅の展示室に入りません。見せる行に # exhibit: ${exhibit.id} を書いてください` +
      `（Exhibit without a # exhibit: tag: ${exhibit.id}）。`,
  }));
}
