import { createContext, useContext, useEffect, useLayoutEffect, useRef, useState, type ComponentPropsWithoutRef, type Ref, type RefObject } from "react";
import { getAlbumImage } from "../content";
import { photoShowsLarge, type StoryPhoto } from "../content/tags";
import { playCue, useSceneFastForward } from "../audio/sound-effects";
import { CardFlight } from "./ItemShow";
import type { Box } from "./item-show";
import { DIALOGUE_WINDOW_ATTRIBUTE } from "./DialogueText";
import { printPlace } from "./photo-place";
import "./photo-show.css";
import { served } from "./served";

// A line's `# photo:` shown on the scene (2026-11-12; the default since 2026-11-25, `# photo_show: small` keeps it to the
// small card): the picture on its pane of glass, smaller than the scene (2026-11-28 user decision: the photo goes with
// the line, as a part of the words, not a turn of its own before them), right above the dialogue window, while its line
// is on screen; the line writes itself on and reads on as any other, and a tap anywhere reads on. A photo just put in
// the album flies into 「旅の記録」 as its line goes (PhotoShowFlight, drawn by JourneyHud). Presentation only, on every
// reading of the line: the album takes the photo once (src/domain/album.ts). The photo card's status region
// (AlbumPhotoNotice) says the photo is taken.

/**
 * What GameApp tells the prints: the photo the player's last action has just put in the album (`fresh`; its print is
 * taken: a flash, the album sound unless `sound` is false, and it develops), and the stamp of a photo of the album (its
 * place and 「n日目 hh:mm」), which the print shows under its caption. `held`: the episode's title card or a ride's art
 * covers the screen, so the print waits and comes once it has gone (a photo just taken is taken then).
 */
export type PhotoShowCue = {
  fresh?: { imageId: string; sound: boolean };
  stampOf?: (imageId: string) => string | undefined;
  held?: boolean;
};
export const PhotoShowContext = createContext<PhotoShowCue>({});

/** Where the print on screen is (its box in the window, without its coming-in tilt and scale): its flight starts there. */
let shownPrint: { imageId: string; box: Box } | null = null;

/** The photo whose print was on screen last, if it is `imageId` (GameApp: the print that flies into 「旅の記録」 as its line goes). */
export const shownPrintOf = (imageId: string): Box | undefined => (shownPrint?.imageId === imageId ? shownPrint.box : undefined);

/**
 * The line's photo (`photo`, the frame's) on the scene, unless the line keeps it small: over the portraits and right
 * above the dialogue window. Not while 高速送り runs past the line (a line it stops at shows it), nor while the episode's
 * title card or a ride's art covers the screen.
 */
export function PhotoShowLayer({ photo }: { photo?: StoryPhoto }) {
  const fast = useSceneFastForward();
  const { held } = useContext(PhotoShowContext);
  const image = photoShowsLarge(photo) ? getAlbumImage(photo.imageId) : undefined;
  // 高速送り took the print away: it has no place to fly from.
  useEffect(() => {
    if (fast) shownPrint = null;
  }, [fast]);
  if (!image || !photo || fast || held) return null;
  return <PhotoPrint key={image.id} imageId={image.id} path={image.path} caption={photo.caption} />;
}

/** How far the talk goes down for the print (set on the scene; conversation.css takes it from the room under the window). */
const TALK_DROP = "--photo-drop";

/**
 * How a print too short of room keeps its picture at least a small picture's height (--ds-size-6): its margin first
 * without the stamp (the place and time the header shows too), then without its words.
 */
const PRINT_FITS = [undefined, "caption", "bare"] as const;

/**
 * Keeps the print above the talk, as large as over a line without choices (2026-11-29 user decision): the room it has
 * (`--photo-room`, from where the print may begin under the header down to the window's top, as if no choices stood
 * there), the talk taken down into the room under its window as far as the print needs (`--photo-drop` on the scene;
 * none where a line's card hangs there), the picture smaller only by what still does not fit (`--photo-fit`; on a short
 * screen its margin's words go first, PRINT_FITS), and the room under the print (`--photo-bottom`, from the layer's foot
 * to the talk's top). In px, measured as the talk grows or moves (a line's cards under it, its choices above it), as the
 * picture loads and as the screen changes. A scene without a window keeps the print at its foot. A line's exhibit
 * (ExhibitShow.tsx, 2026-12-13) keeps its frame above the window the same way (its `printRef` the frame, PRINT_FITS its words).
 */
