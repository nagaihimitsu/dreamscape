import { presentation, tourismAssets } from "../content";
import { DEFAULT_BACKGROUND_ID } from "../content/default-background";
import { SceneView } from "./SceneView";
/** A scene's picture from the game's content (a background, a place's photograph): SceneView draws it. */
export function CanalScene({ backgroundId = DEFAULT_BACKGROUND_ID }: { backgroundId?: string }) {
  const backdrop = presentation.backgrounds[backgroundId];
  const image = backdrop?.imageAssetId
    ? tourismAssets.find((asset) => asset.id === backdrop.imageAssetId)?.path
    : backdrop?.imagePath;
  return <SceneView fallback={backdrop?.fallback} image={image ?? undefined}
    imagePosition={backdrop?.imagePosition} caption={backdrop?.captionJa} />;
}
