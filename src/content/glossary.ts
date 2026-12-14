import { z } from "zod";
import { CONTENT_ID_PATTERN } from "./content-id";
import { japaneseText } from "./text-language";

import { t } from "../i18n";
// 旅の図鑑 (2026-11-13 user decision): words a Japanese traveller cannot picture at once (ゴルガッパ, ブラックバック). A
// journey's optional catalog `glossary/terms.json` lists them, merged across the journeys like the other catalogs; a
// line's `# term: <id>` (src/content/tags.ts) shows the term's card over the scene the first time the line is on screen
// in a game (src/domain/glossary.ts), and the term stays in the save's 旅の図鑑 (≡メニュー). content:build checks the catalog
// and the tags (scripts/glossary-terms.ts) and lists the terms with their journeys in src/content/generated/glossary.json,
// which src/content/index.ts reads. Light module (zod only).

/** A term's ID, as `# term:` names it (the journey's prefix first, e.g. gt_term_golgappa). */
export const TERM_ID = CONTENT_ID_PATTERN;

/**
 * What a term is, in the order 旅の図鑑 shows its groups. 2026-11-25 user decision: design (patterns, crafts, ornament), place
 * (towns, districts, markets), music (music, dance and gesture) and legend (deities, legends, beliefs) were added.
 */
export const GLOSSARY_CATEGORIES = ["food", "creature", "thing", "design", "clothing", "building", "place", "custom", "music",
  "legend", "person", "transport"] as const;
export type GlossaryCategory = (typeof GLOSSARY_CATEGORIES)[number];
/** The heading of each group in 旅の図鑑. */
export const GLOSSARY_CATEGORY_LABELS_JA: Readonly<Record<GlossaryCategory, string>> = {
  food: t("食べ物"), creature: t("生き物"), thing: t("もの"), design: t("意匠と工芸"), clothing: t("衣装"), building: t("建物"), place: t("町と場所"),
  custom: t("ならわし"), music: t("音楽と踊り"), legend: t("神話と言い伝え"), person: t("人"), transport: t("乗り物"),
};

/** The most characters a term's line may have (content:build stops a longer one: a card under the window has room for about three lines). */
export const TERM_LINE_MAX = 60;
/** The characters a term's line should keep within (content:build warns beyond them, without stopping). */
export const TERM_LINE_ADVISED = 40;
/**
 * How many cards a line shows under its dialogue window (LineCards; 2026-11-28 user decision: at most two); a line's
 * other terms and words are recorded all the same (旅の図鑑, 旅のことば), and content:build warns of such a line.
 */
export const LINE_CARDS_SHOWN = 2;
/** The characters of a text as the reader counts them (a kanji, a kana, a letter: one each). */
export const textLength = (text: string) => Array.from(text).length;

const optionalText = japaneseText.nullable().optional();

/**
 * One term: its ID, its name (`nameJa`), an optional reading (`readingJa`, for a name in kanji) or other name (`aliasJa`,
 * another name it goes by), its group (`category`), one line that lets the reader picture it (`lineJa`, 40 characters
 * advised, 60 at most) and its picture (`imageId`: a tourism photo of the same journey's tourism/catalog.json `assets`,
 * whose credit 旅の図鑑 and the credits list show; artwork made for the game is registered there too, with its credit).
 * `readingJa` and `aliasJa` may be left out or null. `photoNoteJa` (optional, 2026-11-21 user decision) says what the photo shows
 * when it stands in for the term itself (a person with no portrait left: 「画像は彼の名を冠したヴィディヤーダル庭園の回廊の写真」);
 * the card and 旅の図鑑's entry show it in brackets under the photo.
 */
export const glossaryTermSchema = z.object({
  id: z.string().regex(TERM_ID, "Expected an ID of a-z, 0-9 and _ (the journey's prefix first)"),
  nameJa: japaneseText,
  readingJa: optionalText,
  aliasJa: optionalText,
  category: z.enum(GLOSSARY_CATEGORIES),
  lineJa: japaneseText,
  photoNoteJa: optionalText,
  // The words a line's text is searched for, to show the term's tab on a line after it was met (src/content/mentions.ts;
  // 2026-11-28): without it, its name and its other name; [] for none.
  mentionsJa: z.array(z.string().trim().min(1)).optional(),
  imageId: z.string().regex(TERM_ID, "Expected the ID of a tourism photo (tourism/catalog.json assets)"),
}).strict();
export type GlossaryTerm = z.infer<typeof glossaryTermSchema>;

/** `glossary/terms.json` of a journey folder. */
export const glossaryCatalogSchema = z.object({
  schemaVersion: z.literal(1),
  terms: z.array(glossaryTermSchema),
}).strict();

/** A term of the generated list, with the journey whose folder lists it. */
export const listedTermSchema = glossaryTermSchema.extend({ journeyId: z.string().min(1) }).strict();
export type ListedTerm = z.infer<typeof listedTermSchema>;
/** The generated list (`src/content/generated/glossary.json`): every journey's terms, each ID once. */
export const glossaryListSchema = z.array(listedTermSchema)
  .refine((terms) => new Set(terms.map((term) => term.id)).size === terms.length, "Duplicate term ID");

/** What the card and 旅の図鑑 show under a term's name: its reading and its other name (「別名：…」), or nothing. */
export function termSubtitle(term: Pick<GlossaryTerm, "readingJa" | "aliasJa">): string | null {
  const parts = [term.readingJa, term.aliasJa ? t("別名：{alias}", { alias: term.aliasJa }) : null].filter((part): part is string => !!part);
  return parts.length ? parts.join("　") : null;
}

/** The note under a term's photo, in brackets (「（画像は…）」), or nothing. */
export const photoNote = (term: Pick<GlossaryTerm, "photoNoteJa">): string | null => (term.photoNoteJa ? `（${term.photoNoteJa}）` : null);
