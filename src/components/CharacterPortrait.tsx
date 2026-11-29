import { useEffect, useMemo, useRef, useState } from "react";
import type { CSSProperties, ReactNode } from "react";
import { characterAvatar, characterFaceFrame, characterImage, characterPlacement, faceFrameStyle, resolveCharacterCostume } from "../content/character-assets";
import type { StandPosition } from "../content/tags";
import { loadPicture, pictureReady } from "../media/preload";
import { characterCatalog as catalog } from "./character-catalog";
import { GRAY } from "./greys";
import type { PortraitFocus } from "./scene-stage";
import { portraitBreath } from "./scene-atmosphere";
import { LivePortrait } from "./LivePortrait";
import { useWornCostume } from "./worn-costume";
import { pictureTopAt, zoomedPlacement } from "./figure-zoom";
import "./character-portrait.css";
import { MOTION } from "./motion";
import { served } from "./served";

const characters = catalog.characters;

export { characterForBattle } from "./character-catalog";

/** How long she takes to walk to a new `# stand:` place (character-portrait.css, --motion-long). */
const STAND_STEP_MS = MOTION.long;

/**
 * Whether she is walking to a new `# stand:` place (2026-11-27 user decision: slowly, not at once): from the render
 * where her place changes (so the slow transition is on with the new place, in the same commit) for STAND_STEP_MS.
 * Her first place in a portrait just mounted comes as it is.
 */
function useStandStep(stand: StandPosition | undefined): boolean {
  const [step, setStep] = useState({ stand, moving: false });
  if (step.stand !== stand) setStep({ stand, moving: true });
  useEffect(() => {
    if (!step.moving) return;
    const timer = window.setTimeout(() => setStep((current) => ({ ...current, moving: false })), STAND_STEP_MS);
    return () => window.clearTimeout(timer);
  }, [step]);
  return step.moving;
}

/** A decorative layer. Position and image are independent of the Ink story, but for a scene's `# stand:` (written by its writer). */
export function CharacterPortrait({
  characterId, emotion, costume, pose, sceneId, cityId, countryId, regionId,
  focus, stand, leaving, fallback, onImageError, children,
}: {
  characterId: string;
  emotion?: string;
  costume?: string;
  pose?: string;
  sceneId?: string;
  cityId?: string;
  countryId?: string;
  regionId?: string;
  /** Speaking (slightly forward) or listening (slightly dimmed) while a line is read; none when no one on stage says it (stageFocus). */
  focus?: PortraitFocus;
  /** Where the scene's `# stand:` puts her (line-stage.css); none: her placement as it is. */
  stand?: StandPosition;
  /** Going off the stage (useSceneStage's `leaving`): steps back as it fades (character-portrait.css). */
  leaving?: boolean;
  fallback?: ReactNode;
  onImageError?: (path: string) => void;
  children?: ReactNode;
}) {
  const character = characters.find((item) => item.id === characterId);
  // The outfit the player chose for the heroine (the header's 「服」), changed in free time only.
  const worn = useWornCostume();
  // Resolve from the scene context only, never from a changing line or its
  // emotion. Unavailable expressions therefore cannot change the outfit.
  const selection = useMemo(
    () => character
      ? resolveCharacterCostume(character, catalog.wardrobe, { sceneId, cityId, countryId, regionId, costume, pose, worn })
      : {},
    [character, sceneId, cityId, countryId, regionId, costume, pose, worn],
  );
  // The pose's moving picture (characters.json `avatar`, its shared face `avatarFace`): drawn over the still one once it
  // moves; "failed" keeps the still picture for this outfit (reduced motion, no WebGL, files that cannot load).
  const avatar = character ? characterAvatar(character, selection) : null;
  const liveKey = avatar ? `${avatar.folder}|${avatar.face ?? ""}` : null;
  const [live, setLive] = useState<{ key: string; state: "ready" | "failed" } | null>(null);
  const liveState = live && live.key === liveKey ? live.state : null;
  const stepping = useStandStep(stand);
  if (!character) return null;
  const placement = characterPlacement(character, selection);
  const pictureTop = pictureTopAt(character.figureScale);
  const image = characterImage(character, { ...selection, emotion });
  const neutral = characterImage(character, { ...selection, emotion: "neutral" });
  return (
    <div className={`vn-character${focus ? ` is-${focus}` : ""}${leaving ? " is-leaving" : ""}`} data-figure={characterId} data-stand={stand} data-stepping={stepping || undefined} data-live={liveState ?? undefined}
      aria-hidden="true" style={{
      // Its box under the scene's camera (figure-zoom.ts): the placement as it is where the scene sets no --vn-zoom.
      ...zoomedPlacement(placement, pictureTop),
      transform: `translateX(-50%) scale(${placement.scale})`, transformOrigin: `${placement.originX}% ${placement.originY}%`,
      // That scale, for the moving picture to be drawn at the size it is seen (character-portrait.css).
      "--placement-scale": placement.scale,
      // Where its picture begins down its box, for the layouts that place the box themselves (encounter.css).
      "--picture-top": pictureTop,
      // The character's own size (characters.json figureScale): its picture, not its box (character-portrait.css).
      ...(character.figureScale !== undefined ? { "--figure-scale": character.figureScale } : {}),
    } as CSSProperties}>
      <CharacterImage
        path={image}
        neutralPath={neutral}
        fallback={fallback}
        onImageError={onImageError}
        breathOf={characterId}
      />
      {avatar && liveKey && liveState !== "failed" && (
        <LivePortrait
          key={liveKey}
          folder={avatar.folder}
          face={avatar.face}
          emotion={emotion}
          speaking={focus === "speaking"}
          onReady={() => setLive({ key: liveKey, state: "ready" })}
          onFail={() => setLive({ key: liveKey, state: "failed" })}
        />
      )}
      {children}
    </div>
  );
}

