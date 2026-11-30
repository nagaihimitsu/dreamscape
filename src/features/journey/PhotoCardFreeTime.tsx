import { useCallback, useEffect, useLayoutEffect, useMemo, useRef, useState } from "react";
import { getCityContent } from "../../content";
import { getCityBackdropPath } from "../../content/city-backdrop";
import { HudScreenTool } from "../../components/HudScreenTool";
import { Icon } from "../../components/icons";
import { isBudgetDeadEnd } from "../../domain/budget-dead-end";
import type { GameState } from "../../domain/game";
import { getTourOffers } from "../../domain/tour";
import { getTravelWaitOptions } from "../../domain/travel-destinations";
import { CityProgress } from "./CityProgress";
import type { FreeTimeHubProps } from "./FreeTimeHub";
import { FreeTimeBackdrop } from "./FreeTimeBackdrop";
import { FreeTimeExtras } from "./FreeTimeExtras";
import { SIDE_BY_SIDE_QUERY } from "./free-time-layout";
import { timeOfDayTint } from "./time-of-day";
import { PhotoCardPicker, rowCardName } from "./PhotoCardPicker";
import { LockedCard, PlaceCard, PlaceGoBar, sleepWayJa, StayCard, StayGoBar, TourCard, WaitCard } from "./PlaceCard";
import { HeldStateProvider } from "./held-state";
import { Announce, mapPlaces, PlaceMapDialog } from "./PlaceMap";
import { hintedLockedDates } from "../../domain/date-rules";
import {
  cardOfTarget, cardTarget, chooseArrangement, chooseSleepWay, chooseWait, defaultCardIndex, departureOf, joinedCardsJa, lockedCardJa, newCardIds, NO_PLAN,
  photoCardAnnouncement, photoCardEntries, refusalJa, refusalNoteJa, refusalReasonsJa, rowCards, shopChosenJa, sleepRefusalJa, sleepRefusalReasonsJa, syncRow, takesSwipe,
  TOUR_CHOSEN_JA, WAIT_REFUSAL_JA, WAIT_REFUSAL_REASON_JA, waitChosenJa, waitLabelJa,
  type CardArrangement, type DeparturePlan, type PhotoCardEntry, type RowCard,
} from "./photo-cards";
import { armedAt, type PressKind } from "./travel-selection";
import { TravelRentals } from "./TravelRentals";
import { ShopCard } from "./ShopCard";
import { currentShop } from "../../domain/outfits";
import { shopScenesNow } from "../../domain/occasion";
import type { CardSwipe } from "./useCardGestures";
import { useTravelSelection, type PressScope } from "./useTravelSelection";
import { playSe } from "../../audio/sound-effects";
import { usePreloadDestination } from "../../media/preload-ahead";
import "./free-time-hub.css";
import "./photo-free-time.css";
import { MOTION } from "../../components/motion";
import { t } from "../../i18n";

/**
 * Free time as B案「写真札で旅先を選ぶ」 (docs/02 「街歩きの画面」): the epilogue's button, one row of photo cards (「待機」,
 * the places, sightseeing and dates alike, then the tour when the city has one, then 「ホテル」, then the city's shop when
 * it has one (2026-11-20); the first place's
 * card is chosen first; the chosen card is the selection, and its card under the row has the waits, the event and the
 * way to choose and a small map, the booking, or the ways home; a swipe up departs with that event and way, waits the
 * chosen wait or rests by the chosen way home, only the chosen card flying; in the row a sideways drag or a swipe up may
 * start anywhere on the screen: useCardGestures), the rentals and the city's remaining actions. 「地図」 (today's
 * expanded map and 「地点を名前で探す」) sits in the header's second row while this screen shows (HudScreenTool). The background is the city's backdrop when it has one
 * (FreeTimeBackdrop: its own artwork or its photo, dimmed), else a map-like pattern, not a map, under the colour of the
 * game clock's time of day (timeOfDayTint). Every rule is today's: the
 * shared selection (useTravelSelection) travels and rests through the same handlers.
 */
