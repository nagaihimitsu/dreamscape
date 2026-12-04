import { AUDIO_GESTURES, audioContext, onAudioStateChange, onPageHidden, runningAudioContext, wantAudio } from "./audio-context";
import type { MusicDuck, SceneMusic } from "./scene-music";
import { voiceDucked } from "./speech-audio";
import { served } from "../components/served";

// A looping player of long tracks (2026-11-12, shared since 2026-11-13 by the background music, bgm.ts, and the ambience,
// ambience.ts): the track the screen asks for streamed from its served path by one of two audio elements (decks; looped,
// read as they play: no whole track is decoded) on the page's AudioContext (audio-context.ts): each deck → its own gain
// (its fade and the track's volume) → one low-pass filter (the quiz's muffle) → the lowering (quiz, quiet, a ride, a
// voice or English read aloud: speech-audio.ts) → the player's setting volume → the speakers. The gains do the volume
// (iOS ignores an element's own). A new track crossfades; the same track goes on; the last few tracks' positions are
// kept, so a track comes back where it stopped. iOS lets an element play by itself only after it has played in a user's
// gesture: the reader's first gesture starts both decks (an idle one on a short silence). Nothing plays while the page
// is hidden, the page's audio is suspended or the player's setting is off, and nothing is fetched while it is off.
// Presentation only: a track that cannot load or play is skipped in silence and the game goes on.

export type LoopPlayerOptions = {
  /** The part's name for the page's audio (audio-context.ts wantAudio): `bgm`, `ambience`. */
  part: string;
  /** The served path of a track. */
  pathOf: (trackId: string) => string;
  /** A registered track's volume against the others (1 when undefined), read as it plays (the tracks grow as journeys open). */
  volumeOf: (trackId: string) => number | undefined;
  /** The level of each lowering. */
  duckLevels: Readonly<Record<MusicDuck, number>>;
  /** Its name in a development build's warnings (BGM, 環境音): 「…を流す準備ができませんでした」, 「…を再生できませんでした」. */
  labelJa: string;
};

/** What a screen asks of a looping player, and its setting. */
export type LoopPlayer = {
  /** A new track crossfades in, the same one goes on, null fades to silence, undefined keeps what plays; the lowering ramps to its level. */
  play(target: SceneMusic): void;
  /** A line's voice starts or ends: the player is halved while it plays. */
  duckForVoice(playing: boolean): void;
  /**
   * English read aloud starts or is over (speech-audio.ts): the player is lowered as for a voice while it reads (the
   * same level and fades, not twice with a voice); over, it lifts and the wanted track plays on where the speech paused it.
   */
  duckForSpeech(reading: boolean): void;
  /** Its setting: off fades it out and pauses it (nothing is fetched while it is off); on plays the screen's track again; a new volume applies at once. */
  applySettings(enabled: boolean, volume: number): void;
};

/** A track change's crossfade, and the fade of silence (a screen without one). */
const CROSSFADE_S = 1.5;
/** The fade when the player's setting is turned off. */
const OFF_FADE_S = 0.5;
/** How many tracks' positions are kept (the most recently stopped). */
const REMEMBERED_TRACKS = 6;
/** A voice's level, and English read aloud's (multiplied with the lowering's). */
const VOICE_LEVEL = 0.5;
/** The low-pass filter open, and muffled for a quiz ("behind a wall"). */
const OPEN_HZ = 20_000;
const QUIZ_HZ = 900;
/** How long a lowering takes down and back, and a voice's. */
const DUCK_DOWN_S = 1;
const DUCK_UP_S = 1.5;
const VOICE_DOWN_S = 0.3;
const VOICE_UP_S = 0.8;

type Deck = {
  element: HTMLAudioElement;
  /** Its gain on the page's AudioContext (made with the graph). */
  gain: GainNode | null;
  /** The track its element holds, or null (nothing, or the short silence that unlocks it). */
  track: string | null;
  /** It has played once (iOS lets it play by itself afterwards). */
  unlocked: boolean;
  /** Pauses it once its fade-out has ended. */
  pauseTimer: number | undefined;
  /** Counts its loads (a position is set on the load it was meant for). */
  loads: number;
};
type Graph = { audio: AudioContext; filter: BiquadFilterNode; level: GainNode; bus: GainNode };

let silence: string | undefined;

/**
 * A short silence (a WAV in memory) that an idle deck plays once in a gesture, so that iOS lets it play later (as the
 * voice element does: voice-element.ts).
 */