export function useAboveWindow(layerRef: RefObject<HTMLDivElement | null>, printRef: RefObject<HTMLElement | null>) {
  useLayoutEffect(() => {
    const layer = layerRef.current;
    const scene = layer?.parentElement;
    const print = printRef.current;
    const picture = print?.querySelector("img");
    if (!layer || !scene || !print || !picture) return;
    const measure = () => {
      // Measured with the talk where it stands and the print whole, its picture as large as it may be.
      scene.style.setProperty(TALK_DROP, "0px");
      layer.style.removeProperty("--photo-fit");
      delete print.dataset.fit;
      const box = layer.getBoundingClientRect();
      const style = getComputedStyle(layer);
      const printTop = box.top + (Number.parseFloat(style.paddingTop) || 0);
      const gap = Number.parseFloat(style.getPropertyValue("--ds-space-2")) || 0;
      const least = Number.parseFloat(style.getPropertyValue("--ds-size-6")) || 0;
      const talk = scene.querySelector(`[${DIALOGUE_WINDOW_ATTRIBUTE}]`);
      const talkBox = talk?.getBoundingClientRect();
      const shown = talk && talkBox && talkBox.height > 0 ? { talk, box: talkBox } : undefined;
      const talkTop = shown ? shown.box.top : box.bottom;
      const pane = shown?.talk.querySelector(":scope > .vn-window")?.getBoundingClientRect();
      const card = shown?.talk.querySelector(".line-cards")?.getBoundingClientRect();
      const lowest = Math.max(pane?.bottom ?? talkTop, card && card.height > 0 ? card.bottom : 0);
      const roomBelow = shown && pane ? shown.box.bottom - lowest : 0;
      layer.style.setProperty("--photo-room", `${Math.max(0, Math.round((pane?.top ?? talkTop) - printTop))}px`);
      // The talk down as far as the whole print needs; again where its choices, which scrolled in a shorter room, grow
      // back into the room it leaves.
      let drop = 0;
      let droppedTop = talkTop;
      for (let tries = 0; tries < 3; tries++) {
        const more = printPlace({ printTop, printHeight: print.offsetHeight, talkTop: droppedTop, roomBelow: roomBelow - drop, gap }).drop;
        if (!more) break;
        drop += more;
        scene.style.setProperty(TALK_DROP, `${drop}px`);
        droppedTop = shown ? shown.talk.getBoundingClientRect().top : talkTop;
      }
      layer.style.setProperty("--photo-bottom", `${Math.max(0, Math.round(box.bottom - droppedTop))}px`);
      // Still over the talk: the picture smaller by as much, again while its margin's words wrap more. Not before the
      // picture has its size (its load measures again).
      if (!picture.complete || !picture.naturalHeight) return;
      const overTalk = () => printPlace({ printTop, printHeight: print.offsetHeight, talkTop: droppedTop, roomBelow: 0, gap }).over;
      for (const fit of PRINT_FITS) {
        if (fit) print.dataset.fit = fit;
        layer.style.removeProperty("--photo-fit");
        for (let over = overTalk(), tries = 0; over > 0 && tries < 4; over = overTalk(), tries++)
          layer.style.setProperty("--photo-fit", `${Math.max(0, picture.offsetHeight - over)}px`);
        if (picture.offsetHeight >= least) break;
      }
    };
    measure();
    // Later changes are measured on the next frame: the talk's own size changes with its going down.
    let frame = 0;
    const later = () => {
      cancelAnimationFrame(frame);
      frame = requestAnimationFrame(measure);
    };
    const observer = new ResizeObserver(later);
    observer.observe(layer);
    observer.observe(print);
    const talk = scene.querySelector(`[${DIALOGUE_WINDOW_ATTRIBUTE}]`);
    if (talk) observer.observe(talk);
    picture.addEventListener("load", measure);
    return () => {
      cancelAnimationFrame(frame);
      observer.disconnect();
      picture.removeEventListener("load", measure);
      scene.style.removeProperty(TALK_DROP);
    };
  }, [layerRef, printRef]);
}