export function PhotoCardFreeTime({
  game, onEpilogue, onTravelEvent, onRent, onBookTour, onCancelTour, onTravelWait, onTravelSleep, onBuyOutfit, onWearOutfit,
  onEnterShop, nextCityName, onDepart, seenCards, debug = false,
}: FreeTimeHubProps) {
  const { city } = getCityContent(game.currentCityId);
  const backdrop = getCityBackdropPath(game.currentCityId) !== null;
  // 「待機」's wait and 「ホテル」's way home picked on their cards (a swipe up, 「待つ」 and 「休む」 take them; null: the
  // first that can, 「30分待つ」 and the fastest way home), picked afresh each time their card becomes the chosen one.
  const [waitPick, setWaitPick] = useState<string | null>(null);
  const [sleepPick, setSleepPick] = useState<string | null>(null);
  const [pickedOn, setPickedOn] = useState<string | null>(null);
  const api = useTravelSelection(game, { onTravelEvent, onTravelSleep }, {
    // 「ホテル」 says the way home its swipe up takes.
    announce: (target, name, openEventId) => {
      const way = target.kind === "sleep" ? chooseSleepWay(target.choices.options, sleepPick) : null;
      return photoCardAnnouncement(target, name, openEventId, way && sleepWayJa(game, way.route));
    },
  });
  const { layout, arrangement } = useFreeTimeArrangement();
  const hub = useRef<HTMLElement | null>(null);
  const hubRef = useCallback((element: HTMLElement | null) => {
    hub.current = element;
    const cleanup = layout(element);
    return () => {
      hub.current = null;
      cleanup?.();
    };
  }, [layout]);
  const nudgeCue = useCueNudge(hub);
  const [mapOpen, setMapOpen] = useState(false);
  const [pick, setPick] = useState<string | null>(null);
  // A new day (after a rest; 2026-11-14, the UI audit): the row starts again at the first place's card, with 「30分待つ」
  // and the fastest way home, so a habitual swipe up never waits or rests again by yesterday's choice (adjusted while
  // rendering; the selection follows the row: the sync below).
  const day = game.travel.day;
  const [rowDay, setRowDay] = useState(day);
  if (rowDay !== day) {
    setRowDay(day);
    setPick(null);
    setWaitPick(null);
    setSleepPick(null);
  }
  // Each place's chosen event and way (its card's choices; a swipe up and 「行く」 take them).
  const [plans, setPlans] = useState<ReadonlyMap<string, DeparturePlan>>(() => new Map());
  const planOf = (placeId: string) => plans.get(placeId) ?? NO_PLAN;
  const changePlan = (placeId: string, change: Partial<DeparturePlan>) =>
    setPlans((previous) => new Map(previous).set(placeId, { ...(previous.get(placeId) ?? NO_PLAN), ...change }));
  const { current, nearby, other, candidates, recommendedMainId, nearestId } = api.destinations;
  const places = useMemo(() => [...nearby, ...other], [nearby, other]);
  const tour = getTourOffers(game).length > 0 || game.tour?.status === "booked";
  // The city's shop (2026-11-20): its card at the right end of the row; a talking shop's swipe up goes in while one of its
  // scenes can run (2026-11-28).
  const shopName = currentShop(game)?.nameJa ?? null;
  const shopEnters = shopScenesNow(game).length > 0;
  // The dates not open yet whose writer gave a hint (# hint:, 2026-11-13): with Debug mode on only, locked cards after the
  // places', never chosen to go (players never see them: a date joins the row as a new card once it opens).
  const locked = useMemo(() => (debug ? hintedLockedDates(game) : []), [game, debug]);
  const lockedKey = locked.map((date) => `${date.dateId}:${date.hintJa}`).join("\n");
  // eslint-disable-next-line react-hooks/exhaustive-deps
  const cards = useMemo(() => rowCards(photoCardEntries(places, api.choices),
    { tour, shop: shopName === null ? null : { nameJa: shopName, enters: shopEnters }, locked, debug }), [places, api.choices, tour, shopName, shopEnters, lockedKey, debug]);
  const joining = useJoiningCards(game, cards, seenCards, (fresh) => {
    // The row turns to the first new card (quietly, as the screen's own choice), and the live region names them all.
    setPick(fresh[0].id);
    api.announce(joinedCardsJa(fresh.map((card) => rowCardName(game, card))));
  });
  // The card remembered while it is still in the row, else the first place's (photo-cards.ts defaultCardIndex).
  const chosen = cards.find((card) => card.id === pick) ?? cards[defaultCardIndex(cards)];
  // Another card chosen: 「待機」 and 「ホテル」 start again from their first choice (adjusted while rendering).
  if (pickedOn !== chosen.id) {
    setPickedOn(chosen.id);
    setWaitPick(null);
    setSleepPick(null);
  }
  // The chosen place's scenes load their first pictures and voices in the background (src/media/preload-ahead.ts): each
  // event that can be done now, by its first way.
  const chosenWays = useMemo(() => chosen.kind !== "place" ? [] : chosen.entry.events.flatMap((choice) => {
    const way = choice.available ? choice.routes.find((route) => route.available) : undefined;
    return way ? [{ eventId: choice.event.id, mode: way.route.mode }] : [];
  }), [chosen]);
  usePreloadDestination(game, chosenWays);
  const waitOptions = useMemo(() => getTravelWaitOptions(game), [game]);
  // No place can be gone to now: whether the money is why, for good in this city (budget-dead-end.ts; B1, 2026-11-13).
  const noPlace = !cards.some((card) => card.kind === "place" && card.entry.available);
  const outOfMoney = useMemo(() => noPlace && isBudgetDeadEnd(game), [noPlace, game]);
  const wait = chooseWait(waitOptions, waitPick);
  const sleepWay = chooseSleepWay(api.sleep.options, sleepPick);
  const mapMarks = useMemo(() => mapPlaces(game, candidates, api.destinations), [game, candidates, api.destinations]);
  const target = api.selection?.target ?? null;

  // The chosen card is the selection (quietly: the screen chose it, not the player). When the expanded map has chosen
  // another card's place (or the hotel), the row turns to that card once it closes; the map chooses for itself while it
  // is open. Any other difference (yesterday's selection on a new day, a card joining the row) follows the row.
  const mapWasOpen = useRef(false);
  useLayoutEffect(() => {
    if (mapOpen) {
      mapWasOpen.current = true;
      return;
    }
    const fromMap = mapWasOpen.current;
    mapWasOpen.current = false;
    const step = syncRow(cards, chosen, target, { fromMap });
    if (step && "turn" in step) {
      // Turned to the card the map chose: what was picked there (the hotel's way home) stays, so the row departs as the
      // map's bar showed (2026-11-30: it went back to the fastest way).
      if (fromMap) setPickedOn(step.turn);
      setPick(step.turn);
    }
    else if (step) api.choose(step.select, { quiet: true });
  });
  // A travel or a rest chosen in the expanded map closes it first.
  useEffect(() => {
    api.leaveRef.current = mapOpen ? () => setMapOpen(false) : null;
    return () => { api.leaveRef.current = null; };
  });

  /** A card the player chose (a press, a key, a flick): it becomes the selection, said in the live region. */
  function chooseCard(cardId: string) {
    const card = cards.find((item) => item.id === cardId);
    if (!card) return;
    playSe("ui_tap");
    setPick(cardId);
    api.choose(cardTarget(card));
    if (card.kind === "tour") api.announce(TOUR_CHOSEN_JA);
    if (card.kind === "shop") api.announce(shopChosenJa(card.nameJa));
    if (card.kind === "locked") api.announce(lockedCardJa(card.hintJa));
    if (card.kind === "wait") {
      // The wait its swipe up takes (newly chosen: the first, 「30分待つ」).
      const shown = chooseWait(waitOptions, cardId === chosen.id ? waitPick : null);
      api.announce(waitChosenJa(shown && waitLabelJa(shown)));
    }
  }

  if (!current) return <p role="alert">{t("現在地を確認できません。保存状態を確認してください。")}</p>;
  /**
   * The card under the row. Its name is visible only in the expanded map: on the page the chosen photo card right above
   * (row or list) already names it (2026-11-20 user decision), so there it is for readers only.
   */
  const cardOf = (card: RowCard, scope: PressScope = "page") => {
    const heading = scope === "dialog";
    // In the row a swipe up on the photo card goes, waits or rests: the card's own button is for readers and keys only.
    const quietGo = scope === "page" && arrangement === "row";
    // The chosen wait or way home pressed again: in the row (where the swipe up waits or rests) the photo card's cue nudges.
    const onAgain = quietGo ? nudgeCue : undefined;
    // In the expanded map the bar at its foot goes or rests (mapBar), not the card's own button.
    const go = scope === "page";
    if (card.kind === "wait")
      return <WaitCard game={game} options={waitOptions} wait={wait} onPick={setWaitPick} onAgain={onAgain} onWait={(chosenWait) => onTravelWait(chosenWait.minutes)}
        heading={heading} quietGo={quietGo} />;
    if (card.kind === "stay")
      return <StayCard game={game} api={api} picked={sleepPick} onPick={setSleepPick} onAgain={onAgain} scope={scope} heading={heading} quietGo={quietGo} go={go} />;
    if (card.kind === "tour") return <TourCard game={game} onBook={onBookTour} onCancel={onCancelTour} heading={heading} />;
    if (card.kind === "shop") return <ShopCard game={game} onBuy={onBuyOutfit} onWear={onWearOutfit} onEnter={onEnterShop} heading={heading} quietGo={quietGo} />;
    if (card.kind === "locked") return <LockedCard hintJa={card.hintJa} heading={heading} />;
    return <PlaceCard game={game} entry={card.entry} api={api} scope={scope} map={scope === "page"} heading={heading}
      plan={planOf(card.id)} onPlan={(change) => changePlan(card.id, change)} quietGo={quietGo} go={go} />;
  };
  const readyAt = api.selection ? armedAt(api.selection) : 0;
  /** A place card's swipe up: its chosen event by its chosen way, while the place is the selection (else why not). */
  const swipeOf = (entry: PhotoCardEntry): CardSwipe => {
    const placeId = entry.place.id;
    const { event, way } = departureOf(entry, planOf(placeId));
    const go = way && api.isSelected({ kind: "place", placeId })
      ? (kind: PressKind) => api.pressRoute(placeId, event.event.id, way.route.mode, kind, "page") : null;
    return { go, readyAt, refuse: () => api.announce(refusalJa(event)), note: refusalNoteJa(refusalReasonsJa(event)) };
  };
  /**
   * The chosen card's swipe up (photo-cards.ts takesSwipe): a place's (swipeOf); 「待機」's waits the chosen wait (this
   * screen stays: its card comes back); a talking shop's goes in (its scenes open; it takes a swipe only while one can run);
   * 「ホテル」's rests by the chosen way home while it is the selection; or none.
   */
  const swipeFor = (card: RowCard): CardSwipe | null => {
    if (!takesSwipe(card)) return null;
    if (card.kind === "place") return swipeOf(card.entry);
    if (card.kind === "shop") return { go: () => { onEnterShop(); }, readyAt: 0, refuse: () => undefined, note: "" };
    if (card.kind === "wait")
      return { go: wait ? () => onTravelWait(wait.minutes) : null, readyAt: 0, stays: true, refuse: () => api.announce(WAIT_REFUSAL_JA),
        note: refusalNoteJa(WAIT_REFUSAL_REASON_JA) };
    const go = sleepWay && api.isSelected({ kind: "sleep" })
      ? (kind: PressKind) => api.pressSleepRoute(sleepWay.route.mode, sleepWay.route.viaPlaceId ?? null, kind, "page") : null;
    return { go, readyAt, refuse: () => api.announce(sleepRefusalJa(api.sleep.options)), note: refusalNoteJa(sleepRefusalReasonsJa(api.sleep.options)) };
  };
  // The expanded map's 「選んだ行き先」: the selected card's card, or a line for the current place or for no selection.
  const selectedCard = cardOfTarget(cards, target);
  const slot = selectedCard ? cardOf(selectedCard, "dialog")
    : target?.kind === "place" ? <p>{t("{place}（現在地）には、ここで始められる予定はありません。", { place: current.nameJa })}</p>
    : <p>{t("地図の印か「地点を名前で探す」で選ぶと、ここに行き先が出ます。")}</p>;
  // Its bar at the dialog's foot: the selected place's or 「ホテル」's way and 「行く」 or 「休む」 (none otherwise).
  const mapBar = selectedCard?.kind === "place" ? <PlaceGoBar game={game} entry={selectedCard.entry} api={api} plan={planOf(selectedCard.id)} />
    : selectedCard?.kind === "stay" ? <StayGoBar game={game} api={api} picked={sleepPick} /> : null;

  return <section className="free-time-hub photo-free-time" data-testid="free-time-hub" ref={hubRef}>
    {backdrop ? <FreeTimeBackdrop cityId={game.currentCityId} /> : <div className="photo-backdrop" aria-hidden="true" />}
    {/* The colour of the time of day over it (time-of-day.ts; it eases over when the clock moves while the screen shows). */}
    <div className="free-time-tint" aria-hidden="true" style={{ backgroundColor: timeOfDayTint(game.travel.minute) }} />
    {/* The screen's name for readers and for the focus after a screen change (the row shows the rest). */}
    <h1 className="sr-only" tabIndex={-1}>{t("{city}の行き先", { city: city.nameJa })}</h1>
    <HudScreenTool>
      <button type="button" className="hud-tool" data-testid="map-expand" aria-label={t("地図を大きく見る")} onClick={() => setMapOpen(true)}>
        <Icon name="map" /><span className="hud-tool-word">{t("地図")}</span>
      </button>
    </HudScreenTool>
    <CityProgress game={game} onEpilogue={onEpilogue} />

    <section className="photo-menu" aria-label={t("{city}の行き先", { city: city.nameJa })} data-testid="travel-menu">
      {/* 「待機」 is named only while one of its waits can be made (late in the evening none can). Out of money for good in this
          city, the line says so and points to ロード instead (B1, 2026-11-13: running short is part of play, and nothing ends the trip). */}
      {noPlace && <p className="photo-menu-note">{outOfMoney
        ? t("旅行予算が足りず、この街で今できることがありません。メニューの「セーブ・ロード」で前のセーブに戻れます。")
        : wait ? t("今すぐ行ける場所はありません。「ホテル」で休むか、「待機」で時間を待てます。") : t("今すぐ行ける場所はありません。「ホテル」で休めます。")}</p>}
      <div className="photo-stage">
        <CardProbe />
        {/* The chosen card's sheets and confirmations are held here: the row and the list draw the card in different
            places, and turning the phone moves it between them (held-state.tsx). */}
        <HeldStateProvider chosenId={chosen.id}>
          <PhotoCardPicker game={game} cards={cards} chosenId={chosen.id} onChoose={chooseCard} arrangement={arrangement}
            recommendedId={recommendedMainId} nearestId={nearestId} card={cardOf(chosen)} swipe={swipeFor(chosen)} joining={joining} />
        </HeldStateProvider>
      </div>
      <TravelRentals game={game} onRent={onRent} />
      <Announce message={api.message} testId="travel-announce" />
    </section>

    <FreeTimeExtras game={game} nextCityName={nextCityName} onDepart={onDepart} />
    {/* Hidden: its height is the visible height with the browser's bars shown (100svh). */}
    <div className="free-time-svh-probe" aria-hidden="true" />

    {mapOpen && <PlaceMapDialog game={game} events={candidates} places={mapMarks} selectedId={api.selectedMarkerId}
      onMarker={(placeId, kind) => api.pressMarker(placeId, kind, false, "dialog")} onFocusEnd={api.focusEnd} onClose={() => setMapOpen(false)}
      selection={{ message: api.message, slot, bar: mapBar }} />}
  </section>;
}

