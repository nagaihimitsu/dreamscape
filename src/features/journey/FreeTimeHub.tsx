import type { TravelRoute } from "../../content/travel-schemas";
import type { GameState } from "../../domain/game";
import { PhotoCardFreeTime } from "./PhotoCardFreeTime";
import type { SeenCards } from "./photo-cards";
import "./free-time-hub.css";

export type FreeTimeHubProps = {
  game: GameState;
  onEpilogue: (id: string) => void;
  onTravelEvent: (id: string, mode: TravelRoute["mode"]) => void;
  onRent: (modeId: string) => boolean;
  onBookTour: (tourId: string, offerId: string) => boolean;
  onCancelTour: () => boolean;
  onTravelWait: (minutes: number) => boolean;
  onTravelSleep: (mode: TravelRoute["mode"], viaPlaceId: string | null) => boolean;
  /** The shop's 「買う」 and 「着てみる」 (ShopCard; 2026-11-20): the outfit bought or worn, true when it happened. */
  onBuyOutfit: (outfitId: string) => boolean;
  onWearOutfit: (outfitId: string) => boolean;
  /** A talking shop's 「店に入る」 (ShopCard; 2026-11-26): its scenes open, true when they did. */
  onEnterShop: () => boolean;
  nextCityName?: string;
  onDepart: () => void;
  /** The cards free time's row has shown during this play, per city (GameApp's memory): a card it has not is dealt in. */
  seenCards?: { current: SeenCards };
  /** Debug mode is on (a Debug session, or this device's switch): the row also shows the dates not open yet with their hints. */
  debug?: boolean;
};

/**
 * Free time (docs/02 「街歩きの画面」): B案「写真札で旅先を選ぶ」 (a new city starts its cards afresh). The previous
 * map-and-list screen (MapListFreeTime) was removed on 2026-11-29 (「躊躇なく最適化して」); git history keeps it.
 */
export function FreeTimeHub(props: FreeTimeHubProps) {
  return <PhotoCardFreeTime key={props.game.currentCityId} {...props} />;
}
