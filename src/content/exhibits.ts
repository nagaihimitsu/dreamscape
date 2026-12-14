import { z } from "zod";
import { CONTENT_ID_PATTERN } from "./content-id";
import { japaneseText } from "./text-language";
import { imageRegionSchema, tourismSourceSchema } from "./tourism-schemas";

// 旅の展示室 (2026-12-13 user decision): the things shown in museums, galleries and sites, explained in depth like an
// audio guide, with their real photos or copies, so that the reader can know them without going there. A journey's
// optional catalog `gallery/exhibits.json` lists them (written in a scenario's `::: exhibit <id>` block, the records in a
// data file under the same ID), merged across the journeys like the other catalogs; a line's `# exhibit: <id>` shows the
// exhibit large above the dialogue window (ExhibitShow.tsx) and puts it in the save's 旅の展示室 the first time the line is
// on screen in a game (src/domain/exhibits.ts). content:build checks the catalog and the tags (scripts/gallery-exhibits.ts)
// and lists the exhibits with their journeys in src/content/generated/exhibits.json, which src/content/index.ts reads.
// Light module (zod only).

/** An exhibit's ID, as `# exhibit:` names it (the journey's prefix first, e.g. smp_exhibit_mihon_clock). */
export const EXHIBIT_ID = CONTENT_ID_PATTERN;

const optionalText = japaneseText.optional();

/**
 * One exhibit: its ID, its name (`nameJa`), where it is shown (`placeJa`: the museum, the site, the room), what it is
 * (`descriptionJa`: its paragraphs, one `description:` line of the block each, as many and as long as the writer likes) and its picture (`imageId`: a tourism photo of the same journey's
 * tourism/catalog.json `assets`, with its credit there; a copy or a drawing is registered there too, with its credit).
 * `photoNoteJa` (optional) says what the picture is when it is not the thing itself (a copy, a model, another of its kind).
 * `sources` (optional; written in a data file's item of the same ID, as an observation clue's are): what supports the
 * description, in the tourism catalogs' source shape. Not required: only a source of another shape stops the build.
 */
export const exhibitSchema = z.object({
  id: z.string().regex(EXHIBIT_ID, "Expected an ID of a-z, 0-9 and _ (the journey's prefix first)"),
  nameJa: japaneseText,
  placeJa: japaneseText,
  descriptionJa: z.array(japaneseText).min(1),
  photoNoteJa: optionalText,
  imageId: z.string().regex(EXHIBIT_ID, "Expected the ID of a tourism photo (tourism/catalog.json assets)"),
  sources: z.array(tourismSourceSchema).min(1).optional(),
}).strict();
export type Exhibit = z.infer<typeof exhibitSchema>;

/** `gallery/exhibits.json` of a journey folder. */
export const exhibitCatalogSchema = z.object({
  schemaVersion: z.literal(1),
  exhibits: z.array(exhibitSchema),
}).strict();

/** An exhibit of the generated list, with the journey whose folder lists it. */
const listedExhibitSchema = exhibitSchema.extend({ journeyId: z.string().min(1) }).strict();
export type ListedExhibit = z.infer<typeof listedExhibitSchema>;
/** The generated list (`src/content/generated/exhibits.json`): every journey's exhibits, each ID once. */
export const exhibitListSchema = z.array(listedExhibitSchema)
  .refine((exhibits) => new Set(exhibits.map((exhibit) => exhibit.id)).size === exhibits.length, "Duplicate exhibit ID");

/**
 * The part of the picture a line points at (`# exhibit_focus: x y 幅 高さ`): fractions of the picture's width and height
 * from its top left, as a quiz's `reveal` and an observation's region are written (and inside the picture, as theirs).
 */
export const exhibitFocusSchema = imageRegionSchema("Exhibit focus exceeds image bounds");
export type ExhibitFocus = z.infer<typeof exhibitFocusSchema>;
/** A line's exhibit (`# exhibit:`, with its `# exhibit_focus:`). */
const lineExhibitSchema = z.object({ id: z.string().regex(EXHIBIT_ID), focus: exhibitFocusSchema.optional() }).strict();
export type LineExhibit = z.infer<typeof lineExhibitSchema>;

/** The focus of `# exhibit_focus:`'s four numbers; throws for anything else (Japanese first). */
export function readExhibitFocus(value: string): ExhibitFocus {
  const numbers = value.trim().split(/\s+/u).map(Number);
  if (numbers.length !== 4 || numbers.some((number) => !Number.isFinite(number)))
    throw new Error(`# exhibit_focus: には、x y 幅 高さ の4つの数を書きます（写真の幅と高さを1とした割合。例：# exhibit_focus: 0.2 0.3 0.4 0.3）` +
      `（Invalid exhibit_focus tag: ${value}; write four numbers x y width height, fractions of the picture）。`);
  const [x, y, width, height] = numbers;
  const focus = { x, y, width, height };
  if (!exhibitFocusSchema.safeParse(focus).success)
    throw new Error(`# exhibit_focus: ${value}：囲む所が写真の外に出ています。x と y は0以上、幅と高さは0より大きく、x＋幅と y＋高さは1までにしてください` +
      `（exhibit_focus outside the picture: ${value}）。`);
  return focus;
}
