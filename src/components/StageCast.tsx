import type { RefObject } from "react";
import type { ReactionMark } from "../content/dialogue-reactions";
import type { StandPosition } from "../content/tags";
import { CharacterPortrait } from "./CharacterPortrait";
import { ComicEffect } from "./ComicEffect";
import { oppositeFigures, stageCast, type Stage, type StageFigure, type StageFocus } from "./scene-stage";

/** How a figure looks on stage: its expression and its reaction's mark (none: its picture as it is, no mark). */
export interface StageLook {
  emotion?: string;
  mark?: ReactionMark;
}

/**
 * Who stands on a conversation's stage (a date, a guide, an epilogue, an encounter): with someone who may stand opposite
 * her, the two side by side (the encounter's slots), the person alone in the middle while she is off stage; else she
 * stands alone in the middle. Her portrait keeps its place in the tree, so it is not drawn again when they come in. Two
 * or three people opposite her (# together:) stand beside each other (stageCast; each keeps its portrait as another
 * goes). `layerRef` is the layer the stage's glide moves (useStageGlide).
 */
export function StageCast({ layerRef, stage, focus, leaving, opposite, heroine, lookOf, reduceMotion, cueKey }: {
  layerRef: RefObject<HTMLDivElement | null>;
  stage: Stage;
  focus: StageFocus;
  leaving: readonly string[];
  /** Someone may stand opposite her in this scene. */
  opposite: boolean;
  heroine: StageLook & { stand?: StandPosition };
  /** How a figure opposite her looks (none: their picture as it is). */
  lookOf?: (figure: StageFigure) => StageLook | undefined;
  reduceMotion: boolean;
  /** What restarts a mark's animation (the line on show). */
  cueKey?: string;
}) {
  const cast = stageCast(stage);
  return (
    <div ref={layerRef} className={`vn-character-layer${opposite ? " encounter-character-layer" : ""}`} data-two-characters={cast.two || undefined}
      data-together={cast.together}>
      {stage.heroine && <div className={opposite ? "encounter-character-slot encounter-character-heroine" : "vn-character-slot"}>
        <CharacterPortrait characterId="heroine" emotion={heroine.emotion} focus={focus.heroine} stand={heroine.stand} leaving={leaving.includes("heroine")}>
          {heroine.mark && <ComicEffect effect={heroine.mark} reduceMotion={reduceMotion} cueKey={cueKey} />}
        </CharacterPortrait>
      </div>}
      {oppositeFigures(stage, focus).map(({ figure, place, focus: at }) => {
        const look = lookOf?.(figure);
        return (
          <div key={figure.figure} className={`encounter-character-slot encounter-character-${place === "opposite" ? "enemy" : place}`}>
            <CharacterPortrait characterId={figure.figure} emotion={look?.emotion} focus={at} leaving={leaving.includes(figure.figure)}>
              {look?.mark && <ComicEffect effect={look.mark} reduceMotion={reduceMotion} cueKey={cueKey} />}
            </CharacterPortrait>
          </div>
        );
      })}
    </div>
  );
}