/** How long a nudge of the swipe cue lasts (photo-free-time.css photo-card-nudge, with some room). */
const NUDGE_MS = 800;

/**
 * The chosen 「待機」 wait or way home pressed again (2026-11-14, the UI audit: a press there only chooses): the chosen
 * photo card's swipe cue nudges (photo-free-time.css `data-nudge`), since the swipe up is what waits or rests. In the
 * row only (the list and the expanded map show their own 「待つ」 and 「休む」).
 */
function useCueNudge(hub: { current: HTMLElement | null }) {
  const timer = useRef(0);
  useEffect(() => () => window.clearTimeout(timer.current), []);
  return useCallback(() => {
    const card = hub.current?.querySelector<HTMLElement>(".photo-cards:not(.is-list) > li[data-selected] > .photo-card[data-cue]");
    if (!card) return;
    // Again from the start when pressed again while it runs (a style read in between restarts the animation).
    card.removeAttribute("data-nudge");
    card.getBoundingClientRect();
    card.setAttribute("data-nudge", "");
    window.clearTimeout(timer.current);
    timer.current = window.setTimeout(() => card.removeAttribute("data-nudge"), NUDGE_MS);
  }, [hub]);
}

/** When a joining card's motion starts (photo-free-time.css photo-card-join's delay: the screen has appeared). */
const JOIN_DELAY_MS = MOTION.fast;
/** How long the cards count as joining (the motion's delay and length, with some room). */
const JOIN_MS = MOTION.long;

