import { lazy, useState, type ComponentProps } from "react";
import type { GameState } from "../domain/game";
import { isJourneyComplete } from "../domain/city-travel";
import { LazyDialog } from "../components/LazyDialog";
import { Modal, ModalTitle } from "../components/Modal";
import type { ReadSkip } from "../components/read-skip";
import { EndRollDialog } from "../features/journey/JourneyMoments";
import { endRollOf } from "../features/journey/journey-moments";
import { KeptMemoryContents } from "../features/journey/JourneyMemories";
import { journeyNumbers } from "../features/journey/journey-numbers";
import { showsMissedPhotos } from "../features/journey/album-pages";
import { loadJourneyMemory, type MemoryLoad, type StorageLike } from "../persistence";
import type { useSeenMarks } from "./useSeenMarks";

import { t } from "../i18n";
// Dialogs opened from a button, each its own file, loaded when first opened (the title page and the scenes do not need
// them; LazyDialog shows nothing while one loads and says so if it cannot be loaded).
const TravelLogDialog = lazy(() => import("../features/journey/TravelLog").then((module) => ({ default: module.TravelLogDialog })));
const MusicRoom = lazy(() => import("../features/journey/MusicRoom").then((module) => ({ default: module.MusicRoom })));
const MiniGameCollection = lazy(() => import("../features/journey/MiniGameCollection").then((module) => ({ default: module.MiniGameCollection })));

/**
 * 旅の記録 (2026-11-19: 旅の記録 and アルバム made one; TravelLog.tsx) and what opens over it (GameApp): 旅の音楽室 and
 * ミニゲーム集 beside it, the journey kept as 旅の思い出 (2026-11-19; JourneyMemories.tsx) and their own dialogs.
 */
export function useRecords(storage: StorageLike) {
  const [open, setOpen] = useState(false);
  // 旅の思い出: the journey kept when 「もう一度この旅を」 started this one, read as 旅の記録 opens; its own dialog over 旅の記録
  // (`keptOpen`), whose 旅の記録, music room and end roll show it, not the game.
  const [keptMemory, setKeptMemory] = useState<MemoryLoad | null>(null);
  const [keptOpen, setKeptOpen] = useState(false);
  const [keptEndRoll, setKeptEndRoll] = useState(false);
  // The kept journey's own 旅の記録, over its 旅の思い出.
  const [keptLogOpen, setKeptLogOpen] = useState(false);
  const keptGame = keptOpen && keptMemory?.status === "loaded" ? keptMemory.state : null;
  function closeKept() {
    setKeptOpen(false);
    setKeptLogOpen(false);
  }
  // The post 旅の記録 opens on (the night screen's SNS card), none from the menu.
  const [post, setPost] = useState<string | null>(null);
  function openRecords(postId: string | null = null) {
    setKeptMemory(loadJourneyMemory(storage));
    setPost(postId);
    setOpen(true);
  }
  // 旅の音楽室 (MusicRoom.tsx): open, and the track it plays (the screen's own music again once it stops or closes).
  const [musicRoom, setMusicRoom] = useState(false);
  const [roomTrack, setRoomTrack] = useState<string | null>(null);
  // ミニゲーム集 (MiniGameCollection.tsx; 2026-11-20): beside 旅の音楽室 once the journey is over.
  const [miniGamesOpen, setMiniGamesOpen] = useState(false);
  return {
    open, setOpen, keptMemory, keptOpen, setKeptOpen, keptEndRoll, setKeptEndRoll, keptLogOpen, setKeptLogOpen, keptGame, closeKept,
    post, openRecords, musicRoom, setMusicRoom, roomTrack, setRoomTrack, miniGamesOpen, setMiniGamesOpen,
  };
}

/**
 * The dialogs of useRecords. 旅の音楽室, ミニゲーム集 beside 旅の記録 and the credit roll (rewards once the journey is over;
 * 2026-11-20, the room 2026-11-25) and the journey kept as 旅の思い出 (2026-11-19) open over it and close back to it;
 * 旅の数字 (2026-11-13) at its foot counts up as it opens.
 */