export function silenceUrl(): string {
  if (silence) return silence;
  const samples = 800;
  const bytes = new Uint8Array(44 + samples);
  const view = new DataView(bytes.buffer);
  const text = (at: number, value: string) => {
    for (let index = 0; index < value.length; index++) bytes[at + index] = value.charCodeAt(index);
  };
  // 8-bit mono PCM at 8 kHz: 0.1 s at the middle value (silence).
  text(0, "RIFF");
  view.setUint32(4, 36 + samples, true);
  text(8, "WAVE");
  text(12, "fmt ");
  view.setUint32(16, 16, true);
  view.setUint16(20, 1, true);
  view.setUint16(22, 1, true);
  view.setUint32(24, 8000, true);
  view.setUint32(28, 8000, true);
  view.setUint16(32, 1, true);
  view.setUint16(34, 8, true);
  text(36, "data");
  view.setUint32(40, samples, true);
  bytes.fill(128, 44);
  silence = URL.createObjectURL(new Blob([bytes], { type: "audio/wav" }));
  return silence;
}

/** Plays an element, never throwing (an old browser's play() may throw instead of refusing). */
export function playElement(element: HTMLAudioElement): Promise<void> {
  try {
    return element.play();
  } catch (error) {
    return Promise.reject(error);
  }
}

