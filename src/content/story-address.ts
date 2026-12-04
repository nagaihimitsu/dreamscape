import { z } from "zod";

/**
 * A scene's address (docs/16 stage 4c-3): its knot's name (`smp_mihon_clock_bookmark_stall`), or a knot's stitch after a
 * dot (`eg_cairo_epilogue.night`). A knot's name is one in the whole content (content:build checks it), so the address
 * stays the same whichever scenario file of its city folder the knot is written in. The game starts that Ink path by
 * name (beginStory) in the compiled story that holds the knot: a story ID (`places/<file name>`, content-layout.ts
 * scenarioStoryId) that the journey's part names for each of its knots (registerKnotFiles). Light module (zod only).
 */
export const STORY_FILE_PATTERN = /^[a-z][a-z0-9_]*(?:\/[a-z][a-z0-9_]*)+$/u;
export const STORY_ADDRESS_PATTERN = /^[a-z][a-z0-9_]*(?:\.[a-z][a-z0-9_]*)?$/u;
/** A catalog's story field: a knot's name (or knot.stitch). */
export const storyAddressSchema = z.string().regex(STORY_ADDRESS_PATTERN);
/** The folder of the place files' story IDs (`places/<file name>`; 3.1). */
export const PLACE_FOLDER = "places";

/** The knot an address starts in (its name before a stitch). */
export const knotOf = (address: string): string => address.split(".")[0];

/** Each knot's story ID, of the journeys whose content is loaded (src/content/index.ts adds a journey part's). */
const knotFiles = new Map<string, string>();
/** Name the story ID of each knot (`{ knot: "places/<file>" }`), as a journey's part lists them. */
export function registerKnotFiles(entries: Readonly<Record<string, string>>): void {
  for (const [knot, storyId] of Object.entries(entries)) knotFiles.set(knot, storyId);
}

/**
 * The story ID (compiled story) holding the knot of an address, or undefined when no loaded story has that knot.
 * content:build passes the map of the files it reads (`files`); the game reads the registered one.
 */
export function storyFileOf(address: string, files: ReadonlyMap<string, string> = knotFiles): string | undefined {
  return files.get(knotOf(address));
}
