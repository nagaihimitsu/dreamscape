import { AMBIENCE_STOP, type AmbienceJourneyPlay } from "../content/ambience";
import { musicDuck, type MusicGame, type MusicScreen, type SceneMusic } from "./scene-music";

// Which ambience plays (環境音, 2026-11-13 user decision): from what GameApp shows, the journey's places' own tracks
// (`play.places`, src/content/ambience.ts) and the scene's `# ambience:`, the track or silence, and how it is lowered
// (as the music: scene-music.ts musicDuck). Pure: src/audio/ambience.ts plays the answer. Nothing here reads a
// relationship value.

/** The scene's track: its `# ambience:` (`stop`: silence), else the place's own, else none. */
const written = (ambience: string | undefined, place: string | null): string | null =>
  ambience === AMBIENCE_STOP ? null : ambience ?? place;

/** The ambience of the story screen GameApp shows (in the music's order), or none outside a story scene. */
function storyAmbience(play: AmbienceJourneyPlay, game: MusicGame): string | null {
  const placeId = game.travel.currentPlaceId;
  const place = Object.hasOwn(play.places, placeId) ? play.places[placeId] : null;
  if (game.activeScene) return written(game.activeScene.frame?.ambience, place);
  // The guide is the tourism's scene; the observation has none of its own.
  if (game.activeTourism) return written(game.activeTourism.phase === "guide" ? game.activeTourism.frame?.ambience : undefined, place);
  if (game.activeDate) return written(game.activeDate.frame?.ambience, place);
  return null;
}

/**
 * The ambience of what GameApp shows: in a story scene (a scene: an arrival's or a tour leg's among them,
 * sightseeing and its observation, a date) the scene's `# ambience:` (`stop`: silence), else
 * its place's own track (`play.places` by the place the party is at), else none. None on the title screen, under an
 * opening movie, the end roll, a night's visual, the packing and a ride's visual, on the 「交際開始」 screen, the night
 * screen and free time. `play` null or undefined (no ambience): none. Lowered as the music is (musicDuck: a mini-game's, a `# quiet:` line; a voice's own lowering is the player's).
 */
export function sceneAmbience(play: AmbienceJourneyPlay | null | undefined, screen: MusicScreen): SceneMusic {
  const { game } = screen;
  if (!play || !game || screen.opening || screen.endRoll || screen.nightVisual || screen.packing || screen.riding || screen.roomTrack)
    return { track: null, duck: "none" };
  const track = storyAmbience(play, game);
  return { track, duck: track === null ? "none" : musicDuck(screen, game) };
}