/** A looping player (one per part of the page's sound: the music, the ambience). Nothing is made until it is used. */
export function createLoopPlayer({ part, pathOf, volumeOf, duckLevels, labelJa }: LoopPlayerOptions): LoopPlayer {
  /** The player's setting and volume (GameApp). Off until the settings are read. */
  const settings = { enabled: false, volume: 0.4 };
  /** The track the screen asks for (null: silence), how it is lowered, and whether a line's voice plays or English is read aloud. */
  let wanted: string | null = null;
  let duck: MusicDuck = "none";
  let voice = false;
  let speech = false;
  let decks: Deck[] | null = null;
  let graph: Graph | null = null;
  let graphFailed = false;
  /** The deck that plays (or fades in) the wanted track. */
  let active: Deck | null = null;
  /** Where each recently stopped track was (seconds), the most recent last. */
  const positions = new Map<string, number>();
  let gestureListening = false;
  let warned = false;

  /** The two decks, made once (none where the page has no audio element). */
  function ensureDecks(): Deck[] | null {
    if (decks) return decks;
    if (typeof Audio === "undefined" || typeof document === "undefined") return null;
    decks = [0, 1].map((): Deck => {
      const element = new Audio();
      element.loop = true;
      element.preload = "auto";
      const deck: Deck = { element, gain: null, track: null, unlocked: false, pauseTimer: undefined, loads: 0 };
      element.addEventListener("error", () => skipFailed(deck));
      return deck;
    });
    onPageHidden(pauseAll);
    document.addEventListener("visibilitychange", () => {
      if (!document.hidden) apply();
    });
    return decks;
  }

  /**
   * The decks' way to the speakers, made once: in a user's gesture (`inGesture`, which may make the page's audio) or
   * once the page's audio runs (a context made earlier would not start). An element is never played before it is
   * connected (it would play at its own full volume).
   */
  function ensureGraph(inGesture: boolean): Graph | null {
    if (graph || graphFailed) return graph;
    const pair = ensureDecks();
    const audio = inGesture ? audioContext() : runningAudioContext();
    if (!pair || !audio) return null;
    try {
      const bus = audio.createGain();
      bus.gain.value = settings.volume;
      bus.connect(audio.destination);
      const level = audio.createGain();
      level.gain.value = levelOf();
      level.connect(bus);
      const filter = audio.createBiquadFilter();
      filter.type = "lowpass";
      filter.frequency.value = duck === "quiz" ? QUIZ_HZ : OPEN_HZ;
      filter.Q.value = 0;
      filter.connect(level);
      for (const deck of pair) {
        const gain = audio.createGain();
        gain.gain.value = 0;
        gain.connect(filter);
        audio.createMediaElementSource(deck.element).connect(gain);
        deck.gain = gain;
      }
      graph = { audio, filter, level, bus };
    } catch (error) {
      graphFailed = true;
      if (import.meta.env.DEV) console.warn(`${labelJa}を流す準備ができませんでした`, error);
    }
    return graph;
  }

  /** The lowering's level now, with a voice's (or the reading's). */
  function levelOf(): number {
    return duckLevels[duck] * (voiceDucked({ voice, reading: speech }) ? VOICE_LEVEL : 1);
  }

  /** A voice or the reading starts or ends: the level ramps down or back when the lowering by voice changes. */
  function setVoiceDuck(next: { voice: boolean; reading: boolean }) {
    const was = voiceDucked({ voice, reading: speech });
    voice = next.voice;
    speech = next.reading;
    const now = voiceDucked(next);
    if (now !== was) applyLevel(now ? VOICE_DOWN_S : VOICE_UP_S);
  }

  /**
   * After English read aloud: the wanted track's deck plays on if the speech paused it (iOS gives the speech the sound)
   * while the page's audio runs. While the audio does not run, its change to running plays it (apply).
   */
  function playOn() {
    if (active && active.track === wanted && runningAudioContext()) play(active);
  }

  /** Ramps a deck's gain from where it is (or `from`) to `to` in `seconds`. */
  function ramp(param: AudioParam, to: number, seconds: number, from?: number) {
    if (!graph) return;
    const now = graph.audio.currentTime;
    param.cancelScheduledValues(now);
    param.setValueAtTime(from ?? param.value, now);
    param.linearRampToValueAtTime(to, now + seconds);
  }

  /** Keeps where the deck's track is, to come back there (the REMEMBERED_TRACKS most recent). */
  function remember(deck: Deck) {
    if (!deck.track) return;
    const time = deck.element.currentTime;
    positions.delete(deck.track);
    if (Number.isFinite(time) && time > 0) positions.set(deck.track, time);
    for (const key of positions.keys()) {
      if (positions.size <= REMEMBERED_TRACKS) break;
      positions.delete(key);
    }
  }

  /** Puts the track `id` on the deck, from where it was last stopped. */
  function load(deck: Deck, id: string) {
    remember(deck);
    window.clearTimeout(deck.pauseTimer);
    deck.track = id;
    const loading = ++deck.loads;
    const { element } = deck;
    element.src = served(pathOf(id));
    const position = positions.get(id);
    if (position === undefined) return;
    element.addEventListener("loadedmetadata", () => {
      if (deck.loads === loading && Number.isFinite(element.duration) && position < element.duration) element.currentTime = position;
    }, { once: true });
  }

  /** Plays the deck (in silence until its gain rises); refused (no gesture yet, iOS), it is tried again at the next gesture. */
  function play(deck: Deck) {
    if (!graph || document.hidden || !settings.enabled || !deck.element.paused) return;
    playElement(deck.element).then(() => {
      deck.unlocked = true;
    }, () => {
      if (deck === active && settings.enabled) listenForGesture(true);
    });
  }

  /** Lets an idle deck play later (iOS): plays it once, on a short silence when it holds no track, and pauses it. */
  function unlock(deck: Deck) {
    if (!deck.element.paused) return;
    if (!deck.track) deck.element.src = silenceUrl();
    playElement(deck.element).then(() => {
      deck.unlocked = true;
      if (deck !== active) deck.element.pause();
    }, () => listenForGesture(true));
  }

  function fadeIn(deck: Deck, seconds: number, from?: number) {
    window.clearTimeout(deck.pauseTimer);
    if (deck.gain && deck.track) ramp(deck.gain.gain, volumeOf(deck.track) ?? 1, seconds, from);
  }

  /** Fades the deck out and pauses it, keeping its position, unless it is the active deck again by then. */
  function fadeOut(deck: Deck, seconds: number) {
    if (deck.gain) ramp(deck.gain.gain, 0, seconds);
    window.clearTimeout(deck.pauseTimer);
    deck.pauseTimer = window.setTimeout(() => {
      if (deck === active) return;
      remember(deck);
      deck.element.pause();
    }, seconds * 1000 + 100);
  }

  /** Pauses both decks (the page hidden, its audio suspended); the active one plays again with apply. */
  function pauseAll() {
    for (const deck of decks ?? []) {
      window.clearTimeout(deck.pauseTimer);
      if (deck !== active) remember(deck);
      deck.element.pause();
    }
  }

  /** A track that cannot load or play is skipped in silence (asked for again, it is loaded again). */
  function skipFailed(deck: Deck) {
    if (!deck.track) return;
    if (import.meta.env.DEV && !warned) {
      warned = true;
      console.warn(`${labelJa}を再生できませんでした: ${deck.track}`, deck.element.error);
    }
    positions.delete(deck.track);
    // The track asked for is asked for afresh by the next request of it (2026-11-30: the same track asked for again was
    // taken as already playing, and stayed silent until another track came).
    if (deck.track === wanted) wanted = null;
    deck.track = null;
    if (deck === active) active = null;
  }

  /** Makes the decks play what the screen asks for: the wanted track (crossfaded in, or going on), or silence. */
  function apply() {
    if (!settings.enabled) return;
    const pair = ensureDecks();
    if (!pair) return;
    const current = ensureGraph(false);
    // Until the reader's first gesture (or the page's audio runs), nothing can play.
    if (!current) {
      if (wanted !== null && !graphFailed) listenForGesture(true);
      return;
    }
    if (pair.some((deck) => !deck.unlocked)) listenForGesture(true);
    if (wanted === null) {
      const stopping = active;
      active = null;
      if (stopping) fadeOut(stopping, CROSSFADE_S);
      return;
    }
    if (active?.track === wanted) {
      fadeIn(active, CROSSFADE_S);
      play(active);
      return;
    }
    const previous = active;
    // The other deck may still hold the track while it fades out (a quick return): it comes back from where it is.
    const next = pair.find((deck) => deck.track === wanted) ?? pair.find((deck) => deck !== previous && deck.element.paused) ??
      pair.find((deck) => deck !== previous) ?? pair[0];
    const fresh = next.track !== wanted;
    if (fresh) load(next, wanted);
    active = next;
    if (previous) fadeOut(previous, CROSSFADE_S);
    fadeIn(next, CROSSFADE_S, fresh ? 0 : undefined);
    play(next);
  }

  /** The reader's gesture: makes or wakes the page's audio and the graph, plays the wanted track and unlocks the idle deck. */
  function onGesture() {
    const pair = ensureDecks();
    const current = settings.enabled ? ensureGraph(true) : null;
    if (!pair || !current) {
      listenForGesture(false);
      return;
    }
    if (current.audio.state !== "running") void current.audio.resume().catch(() => undefined);
    if (!active || active.element.paused) apply();
    for (const deck of pair) if (!deck.unlocked && deck !== active) unlock(deck);
    listenForGesture(pair.some((deck) => !deck.unlocked));
  }

  function listenForGesture(on: boolean) {
    if (on === gestureListening || typeof document === "undefined") return;
    gestureListening = on;
    for (const type of AUDIO_GESTURES) {
      if (on) document.addEventListener(type, onGesture, true);
      else document.removeEventListener(type, onGesture, true);
    }
  }

  /** Ramps the lowering (and the quiz's muffle) to the current level in `seconds`. */
  function applyLevel(seconds: number) {
    if (!graph) return;
    const now = graph.audio.currentTime;
    const level = graph.level.gain;
    level.cancelScheduledValues(now);
    level.setTargetAtTime(levelOf(), now, seconds / 3);
    const frequency = graph.filter.frequency;
    frequency.cancelScheduledValues(now);
    frequency.setTargetAtTime(duck === "quiz" ? QUIZ_HZ : OPEN_HZ, now, seconds / 3);
  }

  onAudioStateChange((state) => {
    if (state === "running") apply();
    else pauseAll();
  });

  return {
    play(target) {
      if (target.duck !== duck) {
        const down = duckLevels[target.duck] < duckLevels[duck] || target.duck === "quiz";
        duck = target.duck;
        applyLevel(down ? DUCK_DOWN_S : DUCK_UP_S);
      }
      if (target.track === undefined || target.track === wanted) return;
      wanted = target.track;
      apply();
    },
    duckForVoice(playing) {
      setVoiceDuck({ voice: playing, reading: speech });
    },
    duckForSpeech(reading) {
      setVoiceDuck({ voice, reading });
      if (!reading) playOn();
    },
    applySettings(enabled, volume) {
      const was = settings.enabled;
      settings.enabled = enabled;
      settings.volume = volume;
      if (graph) {
        const now = graph.audio.currentTime;
        graph.bus.gain.cancelScheduledValues(now);
        graph.bus.gain.setTargetAtTime(volume, now, 0.03);
      }
      // Until the page's audio runs, the reader's next gesture makes or wakes it.
      wantAudio(part, enabled);
      if (!enabled) {
        listenForGesture(false);
        const stopping = active;
        active = null;
        for (const deck of decks ?? []) if (deck === stopping || !deck.element.paused) fadeOut(deck, OFF_FADE_S);
      } else if (!was) apply();
    },
  };
}