/**
 * The character's face in a small round frame, beside a few words of hers by the quiz card (her
 * whispered hint, her line on a right answer): the picture of her portrait in the scene's outfit,
 * cropped to the head (character-portrait.css). Decorative: her name is written beside it.
 */
export function CharacterFace({ characterId, emotion, sceneId, cityId, costume, fixed = false }: {
  characterId: string;
  emotion?: string;
  sceneId?: string;
  cityId?: string;
  /** The outfit to show (the SNS's icon: progression/story.json `iconCostume`), over the scene's and the worn one. */
  costume?: string;
  /** Never the outfit the player chose for her (the SNS's icon is the person's own, fixed: 2026-11-26). */
  fixed?: boolean;
}) {
  const character = characters.find((item) => item.id === characterId);
  const wornNow = useWornCostume();
  const worn = fixed ? undefined : wornNow;
  const selection = useMemo(
    () => character ? resolveCharacterCostume(character, catalog.wardrobe, { sceneId, cityId, worn, costume }) : {},
    [character, sceneId, cityId, worn, costume],
  );
  if (!character) return null;
  const image = characterImage(character, { ...selection, emotion });
  const neutral = characterImage(character, { ...selection, emotion: "neutral" });
  // The outfit's own face frame (characters.json `face`, from its moving picture's eyes): her face fills the circle
  // wherever the outfit's picture puts her head; without one, the frame of character-portrait.css.
  const frame = characterFaceFrame(character, selection);
  return (
    <span className="character-face" aria-hidden="true">
      <CharacterImage path={image} neutralPath={neutral} imageStyle={frame ? faceFrameStyle(frame) : undefined} />
    </span>
  );
}

/**
 * The character's whole standing picture in a box its caller places and sizes (the mini-game's bowler at the far end of
 * the pitch): the scene's outfit, without a placement of its own or breathing. Decorative.
 */
export function CharacterFigure({ characterId, emotion, sceneId, cityId }: {
  characterId: string;
  emotion?: string;
  sceneId?: string;
  cityId?: string;
}) {
  const character = characters.find((item) => item.id === characterId);
  const worn = useWornCostume();
  const selection = useMemo(
    () => character ? resolveCharacterCostume(character, catalog.wardrobe, { sceneId, cityId, worn }) : {},
    [character, sceneId, cityId, worn],
  );
  if (!character) return null;
  const image = characterImage(character, { ...selection, emotion });
  const neutral = characterImage(character, { ...selection, emotion: "neutral" });
  return (
    <span className="character-figure" aria-hidden="true">
      <CharacterImage path={image} neutralPath={neutral} />
    </span>
  );
}

