import { t } from "../../i18n";
import { useState } from "react";
import { landmarks, tourismAssets, type TourismClue } from "../../content";
import { served } from "../../components/served";
import { clueImageAssetId } from "../../content/tourism-schemas";

/** The photo the clue is on: its own imageAssetId (one of its landmark's observation photos; 2026-11-30), else its landmark's. */
function clueAsset(clue: TourismClue) {
  const landmark = landmarks.find((item) => item.id === clue.landmarkId);
  return landmark && tourismAssets.find((item) => item.id === clueImageAssetId(clue, landmark));
}

/**
 * A view of the same source image; the outlined region never modifies the asset. No credit beside it (2026-11-15 user
 * decision; before, a line at the end of 「根拠と解釈を確認する」): the photo is one of its landmark's, whose credit is in
 * 出典・権利の一覧 and, behind the clue book, in the scene's own (≡メニュー's 「画面の出典」 over a guide or a battle, with
 * the clue book's other photos, the observation's 「画像の出典と利用条件」).
 */
export function ClueImage({ clue }: { clue: TourismClue }) {
  const [zoomed, setZoomed] = useState(false);
  const [failed, setFailed] = useState(false);
  const asset = clueAsset(clue);
  if (!asset || failed) {
    return <p className="clue-image-unavailable" role="status">{t("画像を表示できません。説明と出典を確認してください。")}</p>;
  }
  const region = clue.region;
  const x = region ? region.x * asset.width : 0;
  const y = region ? region.y * asset.height : 0;
  const width = region ? region.width * asset.width : asset.width;
  const height = region ? region.height * asset.height : asset.height;
  const padding = Math.min(asset.width, asset.height) * 0.035;
  const left = Math.max(0, x - padding);
  const top = Math.max(0, y - padding);
  const right = Math.min(asset.width, x + width + padding);
  const bottom = Math.min(asset.height, y + height + padding);
  const viewBox = zoomed && region
    ? `${left} ${top} ${right - left} ${bottom - top}`
    : `0 0 ${asset.width} ${asset.height}`;
  const picture = (
    <svg
      viewBox={viewBox}
      role="img"
      aria-labelledby={`clue-image-title-${clue.id}`}
      data-testid={`clue-image-${clue.id}`}
    >
      <title id={`clue-image-title-${clue.id}`}>
        {/* One string: React leaves a <title> of several children empty. */}
        {`${asset.altJa}${region ? ` ${t("注目する範囲：{title}", { title: clue.titleJa })}` : ""}`}
      </title>
      <image
        href={served(asset.path)}
        width={asset.width}
        height={asset.height}
        onError={() => setFailed(true)}
      />
      {region && <rect
        x={x} y={y} width={width} height={height}
        fill="none" stroke="#ffffff" strokeWidth="2"
        vectorEffect="non-scaling-stroke"
      />}
    </svg>
  );
  return (
    <figure className="case-image">
      {asset.isPlaceholder && <figcaption className="case-image-placeholder">{t("仮画像")}</figcaption>}
      {region ? (
        <button
          type="button"
          className="case-image-toggle"
          onClick={() => setZoomed((value) => !value)}
          aria-label={zoomed ? t("画像の全体を見る") : t("囲んだ部分を拡大する")}
          aria-pressed={zoomed}
        >
          {picture}
          <span aria-hidden="true">{zoomed ? t("全体") : t("拡大")}</span>
        </button>
      ) : (
        <>
          {picture}
          <p className="fine-print">{t("画像だけでは確認できない資料です。説明と出典をご覧ください。")}</p>
        </>
      )}
    </figure>
  );
}
