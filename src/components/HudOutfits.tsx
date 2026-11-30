import { useId, useRef, useState } from "react";
import { DismissLayer } from "./DismissLayer";
import { NewDot, Sparkle, SPARKLE_MS, useCuePlaying } from "./fx";
import { Icon } from "./icons";
import { CloseButton } from "./Modal";
import { useHeaderPopover } from "./useHeaderPopover";
import "./held-items.css";
import "./hud-outfits.css";
import { focusQuietly } from "./scene-focus";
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
  const [open, setOpen] = useState(false);
  const gainedPlaying = useCuePlaying(gained, SPARKLE_MS);
  const groupRef = useRef<HTMLDivElement>(null);
  const buttonRef = useRef<HTMLButtonElement>(null);
  const detailRef = useRef<HTMLDivElement>(null);
  const id = useId();
  const shown = open && options.length > 1;

  useHeaderPopover({ shown, close: () => setOpen(false), group: groupRef, button: buttonRef, panel: detailRef });

  if (options.length < 2) return null;
  const wornName = options.find((option) => option.id === worn)?.name ?? options[0].name;
  return (
    <div
      className="hud-outfits"
      ref={groupRef}
      role="group"
      aria-label={t("ヒロインの服")}
      onBlur={(event) => {
        const next = event.relatedTarget;
        if (shown && next instanceof Node && !groupRef.current?.contains(next)) setOpen(false);
      }}
    >
      <button
        ref={buttonRef}
        type="button"
        className="hud-outfits-button fx-host"
        data-testid="hud-outfits"
        aria-label={`${t("服（今は{name}）", { name: wornName })}${fresh ? t("、新しい服あり") : ""}`}
        aria-expanded={shown}
        aria-controls={shown ? `${id}-detail` : undefined}
        onClick={() => {
          if (!shown) {
            if (fresh) onSeen?.();
          }
          setOpen(!shown);
        }}
      >
        <span className="held-item-picture">
          <span className="held-items-bag-icon"><Icon name="hanger" /></span>
          <span className="held-items-word">{t("服")}</span>
        </span>
        <Sparkle playing={gainedPlaying} cue={gained} />
        {fresh && <NewDot />}
      </button>
      {shown && <>
        <DismissLayer owner={groupRef.current} onClose={(focusWasInside) => {
          setOpen(false);
          if (focusWasInside) buttonRef.current && focusQuietly(buttonRef.current);
        }} />
        <div ref={detailRef} id={`${id}-detail`} className="held-item-detail hud-outfits-detail" role="dialog" aria-labelledby={`${id}-name`}
          data-testid="hud-outfits-panel">
          <div className="held-item-detail-heading">
            <strong id={`${id}-name`}>{t("服を選ぶ")}</strong>
            <CloseButton className="held-item-close" label={t("服を閉じる")} onClose={() => {
              setOpen(false);
              buttonRef.current && focusQuietly(buttonRef.current);
            }} />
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
