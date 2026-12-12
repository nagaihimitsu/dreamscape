import type { Ref } from "react";
import { balance } from "../../content/balance";
import { t } from "../../i18n";

/**
 * The name fields of a journey's title (and of a preparing journey's form): the
 * default names are placeholders, and a field left empty takes its default
 * (nameOrDefault in src/domain/player-names.ts, applied by the form on submit).
 * `playerRef`: the title's player-name field, whose reading is captured as it is
 * typed (useNameReading.ts; nothing on the screen says so).
 */
export function TitleNameFields({ player, heroine, onPlayer, onHeroine, playerRef }: {
  player: string;
  heroine: string;
  onPlayer: (name: string) => void;
  onHeroine: (name: string) => void;
  playerRef?: Ref<HTMLInputElement>;
}) {
  return <>
    <label>
      {t("主人公の名前")}
      <input ref={playerRef} className="ds-field" name="playerName" value={player} placeholder={balance.defaultPlayerName} maxLength={balance.maxNameLength}
        autoComplete="off" aria-describedby="title-name-defaults" onChange={(event) => onPlayer(event.target.value)} />
    </label>
    <label>
      {t("ヒロインの名前")}
      <input className="ds-field" name="heroineName" value={heroine} placeholder={balance.defaultHeroineName} maxLength={balance.maxNameLength}
        autoComplete="off" aria-describedby="title-name-defaults" onChange={(event) => onHeroine(event.target.value)} />
    </label>
    <p className="sr-only" id="title-name-defaults">
      {t("空欄のままなら「{player}」「{heroine}」になります。", { player: balance.defaultPlayerName, heroine: balance.defaultHeroineName })}
    </p>
  </>;
}
