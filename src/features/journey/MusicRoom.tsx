import { inEnglish, t } from "../../i18n";
import { useId, useMemo, useRef, useState } from "react";
import { cityContents, scenes } from "../../content";
import sceneAudioJson from "../../content/generated/scene-audio.json";
import type { SceneEntry } from "../../content/scene-schemas";
import { getJourneyForCity } from "../../content/journeys";
import { sceneAudioSchema, type SceneAudio } from "../../content/scene-audio";
import { journeyMusicPlay, trackUseJa } from "../../audio/bgm";
import { Icon } from "../../components/icons";
import { Modal, ModalTitle } from "../../components/Modal";
import { useLineVoice, type LineVoiceState } from "../../components/useVoice";
import type { GameState } from "../../domain/game";
import { withNames } from "../romance/names";
import { heardTracks, heardVoices, sceneCompleted, sceneGroup, type RoomVoice } from "./music-room";
import { SCENE_NAMES } from "./scene-names";
import { visitedPlaceIdsIn } from "./visited-places";
import { cityReached } from "../../domain/round-trip";
import "./music-room.css";

/** content:build's index of the scenes' voices and tracks (scripts/scene-audio.ts); unreadable, the room is empty. */
const SCENE_AUDIO: SceneAudio = ((): SceneAudio => {
  const parsed = sceneAudioSchema.safeParse(sceneAudioJson as unknown);
  return parsed.success ? parsed.data : { schemaVersion: 1, stories: {} };
})();

/** The voice the room plays, through the game's own voice player (useVoice.ts): its setting and volume, the music halved. */
function VoicePlayback({ voiceId, onState }: { voiceId: string; onState: (state: LineVoiceState | null) => void }) {
  useLineVoice(voiceId, true, false, onState);
  return null;
}

type VoicePlay = { id: string; count: number; state: LineVoiceState | "stopped" };

/**
 * 旅の音楽室 (2026-11-13 user decision; rules in music-room.ts), opened from the top of 旅の記録 once the journey is over
 * (over it: closing goes back to it, 2026-11-14): the tracks
 * of the places visited and of the scenes completed, and the heroine's voiced lines of those scenes that this device has
 * read (`isRead`: read-skip's record, the one 高速送り reads; a branch not taken is not listed), with their text.
 * A track plays through the game's music player (GameApp asks for it: `playing`, `onPlay`), at 「BGMの大きさ」, with
 * no ambience; a voice through the voice player, at 「声の大きさ」. With 「BGMを流す」 or 「台詞の声を出す」 off its
 * buttons are off and say why. The track playing is named in the title bar, which stays at the top while the room
 * scrolls, with its 「止める」 (2026-11-14); the line keeps its height while nothing plays, so the list never moves under
 * the finger as a track starts. A dialog for viewing: 「× 閉じる」 in the title bar, a tap on the dimmed page around it,
 * or Esc. Closing the room gives the screen its own music back. Nothing is saved.
 */
