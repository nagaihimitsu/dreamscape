import { createContext, useContext, useEffect, useRef, useState } from "react";
import { exhibits, tourismAssets } from "../content";
import type { LineExhibit } from "../content/exhibits";
import { useSceneFastForward } from "../audio/sound-effects";
import { focusBox, focusRegion, INITIAL_VIEW } from "../features/tourism/viewport";
import { PhotoShowContext, useAboveWindow } from "./PhotoShow";
import "./exhibit-show.css";
import { served } from "./served";
import { t } from "../i18n";

// A line's `# exhibit:` on the scene (旅の展示室, 2026-12-13 user decision: above the dialogue window, large, in a frame of
// frosted glass with a short text under it; a tap to see it larger and look at its details; the part to show outlined;
// told apart at a glance from the album's white-edged print): the exhibit's picture in a frame of frosted glass, right above the dialogue
// window where a line's photo would be (useAboveWindow), its name, where it is shown and the note on the picture under it
// (the note too: 2026-12-13 user decision 「出す」), and the part the line
// points at (`# exhibit_focus:`) outlined, the picture moving in to it in the frame (2026-12-16 user decision 「すべておすすめで」:
// the whole first, then a glide to the part; to the next line's part as it changes; back to the whole on a line with no part. It
// stands for a small animation: one picture follows what is being told). It stays up over the next lines that show the same exhibit. A press on the frame
// opens it larger (`onOpen`: GameApp's ExhibitEntryDialog, which zooms); a tap anywhere else reads on. Presentation only,
// on every reading of the line: 旅の展示室 takes the exhibit once (src/domain/exhibits.ts).

/** What a press on an exhibit's frame does (GameApp): open it larger, with the part the line points at. */
export const ExhibitShowContext = createContext<{ onOpen?: (shown: LineExhibit) => void }>({});

/**
 * The picture in its frame as one unit each way: it fills the frame, so a part (fractions of the picture) and the view (an
 * exhibit opened larger's focusRegion and focusBox, the same moving in) are fractions of the frame.
 */
const UNIT = { width: 1, height: 1 };

/** The outline of a part as CSS places it over the frame (fractions of the frame as percentages). */
const boxStyle = (box: ReturnType<typeof focusBox>) => ({
  left: `${box.left * 100}%`, top: `${box.top * 100}%`, width: `${box.width * 100}%`, height: `${box.height * 100}%`,
});

/**
 * The line's exhibit (`exhibit`, the frame's) on the scene, over the portraits and right above the dialogue window. Not
 * while 高速送り runs past the line (a line it stops at shows it), nor while the episode's title card or a ride's art covers
 * the screen.
 */
export function ExhibitShowLayer({ exhibit }: { exhibit?: LineExhibit }) {
  const fast = useSceneFastForward();
  const { held } = useContext(PhotoShowContext);
  const shown = exhibit && exhibits.find((item) => item.id === exhibit.id);
  const photo = shown && tourismAssets.find((asset) => asset.id === shown.imageId);
  if (!exhibit || !shown || !photo || fast || held) return null;
  return <ExhibitFrame key={shown.id} exhibit={exhibit} name={shown.nameJa} place={shown.placeJa} note={shown.photoNoteJa}
    path={photo.path} alt={photo.altJa} />;
}

function ExhibitFrame({ exhibit, name, place, note, path, alt }: {
  exhibit: LineExhibit; name: string; place: string; note?: string; path: string; alt: string;
}) {
  const { onOpen } = useContext(ExhibitShowContext);
  const layer = useRef<HTMLDivElement>(null);
  const frame = useRef<HTMLButtonElement>(null);
  useAboveWindow(layer, frame);
  // The whole first: the glide to the part starts once the frame is on the screen (two frames, as an exhibit opened larger).
  const [aimed, setAimed] = useState(false);
  useEffect(() => {
    let next = requestAnimationFrame(() => { next = requestAnimationFrame(() => setAimed(true)); });
    return () => cancelAnimationFrame(next);
  }, []);
  const view = exhibit.focus && aimed ? focusRegion(exhibit.focus, UNIT, UNIT) : INITIAL_VIEW;
  const box = exhibit.focus && focusBox(exhibit.focus, view, UNIT, UNIT);
  return <div ref={layer} className="ds-show-layer" data-testid="exhibit-show">
    <button ref={frame} type="button" className="ds-glass ds-pane exhibit-show-frame" data-testid={`exhibit-show-${exhibit.id}`}
      aria-label={t("{name}を大きく見る", { name })} onClick={() => onOpen?.(exhibit)}>
      <span className="exhibit-show-picture" data-scale={view.scale}>
        <span className="exhibit-show-zoom"
          style={{ transform: `translate(${view.x * 100}%, ${view.y * 100}%) scale(${view.scale})` }}>
          <img src={served(path)} alt={alt} decoding="async" />
        </span>
        {box && <span className="exhibit-focus" style={boxStyle(box)} aria-hidden="true" />}
      </span>
      <span className="exhibit-show-words">
        <span className="exhibit-show-name">{name}</span>
        <span className="exhibit-show-place">{place}</span>
        {note && <span className="exhibit-show-note" data-testid="exhibit-show-note">{`（${note}）`}</span>}
      </span>
    </button>
  </div>;
}
