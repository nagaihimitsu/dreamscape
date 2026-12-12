import type { ReactionMark } from "../content/dialogue-reactions";
import { reactionMarkImage } from "../content/code-images";
import "./comic-effect.css";
import { useMotionReduced } from "./reduced-motion";
import { served } from "./served";

/** Decorative cue inside the character layer; a stable cueKey survives rerenders. */
export function ComicEffect({ effect, cueKey, reduceMotion = false }: {
  effect: ReactionMark;
  cueKey?: string | number;
  reduceMotion?: boolean;
}) {
  const reduced = useMotionReduced(reduceMotion);
  return (
    <span className={`comic-effect${reduced ? " is-reduced" : ""}`} aria-hidden="true" data-effect={effect}>
      <img
        key={`${cueKey ?? ""}:${effect}`}
        src={served(reactionMarkImage(effect))}
        alt=""
        onError={(event) => { event.currentTarget.style.visibility = "hidden"; }}
      />
    </span>
  );
}