export function MusicRoom({ game, isRead, playing, onPlay, bgmOn, voiceOn, onClose }: {
  game: GameState;
  /** Whether this device has read a line (read-skip.ts: GameApp's record; Debug's own in a Debug session). */
  isRead: (lineId: string) => boolean;
  /** The track the room plays now, or null. */
  playing: string | null;
  onPlay: (trackId: string | null) => void;
  bgmOn: boolean;
  voiceOn: boolean;
  onClose: () => void;
}) {
  const titleId = useId();
  const { tracks, voices } = useMemo(() => {
    const journey = getJourneyForCity(game.currentCityId);
    const cityIds = journey?.cities.map((city) => city.id) ?? [game.currentCityId];
    const reached = (cityId: string) => cityReached(game, cityId);
    const done = scenes.filter((scene) => sceneCompleted(scene, game, reached));
    const group = (scene: SceneEntry) => {
      const { key, labelJa } = sceneGroup(scene, SCENE_NAMES);
      return { key, labelJa: withNames(labelJa, game) };
    };
    // A visited place by its name; a city's hotel as 「…の宿」, as the voices' groups say it.
    const placeName = (placeId: string) => {
      const cityId = cityIds.find((id) => cityContents[id]?.travel.places.some((place) => place.id === placeId)) ?? game.currentCityId;
      return cityContents[cityId]?.travelSettings.hotelPlaceId === placeId ? t("{city}のホテル", { city: SCENE_NAMES.city(cityId) }) : SCENE_NAMES.place(cityId, placeId);
    };
    return {
      tracks: heardTracks({ play: journey ? journeyMusicPlay(journey.id) : null, visitedPlaceIds: cityIds.flatMap((cityId) => visitedPlaceIdsIn(game, cityId)),
        scenes: done, audio: SCENE_AUDIO, labelOf: trackUseJa, placeName,
        sceneLabel: (scene) => group(scene).labelJa }),
      // English play has no voices (2026-11-29 user decision).
      voices: inEnglish ? [] : heardVoices({ scenes: done, audio: SCENE_AUDIO, names: (text) => withNames(text, game), isRead, group }),
    };
  }, [game, isRead]);
  const [voice, setVoice] = useState<VoicePlay | null>(null);
  const voiceCount = useRef(0);
  function playVoice(line: RoomVoice) {
    voiceCount.current += 1;
    setVoice({ id: line.id, count: voiceCount.current, state: "busy" });
  }
  const voiceCountNow = voice?.count;
  const voiceState = (state: LineVoiceState | null) =>
    setVoice((last) => (last && last.count === voiceCountNow ? { ...last, state: state ?? "stopped" } : last));
  const playingLabel = tracks.find((track) => track.id === playing)?.labelJa;
  const voiceCountTotal = voices.reduce((sum, group) => sum + group.voices.length, 0);
  // The line under the title: what plays, with its 止める, or how to start one (readers hear the change from the status below).
  const nowPlaying = bgmOn && tracks.length > 0 && <p className="music-room-now">
    {playingLabel ? <>
      <Icon name="music" /><span className="music-room-now-label">{playingLabel}</span>
      <button type="button" className="secondary music-room-stop" aria-label={t("曲を止める")} onClick={() => onPlay(null)}>{t("止める")}</button>
    </> : <span className="music-room-now-idle">{t("曲を選ぶと、ここに出ます。")}</span>}
  </p>;
  return <Modal labelledBy={titleId} onClose={onClose} className="music-room" settlePresses closeOnBackdrop>
    <ModalTitle id={titleId} onClose={onClose} subline={nowPlaying}>{t("旅の音楽室")}</ModalTitle>
    <p className="fine-print">{t("旅で聞いた曲と、この端末で読んだ台詞の{name}の声を、もう一度聞けます。閉じると、元の曲に戻ります。", { name: game.heroineName })}</p>
    <section className="music-room-part" aria-labelledby={`${titleId}-tracks`}>
      <h3 id={`${titleId}-tracks`}>{t("曲（{count}）", { count: tracks.length })}</h3>
      {!bgmOn && <p className="fine-print">{t("設定の「BGMを流す」がオフなので、曲は流れません。")}</p>}
      {tracks.length ? <ul className="music-room-list">
        {tracks.map((track) => <li key={track.id}>
          <button type="button" className="music-room-item" aria-pressed={playing === track.id} disabled={!bgmOn}
            onClick={() => onPlay(playing === track.id ? null : track.id)}>
            <Icon name="music" /><span>{track.labelJa}</span>
          </button>
        </li>)}
      </ul> : <p>{t("まだ聞いた曲はありません。")}</p>}
    </section>
    <section className="music-room-part" aria-labelledby={`${titleId}-voices`}>
      <h3 id={`${titleId}-voices`}>{t("{name}の声（{count}）", { name: game.heroineName, count: voiceCountTotal })}</h3>
      {!voiceOn && <p className="fine-print">{t("設定の「台詞の声を出す」がオフなので、声は出ません。")}</p>}
      {voices.length ? voices.map((group) => <details key={group.key} className="music-room-group">
        <summary>{t("{label}（{count}）", { label: group.labelJa, count: group.voices.length })}</summary>
        <ul className="music-room-list">
          {group.voices.map((line) => <li key={line.id}>
            <button type="button" className="music-room-item is-voice" disabled={!voiceOn}
              aria-pressed={voice?.id === line.id && voice.state === "busy"} onClick={() => playVoice(line)}>
              <Icon name="speaker" /><span>{line.textJa}</span>
            </button>
          </li>)}
        </ul>
      </details>) : <p>{t("まだ聞いた声はありません。")}</p>}
    </section>
    {/* What plays now, for readers (the line under the title and the pressed buttons show it). */}
    <p className="sr-only" role="status">{playingLabel ? t("曲：{label}を流しています。", { label: playingLabel }) : ""}</p>
    {voice && <VoicePlayback key={voice.count} voiceId={voice.id} onState={voiceState} />}
  </Modal>;
}
