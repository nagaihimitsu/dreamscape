import { DismissLayer } from "./DismissLayer";
import { NewDot, Sparkle, SPARKLE_MS, useCuePlaying } from "./fx";
import { Icon } from "./icons";
import { CloseButton } from "./Modal";
import { useHeaderPopover } from "./useHeaderPopover";
import "./held-items.css";
import "./hud-outfits.css";
import { served } from "./served";

import { t } from "../i18n";
/** One choice of 「服」: 普段の服 (`id` null) or an outfit bought, with the heroine's small standing picture in it. */
export type OutfitOption = { id: string | null; name: string; picture: string | null };

/** The words under the choices while she cannot change (a scene is open). */
export const OUTFIT_LOCKED_JA = t("着替えは、街歩きの間にできます。");

/**
 * The header's 「服」 (2026-11-20 user decision), left of the held items: shown once the party has bought an outfit (a
 * shop's card in free time). It opens a small panel under the header, as the held items' detail does (closed by its ×,
 * Esc, a tap anywhere else, which does nothing else, or the focus leaving the group), with 普段の服 and each outfit bought,
 * her small standing picture in each; the one she wears is pressed. A press changes at once (`onWear`), in free time only
 * (`canChange`: in a scene the choices are greyed and say why). `gained`: how many times an outfit has been bought in
 * play; each new count sends キラリ across the button. `fresh`: an outfit not seen in the panel yet (a dot on the button).
 */
export function HudOutfits({ options, worn, canChange, onWear, gained, fresh = false, onSeen }: {
  options: readonly OutfitOption[];
  /** The outfit she wears (null: 普段の服). */
  worn: string | null;
  canChange: boolean;
  onWear: (id: string | null) => void;
  gained?: number;
  fresh?: boolean;
  onSeen?: () => void;
}) {
  const gainedPlaying = useCuePlaying(gained, SPARKLE_MS);
  const popover = useHeaderPopover(options.length > 1, () => {
    if (fresh) onSeen?.();
  });
  const { shown } = popover;

  if (options.length < 2) return null;
  const wornName = options.find((option) => option.id === worn)?.name ?? options[0].name;
  return (
    <div className="hud-outfits" {...popover.groupProps} aria-label={t("ヒロインの服")}>
      <button
        {...popover.buttonProps}
        className="hud-outfits-button fx-host"
        data-testid="hud-outfits"
        aria-label={`${t("服（今は{name}）", { name: wornName })}${fresh ? t("、新しい服あり") : ""}`}
      >
        <span className="held-item-picture">
          <span className="held-items-bag-icon"><Icon name="hanger" /></span>
          <span className="held-items-word">{t("服")}</span>
        </span>
        <Sparkle playing={gainedPlaying} cue={gained} />
        {fresh && <NewDot />}
      </button>
      {shown && <>
        <DismissLayer owner={popover.group.current} onClose={popover.close} />
        <div {...popover.panelProps} className="held-item-detail hud-outfits-detail ds-glass ds-card" data-testid="hud-outfits-panel">
          <div className="held-item-detail-heading">
            <strong id={popover.nameId}>{t("服を選ぶ")}</strong>
            <CloseButton className="held-item-close" label={t("服を閉じる")} onClose={() => popover.close(true)} />
          </div>
          <ul className="hud-outfits-list">
            {options.map((option) => {
              const isWorn = option.id === worn;
              return <li key={option.id ?? ":usual"}>
                <button type="button" className="hud-outfit" aria-pressed={isWorn} disabled={!canChange && !isWorn}
                  data-testid={`hud-outfit-${option.id ?? "usual"}`}
                  onClick={() => { if (canChange && !isWorn) onWear(option.id); }}>
                  <span className="hud-outfit-figure" aria-hidden="true">
                    {option.picture && <img src={served(option.picture)} alt="" loading="lazy" decoding="async" />}
                  </span>
                  <span className="hud-outfit-name">{option.name}</span>
                  {isWorn && <span className="hud-outfit-worn">{t("着ています")}</span>}
                </button>
              </li>;
            })}
          </ul>
          {!canChange && <p className="hud-outfits-note">{OUTFIT_LOCKED_JA}</p>}
        </div>
      </>}
    </div>
  );
}