/**
 * The cards new to the row (2026-11-13, photo-cards.ts newCardIds): a destination the story opened (a date whose `when:`
 * came true, a night's encounter...) or a tour on offer, found against the cards the row has shown in this city during
 * this play (`seenCards`, GameApp's memory; without it nothing joins). When some appear (as the screen opens after a
 * scene, or while it shows), `onJoin` hears them in the row's order, they are dealt in (photo-free-time.css) and
 * card_new sounds once as they come. Returns the ids joining now.
 */
function useJoiningCards(game: GameState, cards: readonly RowCard[], seenCards: FreeTimeHubProps["seenCards"],
  onJoin: (fresh: readonly RowCard[]) => void): readonly string[] {
  const [joining, setJoining] = useState<readonly string[]>([]);
  const cityId = game.currentCityId;
  useLayoutEffect(() => {
    if (!seenCards) return;
    const seen = seenCards.current.get(cityId) ?? null;
    const ids = cards.map((card) => card.id);
    seenCards.current.set(cityId, new Set([...(seen ?? []), ...ids]));
    const fresh = newCardIds(seen, ids);
    if (!fresh.length) return;
    setJoining(fresh);
    onJoin(fresh.map((id) => cards.find((card) => card.id === id)!));
  // Each row as it shows (the memory makes a second look find nothing new).
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [cards]);
  useEffect(() => {
    if (!joining.length) return;
    const sound = window.setTimeout(() => playSe("card_new"), JOIN_DELAY_MS);
    const done = window.setTimeout(() => setJoining([]), JOIN_MS);
    return () => {
      window.clearTimeout(sound);
      window.clearTimeout(done);
    };
  }, [joining]);
  return joining;
}

/** A hidden middle card with a two-line name and its swipe cue: its height (larger text included) chooses row or list. */
function CardProbe() {
  return <div className="photo-card-probe" aria-hidden="true">
    <span className="photo-card is-story">
      <span className="photo-card-photo" />
      <span className="photo-card-text">
        <span className="photo-card-name">行き先の<br />名前</span>
        <span className="photo-card-cue" />
      </span>
    </span>
  </div>;
}

/**
 * Row or list (photo-cards.ts chooseArrangement), from the measured header, reference card and visible height (the
 * hidden 100svh probe, so a collapsing address bar never switches it), re-measured when any of them changes size or
 * the phone turns. Also gives the page a top scroll padding (the header) so focus moves and scrolling into view never
 * leave a control under it. Removed when free time ends.
 */
function useFreeTimeArrangement() {
  const [arrangement, setArrangement] = useState<CardArrangement>("row");
  const layout = useCallback((hub: HTMLElement | null) => {
    const shell = hub?.closest<HTMLElement>(".app-shell");
    if (!hub || !shell) return;
    const root = document.documentElement.style;
    const sideways = window.matchMedia(SIDE_BY_SIDE_QUERY);
    const height = (element: Element | null) => element?.getBoundingClientRect().height ?? 0;
    const parts = () => [shell.querySelector(".journey-hud"), hub.querySelector(".photo-card-probe"), hub.querySelector(".free-time-svh-probe")];
    let frame = 0;
    const update = () => {
      const [hudBox, cardBox, viewportBox] = parts();
      const hud = height(hudBox);
      root.scrollPaddingTop = `${hud}px`;
      setArrangement(chooseArrangement({ viewport: height(viewportBox), hud, card: height(cardBox), sideways: sideways.matches }));
    };
    const later = () => {
      cancelAnimationFrame(frame);
      frame = requestAnimationFrame(update);
    };
    update();
    const resized = new ResizeObserver(later);
    for (const element of parts()) if (element) resized.observe(element);
    sideways.addEventListener("change", later);
    return () => {
      cancelAnimationFrame(frame);
      resized.disconnect();
      sideways.removeEventListener("change", later);
      root.scrollPaddingTop = "";
    };
  }, []);
  return { layout, arrangement };
}
