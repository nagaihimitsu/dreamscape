import { presentation, tourismAssets } from "../content";
import { DEFAULT_BACKGROUND_ID } from "../content/default-background";
import type { TitleArt } from "../content/journey-catalog";
import { SceneView } from "./SceneView";
/** A scene's picture from the game's content (a background, a place's photograph, title art): SceneView draws it. */
export function CanalScene({
  compact = false,
  backgroundId = DEFAULT_BACKGROUND_ID,
  imageAssetId,
  artwork,
  tint,
}: {
  compact?: boolean;
  backgroundId?: string;
  /** Use a location's registered photograph while keeping this scene's fallback. */
  imageAssetId?: string;
  /** A journey's title art: its own image and caption over this scene, which stays as the fallback. */
  artwork?: TitleArt;
  /** A colour laid over the picture, under its caption (the title's time of day: time-of-day.ts titleArtTint). */
  tint?: string;
}) {
  const backdrop = presentation.backgrounds[backgroundId];
  const landmarkImage = imageAssetId
    ? tourismAssets.find((asset) => asset.id === imageAssetId)?.path
    : undefined;
  const image = artwork?.imagePath ?? landmarkImage ?? (backdrop?.imageAssetId
    ? tourismAssets.find((asset) => asset.id === backdrop.imageAssetId)?.path
    : backdrop?.imagePath);
  return <SceneView compact={compact} fallback={backdrop?.fallback} image={image ?? undefined}
    imagePosition={artwork ? artwork.imagePosition : backdrop?.imagePosition} caption={artwork?.captionJa ?? backdrop?.captionJa} tint={tint} />;
}
