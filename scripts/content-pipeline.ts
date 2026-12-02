import { existsSync, readFileSync } from "node:fs";
import { checkContentImages } from "./content-images";
import { derivedImageList, prepareDerivedImages } from "./derived-images";
import { writeContentOutputs } from "./content-outputs";
import { loadContentSources, parseCatalog, type ContentLoadOptions } from "./content-sources";
import { validateContent } from "./content-validation";
import { characterCatalogSchema } from "../src/content/character-assets";
import {
  markSampleCopies, portraitsOf, portraitWarnings, readObservationCards, tourismPhotos, tourismPhotoWarnings, webpCompressionOf,
} from "./image-optimization";
import { imageJourneyIndex } from "./image-rights";
import { sampleMarks } from "./sample-journey";
import { chooseStoryCache, type StoryValidationCache } from "./story-validation-cache";
import { voiceRecordWarnings } from "./voice-changes";
import { buildEnglish, writeEnglishOutputs } from "./english-build";

// content:build in three steps: load (content-sources.ts reads every content
// file once) → validate (content-validation.ts, pure; content-images.ts then
// decodes the image files) → write the outputs (content-outputs.ts). The
// warnings about photos to convert (image-optimization.ts) also read the
// observation cards of authoring/, which name the photos that keep their size,
// and the sample journey's images, whose copies are left to journey:readiness;
// the warnings about portraits served lossless read the served WebP files;
// the warnings about recorded lines that changed read what the clips say
// (authoring/journeys/<journeyId>/voice/recorded.json, voice-changes.ts), and so
// does the name rule of `# voice:` for the clips recorded up to a name
// (recorded.json `spoken`, read with the content tree: content-sources.ts spokenUpToName).
//
// This module exports only buildContent: the unit-test split (scripts/test-sets.ts) puts every test that imports
// it in the slow "content" set. Put helpers that tests call on their own in light modules
// (ink-validation, quiz-validation, city-links).

/**
 * Build (or, with writeOutput false, only check) the content of `root`.
 * The full-branch Ink validation uses the validation cache
 * (story-validation-cache.ts) unless `storyCache` is null or
 * DREAMSCAPE_INK_CACHE=off; pass an opened cache to read its statistics.
 * `extraJourneyDirectories` adds journey folders outside content/journeys/
 * (the sample journey); the outputs record them (build-info.json).
 */
export async function buildContent(
  root: string,
  writeOutput = true,
  options: { storyCache?: StoryValidationCache | null } & ContentLoadOptions = {},
) {
  const sources = loadContentSources(root, { extraJourneyDirectories: options.extraJourneyDirectories });
  const storyCache = chooseStoryCache(options.storyCache);
  const content = validateContent(sources, { storyCache });
  await checkContentImages(sources.publicFiles, content.images);
  // The English version (english-build.ts): the stories compiled again with their English, and the table of English.
  const english = buildEnglish(sources, { stories: content.stories, storySources: content.storySources, storyModules: content.storyModules,
    scenes: content.scenes });
  // The reduced copies of the free-time photos and the album's and SNS's pictures (derived-images.ts), served beside the other public files.
  let derivedImages: { count: number; made: number } | undefined;
  if (writeOutput) {
    const journeyOf = new Map(Object.entries(imageJourneyIndex(sources).journeys)
      .flatMap(([journeyId, assetIds]) => assetIds.map((assetId): [string, string] => [assetId, journeyId])));
    const derived = await prepareDerivedImages(derivedImageList({
      content: { assets: content.tourism.assets, landmarks: content.tourism.landmarks, backgrounds: content.photoContent.backgrounds },
      cities: content.photoContent.cities, journeyOf, publicFiles: sources.publicFiles,
      pictures: [...content.albumImages, ...content.sns.images],
      titles: sources.manifests.flatMap((manifest) => {
        const art = manifest.data.titleArt;
        return art && typeof art === "object" && "imagePath" in art && typeof art.imagePath === "string"
          ? [{ journeyId: manifest.id, path: art.imagePath }] : [];
      }),
    }));
    writeContentOutputs(root, sources, content, derived.files);
    writeEnglishOutputs(root, english);
    derivedImages = { count: derived.files.size, made: derived.made };
  }
  const photos = markSampleCopies(tourismPhotos(sources, content.tourism, readObservationCards(root, sources.manifests, "skip")), sampleMarks().imageHashes);
  // The portraits still served lossless (image-optimization.ts; reads the served WebP files).
  const portraits = portraitsOf(sources, parseCatalog(sources, characterCatalogSchema, "presentation/characters.json"));
  const compressionOf = (file: string) => existsSync(file) ? webpCompressionOf(readFileSync(file)) : undefined;
  return { ...content, derivedImages, english, warnings: [...content.warnings, ...english.warnings, ...tourismPhotoWarnings(sources, photos),
    ...portraitWarnings(sources, portraits, compressionOf), ...voiceRecordWarnings(sources)] };
}