/**
 * A character's picture. A new expression (or outfit) replaces the one on screen only once its file has loaded and
 * decoded (src/media/preload.ts loadPicture; one the background loading has made ready goes up at once): until then the
 * last picture stays up, so the figure never goes blank while a file arrives. A file that cannot be shown falls back to
 * the neutral picture, then to `fallback` or the placeholder.
 */
/**
 * The plain figure shown while a portrait has no picture: one grey for everyone (2026-11-28 user decision: white and
 * grey only). --ds-gray-3.
 */
const PLACEHOLDER_FILL = GRAY[3];

function CharacterImage({ path, neutralPath, fallback, onImageError, breathOf, imageStyle }: {
  path: string | null;
  neutralPath: string | null;
  /** Where the picture sits in its box (CharacterFace's face frame), over its stylesheet's. */
  imageStyle?: CSSProperties;
  fallback?: ReactNode;
  onImageError?: (path: string) => void;
  /** A standing portrait's character: its picture breathes (character-portrait.css). */
  breathOf?: string;
}) {
  const [failedPaths, setFailedPaths] = useState<string[]>([]);
  // Read once as the picture is first put up (scene-atmosphere.ts portraitBreath): the same <img> takes each new
  // expression, so the breath goes on through a change.
  const [breath] = useState(() => {
    if (breathOf === undefined) return undefined;
    const { durationMs, delayMs } = portraitBreath(breathOf, typeof performance === "undefined" ? 0 : performance.now());
    return { animationDuration: `${durationMs}ms`, animationDelay: `${delayMs}ms` };
  });
  const candidate = [path, neutralPath].find((item) => item && !failedPaths.includes(item)) ?? null;
  // The picture on screen: the first at once (nothing to keep up yet), each later one once it is ready.
  const [shown, setShown] = useState(candidate);
  const reportError = useRef(onImageError);
  useEffect(() => { reportError.current = onImageError; });
  const fail = (failed: string) => {
    reportError.current?.(failed);
    setFailedPaths((list) => list.includes(failed) ? list : [...list, failed]);
  };
  useEffect(() => {
    if (candidate === shown) return;
    // Nothing worth keeping up (no picture, or one whose file failed), or the next is ready: it goes up at once.
    if (!candidate || !shown || failedPaths.includes(shown) || pictureReady(candidate)) {
      setShown(candidate);
      return;
    }
    let current = true;
    loadPicture(candidate).then(() => {
      if (current) setShown(candidate);
    }, () => {
      if (current) fail(candidate);
    });
    return () => { current = false; };
  }, [candidate, shown, failedPaths]);
  // A figure on stage is what the scene is about: fetched before the music and the ambience streaming meanwhile.
  if (shown) return (
    <img src={served(shown)} alt="" fetchPriority="high" style={imageStyle ? { ...breath, ...imageStyle } : breath}
      onError={() => fail(shown)} />
  );
  if (fallback) return fallback;
  // Deliberately abstract placeholder, not a final character design.
  return <svg viewBox="0 0 240 360" role="presentation" focusable="false" style={breath}>
    <ellipse cx="120" cy="350" rx="88" ry="8" fill={GRAY[1]} opacity=".15" />
    <path d="M42 350v-81c0-48 30-73 78-73s78 25 78 73v81" fill={PLACEHOLDER_FILL} />
    <path d="M92 187h56v34H92z" fill={PLACEHOLDER_FILL} />
    <ellipse cx="120" cy="130" rx="48" ry="61" fill={PLACEHOLDER_FILL} />
    <path d="M102 127v4m36-4v4m-25 20q7 4 14 0" fill="none" stroke={GRAY[6]} opacity=".8" strokeWidth="3" strokeLinecap="round" />
    <path d="M86 218l34 31 34-31" fill="none" stroke={GRAY[6]} opacity=".4" strokeWidth="3" />
  </svg>;
}
