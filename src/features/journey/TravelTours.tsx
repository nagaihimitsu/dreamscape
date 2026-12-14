import { getTour } from "../../content";
import { formatMoneyForCity } from "../../content/currency";
import { getJourneyForCity } from "../../content/journeys";
import { ConfirmActionButton } from "../../components/ConfirmActionButton";
import { useHeldState } from "./held-state";
import { Modal, ModalAnswers, ModalTitle } from "../../components/Modal";
import { meets } from "../../domain/conditions";
import type { GameState } from "../../domain/game";
import { getTourOffers, type TourOfferChoice } from "../../domain/tour";
import { tourItinerary, tourSellerBadge } from "./tour-labels";
import { FitText } from "../../components/FitText";
import { t } from "../../i18n";

/**
 * Free time's tours (tour stage 2a), a place-action line like the rentals: 「ツアーを見る」 opens the city's tours (each card: name,
 * what it includes, the itinerary, tomorrow 9:00, the offers here with their seller, price for the party and what each adds, the ones sold
 * elsewhere, any reason an offer cannot be taken), and booking asks once more in a dialog. Once booked, the line names tomorrow's
 * tour and offers its cancel (confirmed in a dialog: the price comes back, the booking is gone).
 */
export function TravelTours({ game, onBook, onCancel }: {
  game: GameState;
  onBook: (tourId: string, offerId: string) => boolean;
  onCancel: () => boolean;
}) {
  const [open, setOpen] = useHeldState("tours:open", false);
  const offers = getTourOffers(game);
  const booked = game.tour?.status === "booked" ? game.tour : null;
  const bookedTour = booked && getTour(booked.tourId);
  if (!offers.length && !bookedTour) return null;
  return <div className="travel-tours" data-testid="travel-tours">
    <TourBookedLine game={game} onCancel={onCancel} />
    {offers.length > 0 && <button type="button" className="secondary is-small travel-tour-open" data-testid="travel-tours-open" onClick={() => setOpen(true)}>{t("ツアーを見る")}</button>}
    {open && <TourBooking game={game} onBook={onBook} onClose={() => setOpen(false)} />}
  </div>;
}

/** A booked tour's line 「明日の予定：…」 and its 「予約を取り消す」 with the cancel's dialog; nothing without a booking. */
function TourBookedLine({ game, onCancel }: { game: GameState; onCancel: () => boolean }) {
  const [cancelling, setCancelling] = useHeldState("tours:cancelling", false);
  const booked = game.tour?.status === "booked" ? game.tour : null;
  const bookedTour = booked && getTour(booked.tourId);
  if (!booked || !bookedTour) return null;
  return <>
    <p className="travel-tour-booked" data-testid="travel-tour-booked">
      {t("明日の予定：{title}（{seller}で予約）", { title: bookedTour.titleJa, seller: bookedTour.offers.find((offer) => offer.id === booked.offerId)?.sellerJa ?? t("予約先") })}
    </p>
    <button type="button" className="secondary is-small travel-tour-open" data-testid="travel-tour-cancel" onClick={() => setCancelling(true)}>{t("予約を取り消す")}</button>
    {cancelling && <TourCancelDialog game={game} onCancel={onCancel} onClose={() => setCancelling(false)} />}
  </>;
}

/** The cancel's dialog (the booked line's and the night screen's 「…取り消す」): the price comes back once, the booking is gone. */
export function TourCancelDialog({ game, onCancel, onClose }: { game: GameState; onCancel: () => boolean; onClose: () => void }) {
  const booked = game.tour?.status === "booked" ? game.tour : null;
  if (!booked) return null;
  return <Modal labelledBy="travel-tour-cancel-title" className="travel-choice-modal" onClose={onClose}>
    <ModalTitle id="travel-tour-cancel-title">{t("予約を取り消す")}</ModalTitle>
    <p>{t("予約を取り消しますか？ 代金{price}は戻り、このツアーの予約はなくなります。", { price: formatMoneyForCity(game.currentCityId, booked.pricePaid) })}</p>
    <ModalAnswers
      cancel={<button type="button" className="secondary" onClick={onClose}>{t("やめる")}</button>}
      action={<ConfirmActionButton className="primary" data-testid="travel-tour-cancel-confirm" onClick={() => { if (onCancel()) onClose(); }}>{t("取り消す")}</ConfirmActionButton>} />
  </Modal>;
}

