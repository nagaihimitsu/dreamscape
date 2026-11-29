import { useState, type CSSProperties } from "react";
import type { ObservationRegion, TourismAsset } from "../../content/tourism-schemas";
import { revealZoom } from "./reveal-zoom";
import { served } from "../../components/served";

const percent = (fraction: number) => `${fraction * 100}%`;

/**
 * The reveal under an answer's explanation (a battle question's revealRegion, user decision 2026-11-11): the
 * battle's landmark photo (the one behind the battle; the same file, already loaded), or another of the landmark's
 * observation photos the question names (revealImageAssetId, 2026-11-30; fetched beforehand, preload-ahead.ts), in a small frame at its own
 * proportions, slowly zooming toward the region while an outline around it fades in (battle.css; under reduced
 * motion the photo stays whole and the outline shows at once) and the question's one-line caption when it has one.
 * No credit under it (2026-11-15 user decision): it is the photo ≡メニュー's 「画像の出典」 opens over the battle (GameApp's
 * scenePhoto: the battle's landmark photo; another observation photo is listed there too, scene-on-screen.ts screenPhotos). Nothing in it takes a tap. A photo that cannot load leaves the reveal out.
 */
export function LandmarkReveal({ asset, region, captionJa }: { asset: TourismAsset; region: ObservationRegion; captionJa?: string }) {
  const [failed, setFailed] = useState(false);
  if (failed) return null;
  const zoom = revealZoom(region);
  const frame = {
    "--reveal-width": asset.width,
    "--reveal-height": asset.height,
    "--reveal-zoom": zoom.scale,
    "--reveal-origin": `${percent(zoom.originX)} ${percent(zoom.originY)}`,
  } as CSSProperties;
  return <figure className="battle-reveal" data-testid="battle-reveal">
    <div className="battle-reveal-frame" style={frame}>
      <div className="battle-reveal-zoom">
        <img src={served(asset.path)} alt={asset.altJa} decoding="async" onError={() => setFailed(true)} />
        <span className="battle-reveal-region" aria-hidden="true"
          style={{ left: percent(region.x), top: percent(region.y), width: percent(region.width), height: percent(region.height) }} />
      </div>
    </div>
    {captionJa && <figcaption>{captionJa}</figcaption>}
  </figure>;
}
