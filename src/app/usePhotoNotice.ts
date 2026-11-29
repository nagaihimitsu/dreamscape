import { useEffect, useLayoutEffect, useMemo, useState } from "react";
import type { GameState } from "../domain/game";
import { photoTaken } from "../domain/album";
import { photoShowsLarge } from "../content/tags";
import { playCue } from "../audio/sound-effects";
import { shownPrintOf, type PhotoShowCue, type PrintFlight } from "../components/PhotoShow";
import { ITEM_LEAVE_MS } from "../components/item-show";
import { lineFrameOnScreen } from "../features/learning/local-words";
import { albumPages } from "../features/journey/album-pages";
import { journeyAlbumContent } from "../features/journey/journey-moments";
import { ALBUM_PHOTO_NOTICE_MS, FIRST_ALBUM_PHOTO_NOTICE_MS, type AlbumPhotoNoticeState } from "../features/journey/AlbumPhotoNotice";
import { useItemShowLeave } from "./useItemShowLeave";

type LineFrame = ReturnType<typeof lineFrameOnScreen>;

/**
 * 「写真の札」 (AlbumPhotoNotice): the photo the player's last action put in the album (GameApp's commit listener calls
 * `taken`), for a few seconds, and the print of a photo shown large on the scene (PhotoShowLayer) as its line goes.
 * `lineFrame`: the line on screen; `covered`: the title card or a ride's art covers the screen (a large photo waits under
 * it, and so does the card); `conversation`: a story scene is on screen (the card goes with it); `replaced`: GameApp's count
 * of loads and Debug's returns (a print takes no flight for what they bring).
 */
export function usePhotoNotice({ game, lineFrame, covered, conversation, replaced }: {
  game: GameState | null;
  lineFrame: LineFrame;
  covered: boolean;
  conversation: boolean;
  replaced: number;
}) {
  const [photoNotice, setPhotoNotice] = useState<AlbumPhotoNoticeState | null>(null);
  /**
   * A line's # photo: just put a photo in the album: its card, and its sound unless the line is quiet or rings its own
   * # se: (and not during 高速送り: playCue). A photo shown large (2026-11-25: the default) rings album_photo as its print
   * appears (PhotoShow.tsx; no shutter sound, 2026-11-27), the small card at once. A load or a new game is no action, so it never shows what they bring.
   */
  function taken(previous: GameState, next: GameState) {
    const photo = photoTaken(previous, next);
    if (!photo) return;
    const line = lineFrameOnScreen(next);
    const large = photoShowsLarge(line?.photo);
    const sound = !line?.quiet && !line?.seId;
    setPhotoNotice((last) => ({ id: (last?.id ?? 0) + 1, photo, first: next.album.length === 1, fromLarge: large, sound }));
    if (sound && !large) playCue("album_photo");
  }
  // A large photo (PhotoShowLayer) waits under the title card or a ride's art, and comes (taken then) once it has gone.
  const photoHeld = covered;
  // A photo shown on the scene (PhotoShowLayer; the default since 2026-11-25) has its card only once its line has gone:
  // the journey's first comes from the picture (with where the album is), any other flies as a print into ≡メニュー
  // (PhotoShowFlight) and its card is only said. The card goes after its few seconds, or with the story scene it was
  // shown over.
  const linePhoto = lineFrame?.photo;
  const largePhotoId = photoShowsLarge(linePhoto) ? linePhoto.imageId : undefined;
  const printLeave = useItemShowLeave(largePhotoId, undefined, replaced);
  const [printFlight, setPrintFlight] = useState<PrintFlight | null>(null);
  // Read before paint as the print goes with its line: whether its print was on screen (高速送り may have run past it) and is
  // the photo just taken (a line read again only takes its print away).
  useLayoutEffect(() => {
    if (!printLeave) return;
    const notice = photoNotice?.photo.imageId === printLeave.itemId ? photoNotice : null;
    if (!notice) return;
    const box = shownPrintOf(printLeave.itemId);
    if (!box || !notice.first) setPhotoNotice((last) => (last?.id === notice.id ? { ...last, fromLarge: !!box, flown: !!box } : last));
    if (box && !notice.first) setPrintFlight({ key: printLeave.key, imageId: printLeave.itemId, caption: notice.photo.caption, box });
  // Once for each print's leaving (the notice as it is then).
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [printLeave?.key]);
  const printFlightKey = printFlight?.key;
  useEffect(() => {
    if (printFlightKey === undefined) return;
    const timer = window.setTimeout(() => setPrintFlight((last) => (last?.key === printFlightKey ? null : last)), ITEM_LEAVE_MS);
    return () => window.clearTimeout(timer);
  }, [printFlightKey]);
  // What the prints are told (PhotoShowContext): the photo just taken, and each photo's stamp, its place and time.
  const album = game?.album;
  const albumCityId = game?.currentCityId;
  const photoShowCue = useMemo<PhotoShowCue>(() => ({
    held: photoHeld,
    fresh: photoNotice ? { imageId: photoNotice.photo.imageId, sound: !!photoNotice.sound } : undefined,
    stampOf: (imageId) => {
      const record = album?.find((photo) => photo.imageId === imageId);
      const view = record && albumCityId ? albumPages([record], journeyAlbumContent(albumCityId))[0]?.photos[0] : undefined;
      return view && `${view.placeJa} · ${view.whenJa}`;
    },
  }), [photoNotice, album, albumCityId, photoHeld]);
  const shownPhotoNotice = photoNotice && photoNotice.photo.imageId !== largePhotoId && !covered ? photoNotice : null;
  const shownPhotoNoticeId = shownPhotoNotice?.id;
  useEffect(() => {
    if (!shownPhotoNotice) return;
    const timer = window.setTimeout(() => setPhotoNotice(null), shownPhotoNotice.first ? FIRST_ALBUM_PHOTO_NOTICE_MS : ALBUM_PHOTO_NOTICE_MS);
    return () => window.clearTimeout(timer);
  // Once a card shows: its timer runs from then.
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [shownPhotoNoticeId]);
  useEffect(() => {
    if (!conversation) setPhotoNotice(null);
  }, [conversation]);
  /** A load can bring back the same scene: its photo card is not shown again. */
  const clear = () => setPhotoNotice(null);
  return { taken, clear, shownPhotoNotice, printFlight, photoShowCue };
}
