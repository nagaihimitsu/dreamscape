import { createHash } from "node:crypto";
import { existsSync, mkdirSync, writeFileSync } from "node:fs";
import { readFile } from "node:fs/promises";
import path from "node:path";
import sharp, { type Sharp, type Metadata, type ChannelStats } from "sharp";

/**
 * The images whose pixels were found to have both transparent and visible ones, one empty file per image's contents
 * (the bytes' SHA-256 with `cacheFormat`): decoding the 60 costume images was most of a content build (2026-11-30, about
 * 7 s on 4 cores even all at once). The header (format, size, alpha) is read every time. In node_modules/.cache like the
 * other caches of the build, so a fresh checkout starts empty.
 */
const cacheFormat = 1;
const repositoryRoot = path.resolve(import.meta.dirname, "..");
const PIXELS_CACHE_DIRECTORY = path.join(repositoryRoot, "node_modules", ".cache", "dreamscape", "character-image-pixels");

/**
 * Validate registered final artwork, not the legacy reference/placeholder art.
 * `file` serves `imagePath` (undefined: no public folder has it).
 */
export async function validateCharacterImage(
  file: string | undefined,
  imagePath: string,
  canvas: { width: number; height: number },
  label: string,
): Promise<void> {
  if (!file) throw new Error(`Missing character image: ${label}/${imagePath}`);

  // Decode the real contents; changing the extension of a white reference
  // image is not sufficient to register it as production artwork.
  let image: Sharp;
  let metadata: Metadata;
  let bytes: Buffer;
  try {
    bytes = await readFile(file);
    image = sharp(bytes, { failOn: "error" });
    metadata = await image.metadata();
  } catch (error) {
    throw new Error(`Invalid character image: ${label}/${imagePath}`, { cause: error });
  }
  const expectedFormat = path.extname(imagePath).slice(1).toLowerCase();
  if ((expectedFormat !== "png" && expectedFormat !== "webp") || metadata.format !== expectedFormat)
    throw new Error(`Character image format does not match extension: ${label}/${imagePath}`);
  if (metadata.width !== canvas.width || metadata.height !== canvas.height)
    throw new Error(`Character image dimensions do not match canvas ${canvas.width}x${canvas.height}: ${label}/${imagePath} (${metadata.width}x${metadata.height})`);
  if (!metadata.hasAlpha)
    throw new Error(`Character image has no transparency: ${label}/${imagePath}`);
  const checked = path.join(PIXELS_CACHE_DIRECTORY, createHash("sha256").update(`${cacheFormat}\n`).update(bytes).digest("hex"));
  if (existsSync(checked)) return;
  let alpha: ChannelStats;
  try {
    const { channels } = await image.stats();
    alpha = channels[channels.length - 1];
  } catch (error) {
    throw new Error(`Character image could not be decoded: ${label}/${imagePath}`, { cause: error });
  }
  if (alpha.min === 255)
    throw new Error(`Character image has no transparent pixels: ${label}/${imagePath}`);
  if (alpha.max === 0)
    throw new Error(`Character image is entirely transparent: ${label}/${imagePath}`);
  mkdirSync(PIXELS_CACHE_DIRECTORY, { recursive: true });
  writeFileSync(checked, "");
}