/**
 * The tours sheet 「ツアー」 (the offers here) and, from one of its offers, the booking's confirmation over it (its
 * 「やめる」 goes back to the sheet where it was); `onClose` ends both (also after a booking). Free time's 「ツアーを見る」
 * and the night screen's open it. The sheet is for viewing: a tap on the dimmed page around it also closes it.
 */
export function TourBooking({ game, onBook, onClose }: {
  game: GameState;
  onBook: (tourId: string, offerId: string) => boolean;
  onClose: () => void;
}) {
  const [confirm, setConfirm] = useHeldState<TourOfferChoice | null>("tours:confirm", null);
  const cityId = game.currentCityId;
  const offers = getTourOffers(game);
  const money = (amount: number) => formatMoneyForCity(cityId, amount);
  const forTwo = getJourneyForCity(cityId)?.farePartySize === 2 ? t("（2人分）") : "";
  // The seller's badge sits inside its sentence: the sentence is cut where the seller goes.
  const [beforeSeller, afterSeller] = t("{seller}で予約する", { seller: "\n" }).split("\n");
  const tours = [...new Map(offers.map((choice) => [choice.tour.id, choice.tour])).values()];
  return <>
    <Modal labelledBy="travel-tours-title" className="travel-choice-modal travel-tours-modal" onClose={onClose} closeOnBackdrop>
      <ModalTitle id="travel-tours-title" onClose={onClose}>{t("ツアー")}</ModalTitle>
      <p>{t("明日の朝9:00にホテルを出る日帰りのツアーです。予約すると代金を今払い、取り消すと戻ります。")}</p>
      {tours.map((tour) => {
        const here = offers.filter((choice) => choice.tour.id === tour.id);
        // A desk elsewhere (its condition holding): the card names its price too, sold only there.
        const elsewhere = tour.offers.filter((offer) => offer.placeIds && !offer.placeIds.includes(game.travel.currentPlaceId) && meets(game, offer.when));
        const itinerary = tourItinerary(tour);
        return <section key={tour.id} className="travel-tour-card" data-testid={`travel-tour-${tour.id}`} aria-labelledby={`travel-tour-${tour.id}-title`}>
          <h3 id={`travel-tour-${tour.id}-title`}><FitText text={tour.titleJa} /></h3>
          <p className="travel-tour-when">{t("明日 9:00 から")}</p>
          <p>{tour.summaryJa}</p>
          <ol className="travel-tour-itinerary">
            {itinerary.lines.map((line) => <li key={line}>{line}</li>)}
            <li className="travel-tour-end">→ {itinerary.end}</li>
          </ol>
          <div className="travel-choice-routes">{here.map((choice) => <div key={choice.offer.id}>
            <button type="button" className="secondary travel-route travel-tour-offer" data-testid={`travel-tour-book-${choice.offer.id}`}
              disabled={!choice.available} onClick={() => setConfirm(choice)}>
              <span>{beforeSeller}<span className="travel-tour-seller">{tourSellerBadge(choice.offer)}</span>{afterSeller}</span>
              <span className="travel-route-cost">{money(choice.offer.price)}{forTwo}</span>
            </button>
            {choice.offer.summaryJa && <p className="travel-tour-offer-note">{choice.offer.summaryJa}</p>}
            {!choice.available && <p className="fine-print">{choice.reason}</p>}
          </div>)}</div>
          {elsewhere.map((offer) => <p key={offer.id} className="fine-print">{t("{seller}では{price}{party}で予約できます。{summary}", { seller: offer.sellerJa, price: money(offer.price), party: forTwo, summary: offer.summaryJa ?? "" })}</p>)}
        </section>;
      })}
    </Modal>
    {confirm && <Modal labelledBy="travel-tour-confirm-title" className="travel-choice-modal" onClose={() => setConfirm(null)}>
      <ModalTitle id="travel-tour-confirm-title">{t("{title}を予約", { title: confirm.tour.titleJa })}</ModalTitle>
      <p>{t("明日の朝、このツアーに参加します。代金{price}{party}を支払いますか？", { price: money(confirm.offer.price), party: forTwo })}</p>
      <ModalAnswers
        cancel={<button type="button" className="secondary" onClick={() => setConfirm(null)}>{t("やめる")}</button>}
        action={<ConfirmActionButton className="primary" data-testid="travel-tour-confirm" onClick={() => {
          if (onBook(confirm.tour.id, confirm.offer.id)) { setConfirm(null); onClose(); }
        }}>{t("予約する")}</ConfirmActionButton>} />
    </Modal>}
  </>;
}