function PhotoPrint({ imageId, path, caption }: { imageId: string; path: string; caption?: string }) {
  const { fresh, stampOf } = useContext(PhotoShowContext);
  // Taken now (read once, as the print appears): a re-reading of the line, a load's scene, shows the print as it is.
  const [taken] = useState(() => fresh?.imageId === imageId);
  const stamp = stampOf?.(imageId);
  const layer = useRef<HTMLDivElement>(null);
  const ref = useRef<HTMLElement>(null);
  useAboveWindow(layer, ref);
  useEffect(() => {
    if (taken && fresh?.sound) playCue("album_photo");
  // Once, as the print appears.
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);
  useLayoutEffect(() => {
    const element = ref.current;
    if (!element) return;
    const measure = () => {
      // Its own size about the middle it shows (the tilt and the coming-in scale left out).
      const rect = element.getBoundingClientRect();
      const width = element.offsetWidth;
      const height = element.offsetHeight;
      shownPrint = { imageId, box: { left: rect.left + rect.width / 2 - width / 2, top: rect.top + rect.height / 2 - height / 2, width, height } };
    };
    measure();
    // Its size and place change with its picture's loading and with the window it keeps above.
    const observer = new ResizeObserver(measure);
    observer.observe(element);
    window.addEventListener("resize", measure);
    return () => {
      observer.disconnect();
      window.removeEventListener("resize", measure);
    };
  }, [imageId]);
  return <div ref={layer} className="photo-show-layer" data-testid="photo-show" data-taken={taken || undefined}>
    <PrintBody ref={ref} path={path} caption={caption} stamp={stamp} />
    {taken && <span className="photo-show-flash" aria-hidden="true" />}
  </div>;
}

type PrintProps = Omit<ComponentPropsWithoutRef<"figure">, "children" | "className"> & { "data-testid"?: string };

/** The print itself: the picture in its white frame, the caption written in the margin under it, and its stamp. */
function PrintBody({ ref, path, caption, stamp, ...props }: PrintProps & { ref?: Ref<HTMLElement>; path: string; caption?: string; stamp?: string }) {
  return <figure className="photo-print" ref={ref} {...props}>
    <img src={served(path)} alt="" decoding="async" />
    {(caption || stamp) && <figcaption className="photo-print-margin">
      {caption && <span className="photo-print-caption">{caption}</span>}
      {stamp && <span className="photo-print-stamp">{stamp}</span>}
    </figcaption>}
  </figure>;
}

/** The box of the header's 「旅の記録」 (its 📱), where a print flies in. */
const recordsBox = (): DOMRect | undefined =>
  document.querySelector<HTMLElement>(".journey-hud [data-testid='hud-records']")?.getBoundingClientRect();

/** A photo just taken whose print has just gone (GameApp): where the print was, to fly from. */
export type PrintFlight = { key: number; imageId: string; caption?: string; box: Box };

/**
 * The print of a photo just taken that has just gone with its line (GameApp), in the header's own layer over the screen: from where it was, it
 * shrinks and flies to where the album is, 「旅の記録」 (`toRecords`: the header shows it; 2026-11-29, also over a talk),
 * or else it fades where it was. Fading only under reduced motion (photo-show.css).
 */
export function PhotoShowFlight({ flight, toRecords }: { flight: PrintFlight; toRecords: boolean }) {
  const image = getAlbumImage(flight.imageId);
  if (!image) return null;
  return <CardFlight box={flight.box} toBag={toRecords} target={recordsBox} className="photo-print photo-print-leaving">
    <img src={served(image.path)} alt="" decoding="async" />
    {flight.caption && <span className="photo-print-margin"><span className="photo-print-caption">{flight.caption}</span></span>}
  </CardFlight>;
}