export function RecordsDialogs({ records, game, learnedWords, reduceMotion, seen, onLike, onEndRoll, isRead, bgmOn, voiceOn, collectionPlay }: {
  records: ReturnType<typeof useRecords>;
  game: GameState | null;
  /** This device's words of the country in this journey (旅の数字 counts them). */
  learnedWords: readonly string[];
  reduceMotion: boolean;
  seen: ReturnType<typeof useSeenMarks>;
  onLike: (postId: string) => void;
  onEndRoll: () => void;
  isRead: ReadSkip["isRead"];
  bgmOn: boolean;
  voiceOn: boolean;
  collectionPlay: ComponentProps<typeof MiniGameCollection>["play"];
}) {
  const { keptMemory, keptGame, closeKept } = records;
  const closeMusicRoom = () => { records.setMusicRoom(false); records.setRoomTrack(null); };
  return <>
    {records.open && game && <LazyDialog onClose={() => records.setOpen(false)}>
      <TravelLogDialog game={game} onClose={() => records.setOpen(false)}
        photosNew={seen.albumNew} onPhotosShown={() => seen.see("album", seen.albumIds)}
        sns={{ isNew: seen.snsNewIds.length > 0, newIds: new Set(seen.snsNewIds), openPostId: records.post ?? undefined,
          onShown: () => seen.see("sns", seen.snsIds),
          onLike }}
        numbers={journeyNumbers(game, learnedWords)} reduceMotion={reduceMotion}
        missedPhotos={showsMissedPhotos(game, keptMemory?.status === "loaded")}
        extras={<>
          {isJourneyComplete(game) && <div className="records-extras">
            <button type="button" className="secondary is-small" data-testid="music-room-open"
              onClick={() => records.setMusicRoom(true)}>{t("旅の音楽室")}</button>
            <button type="button" className="secondary is-small" data-testid="minigame-collection-open"
              onClick={() => records.setMiniGamesOpen(true)}>{t("ミニゲーム集")}</button>
            <button type="button" className="secondary is-small" onClick={() => onEndRoll()}>
              {t("エンドロールを見る")}</button>
          </div>}
          {keptMemory?.status === "loaded" && <button type="button" className="secondary is-small records-kept" data-testid="kept-memory-open"
            onClick={() => records.setKeptOpen(true)}>{t("前の旅の思い出")}</button>}
        </>}
        />
    </LazyDialog>}
    {records.keptOpen && keptGame && <Modal labelledBy="kept-memory-title" onClose={closeKept} closeOnBackdrop>
      <ModalTitle id="kept-memory-title" onClose={closeKept}>{t("前の旅の思い出")}</ModalTitle>
      <KeptMemoryContents playerName={keptGame.playerName} heroineName={keptGame.heroineName}
        numbers={journeyNumbers(keptGame, learnedWords)} reduceMotion={reduceMotion}
        views={{ onEndRoll: () => records.setKeptEndRoll(true), onMusicRoom: () => records.setMusicRoom(true), onMiniGames: () => records.setMiniGamesOpen(true),
          onRecords: () => records.setKeptLogOpen(true) }} />
    </Modal>}
    {records.keptEndRoll && keptGame && <EndRollDialog roll={endRollOf(keptGame)} numbers={journeyNumbers(keptGame, learnedWords)}
      reduceMotion={reduceMotion} onClose={() => records.setKeptEndRoll(false)} />}
    {records.musicRoom && game && <LazyDialog onClose={closeMusicRoom}>
      <MusicRoom game={keptGame ?? game} isRead={isRead} playing={records.roomTrack} onPlay={records.setRoomTrack}
        bgmOn={bgmOn} voiceOn={voiceOn}
        onClose={closeMusicRoom} />
    </LazyDialog>}
    {records.miniGamesOpen && game && <LazyDialog onClose={() => records.setMiniGamesOpen(false)}>
      <MiniGameCollection game={keptGame ?? game} play={collectionPlay} onClose={() => records.setMiniGamesOpen(false)} />
    </LazyDialog>}
    {records.keptLogOpen && keptGame && <LazyDialog onClose={() => records.setKeptLogOpen(false)}>
      <TravelLogDialog game={keptGame} missedPhotos={showsMissedPhotos(keptGame, true)} onClose={() => records.setKeptLogOpen(false)}
        numbers={journeyNumbers(keptGame, learnedWords)} reduceMotion={reduceMotion} />
    </LazyDialog>}
  </>;
}
