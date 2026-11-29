import { useMemo, useState } from "react";
import { tagContext } from "../content";
import type { GameState } from "../domain/game";
import { chooseMiniGameOutcome, miniGameAvailableOutcomes } from "../domain/player-action";
import { playerLatinName } from "../domain/name-romaji";
import { hasTrack } from "../audio/bgm";
import { CanalScene } from "../components/CanalScene";
import type { MiniGameEnvironment } from "../minigames/host/MiniGameProvider";
import type { GameChange } from "./useGameSession";

/**
 * What the mini-games are given (GameApp): a line's # minigame: in any story screen (docs/13 1.5), what every play gets,
 * once (`environment`, through MiniGameProvider), and ミニゲーム集's plays with the same settings and music but no choice to
 * take (`collectionPlay`, MiniGameCollection.tsx). A quiet game lowers the music (`quiet`), and a game's own music plays its
 * track (`track`, docs/13 2.11) while it plays, only once the build has it (else the scene's goes on).
 */
export function useMiniGameEnvironment({ game, auto, reduceMotion, debug, commit, nextRomanceRoll }: {
  game: GameState | null;
  auto: boolean;
  reduceMotion: boolean;
  /** Debug's marks are on (not while 撮影の形 leaves them out). */
  debug: boolean;
  commit: (change: GameChange) => boolean;
  nextRomanceRoll: () => number;
}) {
  const [quiet, setQuiet] = useState(false);
  const [track, setTrack] = useState<string | null>(null);
  const revision = game?.revision ?? 0;
  // The outcomes whose choices can be taken now (a payment the player cannot afford greys one; its fallback is taken).
  const available = (game && miniGameAvailableOutcomes(game))?.join(" ");
  const environment = useMemo<MiniGameEnvironment>(() => ({
    auto,
    debug,
    reduceMotion,
    names: { player: game?.playerName ?? "", heroine: game?.heroineName ?? "",
      playerLatin: game ? playerLatinName(game.playerNameReading, game.playerName) : null },
    revision,
    context: tagContext,
    ...(available !== undefined ? { available: available ? available.split(" ") : [] } : {}),
    // The outcome's choice, as the screen's choice button takes it (player-action.ts).
    onOutcome: (outcome) => commit((state) => chooseMiniGameOutcome(state, outcome, revision, nextRomanceRoll)),
    backdrop: (backgroundId) => <CanalScene backgroundId={backgroundId} />,
    onQuiet: setQuiet,
    onMusic: (next) => setTrack(next && hasTrack(next) ? next : null),
  }), [auto, reduceMotion, debug, game?.playerName, game?.heroineName, game?.playerNameReading,
    revision, available, commit, nextRomanceRoll]);
  const collectionPlay = useMemo(() => ({
    auto,
    reduceMotion,
    onQuiet: setQuiet,
    onMusic: (next: string | null) => setTrack(next && hasTrack(next) ? next : null),
  }), [auto, reduceMotion]);
  return { environment, collectionPlay, quiet, track };
}
