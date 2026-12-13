import { useEffect, useLayoutEffect, useRef, useState, type KeyboardEvent as ReactKeyboardEvent, type MouseEvent as ReactMouseEvent } from "react";
import { currencyForCity, formatMoneyForCity } from "../content/currency";
import { encounters } from "../content/encounters";
import { getCities, getCityContent, presentation } from "../content";
import { itemUsableIn } from "../domain/item-cities";
import { itemLines } from "../domain/item-lines";
import type { TravelPlace } from "../content/travel-schemas";
import { DismissLayer } from "../components/DismissLayer";
import { DIALOGUE_LINE_ATTRIBUTE } from "../components/scene-tap";
import { HeldItems } from "../components/HeldItems";
import { HudOutfits, type OutfitOption } from "../components/HudOutfits";
import { characterPicture } from "../components/character-catalog";
import { canChangeOutfit, ownedOutfits } from "../domain/outfits";
import { HUD_SCREEN_TOOL_ID } from "../components/HudScreenTool";
import { Icon } from "../components/icons";
import { NewDot, Sparkle, SPARKLE_MS, useCuePlaying } from "../components/fx";
import { playSe } from "../audio/sound-effects";
import { vibrate } from "../audio/vibration";
import type { GameState } from "../domain/game";
import { itemDefinition } from "../domain/item-cities";
import { spentItemIds } from "../domain/item-changes";
import { tourLegUnderway } from "../domain/tour";
import { getGameWeekday } from "../domain/travel";
import { hudPlaceName, placeDisplayName, type MapCity } from "../features/journey/travel-labels";
import { formatTravelTime } from "../features/journey/travel-time";
import { moneyLength, weekdayLabel } from "./journey-hud-text";
import type { HudView } from "./hud-view";
import { flightTokens, itemsChange, numberChange, type Direction } from "./hud-cues";
import { FLIGHT_TOTAL_MS, HudFlight } from "./HudFlight";
import { ClueRecordedNotice } from "./ClueRecordedNotice";
import { ItemGainNotice } from "./ItemGainNotice";
import { ItemShowFlight } from "../components/ItemShow";
import { ItemOutFlight } from "../components/ItemOut";
import { PhotoShowFlight, type PrintFlight } from "../components/PhotoShow";
import type { ItemShowLeave } from "./useItemShowLeave";
import { noticeHolds, useNotices, useSaveMark, type NoticeStore } from "./notice-store";
import { useMeasuredHeight } from "../components/useMeasuredHeight";
import "./journey-hud.css";
import "./hud-effects.css";
import { MOTION, NOTICE } from "../components/motion";
import { focusQuietly } from "../components/scene-focus";

import { t } from "../i18n";
/** Every loaded city's map (place IDs are unique across them), for a background that names its place by placeId. */
const mapCities = (): MapCity[] => getCities().map((city) => {
  const { travel, travelSettings } = getCityContent(city.id);
  return { hotelPlaceId: travelSettings.hotelPlaceId, places: travel.places };
});

/** How long the bounce of 「旅の記録」 as a photo's print lands plays, its flight included (milliseconds; hud-effects.css). */
const PHOTO_LANDING_MS = MOTION.long;
/** How long a save's ribbon plays on 「セーブ・ロード」 (milliseconds; hud-effects.css). */
const SAVE_MARK_MS = MOTION.slow;

/**
 * What ≡メニュー's panel opens; 画面の出典 lists the photos free time shows (cards, a backdrop photo), the recap card's
 * place photo (also on the night screen) or a story scene's registered photo (its credits: the scene shows no 出典 of its
 * own, nor does a quiz answer's reveal of the same photo; 2026-11-15), the sources of a quiz answer's explanation and of
 * the clue book's clues (2026-11-20: off the quiz card and the clue book), and opens 出典・権利の一覧 (2026-11-20).
 */
type MenuActions = {
  /** 「セーブ・ロード」: the dialog of the journey's slots, to save into or load from one (SaveSlots.tsx's SaveLoadDialog). */
  onSaveLoad: () => void;
  /**
   * 「旅の記録」: the journey's SNS and 写真 (TravelLog.tsx; 2026-11-19, アルバム made one with it; 2026-11-27, 「体験」 made
   * the SNS); its 📱 in the header (HudRecordTools).
   */
  onRecords: () => void;
  /**
   * A photo taken that 旅の記録's 「写真」 has not shown yet (2026-11-25), or something arrived that its 「SNS」 has not
   * (2026-11-27): a dot on 「旅の記録」 (its 📱).
   */
  recordsNew?: boolean;
  /**
   * 「ノート」: 旅のことば and 旅の図鑑 in one dialog (NoteDialog.tsx; 2026-11-20); none for a journey with neither. Its 🗒️ in
   * the header (HudRecordTools).
   */
  onNote?: () => void;
  /** Its name: 「ノート」, or its page's name for a note of one page (noteName). */
  noteLabel?: string;
  /** 「画面の出典」 (PhotoCredits.tsx's ScreenCredits; 2026-11-20): the screen's photos and sources, and the way into 出典・権利の一覧. */
  onScreenCredits?: () => void;
  onSettings: () => void;
  /** 移動画面に戻る（Debug）: only while Debug mode offers it (src/app/free-time-return.ts). */
  onReturnToFreeTime?: () => void;
  /** 旅行予算を足す（Debug）: normal play with Debug mode on only (src/app/DebugBudget.tsx). */
  onDebugBudget?: () => void;
};

/**
 * The header of every game screen (UI redesign §3.1): row 1 shows where and when
 * the couple are and what they have (display only; the budget at the right
 * end; the place name is never cut: it wraps), row 2 holds what can be
 * pressed, side by side at its right end (user decision 2026-11-11): 「ノート」, 「旅の記録」 and 「セーブ・ロード」
 * (HudRecordTools, 2026-11-28 and 2026-11-29), 「服」 once an outfit is bought (HudOutfits, 2026-11-20), the held items, the screen's own tool (free
 * time's 「地図」; HudScreenTool) and ≡メニュー (the game's main menu, named 「設定」
 * until 2026-11-14) with 画面の出典 and ゲームの設定.
 * Over a story scene
 * that waits for no choice (`view` "talk", hud-view.ts) the budget keeps its room but is not shown (journey-hud.css);
 * the row of keys, the held items and 「服」 too, is the same as in free time (2026-11-29 user decision).
 * Its height is measured as `--hud-h` for the reserves of the scenes it lies over.
 * Its feedback (2026-11-13 user decision; display only, for changes in play): the held items' キラリ, their
 * 「NEW」 and their float as one is given away, 「…を手に入れました」 under it (ItemGainNotice), coins and
 * coins flying into a rising budget (HudFlight), the dot of ノート and a save's ribbon on 「セーブ・ロード」, and a
 * line's item card (`# item_show:`) flying into the held items as its line goes (ItemShowFlight), and an item taken out
 * (`# item_out:`) going back into them (ItemOutFlight). The session's short words (a save, a load, a tour's end)
 * show in the same place for a moment, the clue's word (ClueRecordedNotice) and the item notices waiting behind them
 * (HudNotices). Those words and the save's ribbon are read from the notices' store (`notices`, notice-store.ts): they
 * draw again only what shows them.
 * A photo's print flies into 「旅の記録」 (over a quiet line, which hides the header, it fades where it was).
 */
export function JourneyHud({ game, place, view, sceneBackgroundId, replaced = 0, seenItemIds, onItemsSeen, noteNew = [], noteGleam, noteClues = false, holdNotices = false,
  itemFlight = null, itemOutFlight = null, photoFlight = null, notices, clock, onWearOutfit, ...actions }: {
  game: GameState; place: TravelPlace | undefined; view: HudView;
  /** The session's word, the clue words waiting and the save's ribbon (GameApp's notice store). */
  notices: NoticeStore;
  /** 「服」's choice (2026-11-20; outfits.ts wearOutfit): an outfit bought, or 普段の服 (null). */
  onWearOutfit?: (outfitId: string | null) => void;
  /**
   * The clock to show instead of the game's (GameApp: the night a rest slept from, while the night screen's 「ホテルで休みました。」
   * still shows; 2026-11-15: the morning's 「2日目 09:00」 and its sun waited for the tap).
   */
  clock?: Pick<GameState["travel"], "day" | "minute" | "calendar"> | null;
  /**
   * The background the story scene on screen draws its picture from (GameApp; none in free time or where a landmark's
   * photo shows): when it says where it is (`placeId`/`placeJa`), the place plate names that place (hudPlaceName).
   */
  sceneBackgroundId?: string;
  /** Counts the times a load (or Debug's return) put another game in place (GameApp): what it brings has no cue. */
  replaced?: number;
  /** The held items the player has looked at in the open detail during this play (GameApp's memory, seen-marks.ts). */
  seenItemIds?: ReadonlySet<string>;
  /** The detail opened on these held items: they are seen. */
  onItemsSeen?: (ids: readonly string[]) => void;
  /** The pages of 「ノート」 with something the player has not opened them on (their names): a dot on 「ノート」 and its item. */
  noteNew?: readonly string[];
  /**
   * Counts the clues recorded in play (GameApp): while a scene's 手がかり帳 is a page of 「ノート」 (`noteClues`; 2026-11-29)
   * each new count gleams on 「ノート」, as on the clue book's own button before.
   */
  noteGleam?: number;
  noteClues?: boolean;
  /** Holds 「…を手に入れました」 and the clue's word while something else shows under the header (ItemGainNotice's `hold`). */
  holdNotices?: boolean;
  /** A line's item card on its way out (`# item_show:`, GameApp's useItemShowLeave): into the bag when held and shown, else it fades. */
  itemFlight?: ItemShowLeave | null;
  /** A line's item taken out on its way back (`# item_out:`, GameApp's useItemShowLeave): into the bag when held and shown, else it fades. */
  itemOutFlight?: ItemShowLeave | null;
  /** A photo just taken whose large print's line has gone (GameApp, 2026-11-25): the print flies into 「旅の記録」, which bounces as it lands. */
  photoFlight?: PrintFlight | null;
} & MenuActions) {
  const measured = useMeasuredHeight("--hud-h");
  const [awake, wake] = useAwake();
  const shownClock = clock ?? game.travel;
  const weekday = getGameWeekday(shownClock.calendar);
  const money = formatMoneyForCity(game.currentCityId, game.travelBudget);
  // This city's items, and those carried through the journey from an earlier city (the item design §2.6).
  const items = encounters.items
    .filter((item) => itemUsableIn(game, item.id, game.currentCityId) && game.inventory[item.id] === "held")
    .map((item) => ({ id: item.id, name: item.nameJa, description: item.descriptionJa, lines: itemLines(game, item.linesJa), iconPath: item.iconPath }));
  const shown = view === "all";
  // The held items and 「服」 show also over a talk (2026-11-29); a quiet line hides the whole header.
  const keysShown = view !== "quiet";
  // 「服」 (2026-11-20): 普段の服 (the outfit this city gives her) and each outfit bought, her small picture in each.
  const bought = ownedOutfits(game);
  const outfitOptions: OutfitOption[] = [
    { id: null, name: t("普段の服"), picture: characterPicture("heroine", "neutral", { cityId: game.currentCityId }) },
    ...bought.map((outfit) => ({ id: outfit.id, name: outfit.nameJa, picture: characterPicture("heroine", "neutral", { costume: outfit.costume }) })),
  ];
  const outfitsCue = useSeenChange(bought.map((outfit) => outfit.id).join("\n"), keysShown, itemsChange, replaced);
  // The outfits' dot: one bought since the panel was last opened (a load brings none).
  const [outfitsOpenedAt, setOutfitsOpenedAt] = useState(0);
  // A quiet line hides the header (journey-hud.css): a focus left on one of its buttons goes to the line, which reads on.
  useEffect(() => {
    const focused = document.activeElement;
    if (view === "quiet" && focused instanceof HTMLElement && focused.closest(".journey-hud"))
      document.querySelector<HTMLElement>(`[${DIALOGUE_LINE_ATTRIBUTE}]`)?.focus({ preventScroll: true });
  }, [view]);
  const budgetCue = useSeenChange(game.travelBudget, shown, valueChange, replaced);
  const itemKey = items.map((item) => item.id).join("\n");
  // A line's item card flying into the bag: the bag's pop waits for it to land.
  const itemsCue = useSeenChange(itemKey, keysShown && !itemFlight && !itemOutFlight, itemsChange, replaced);
  const spentCue = useSeenChange(game.inventory, keysShown, spentChange, replaced);
  // item_pouch (and a short vibration) as a new item's picture pops and キラリ crosses the bag, not for the items a load
  // brings; item_give as one given away or used leaves it.
  useEffect(() => {
    if (!itemsCue) return;
    playSe("item_pouch");
    vibrate("item");
  }, [itemsCue]);
  useEffect(() => {
    if (spentCue) playSe("item_give");
  }, [spentCue]);
  // money as the budget changes in play (a payment or a receipt): the moment it changes, also while the header hides it;
  // not on the first showing nor for a load.
  usePlayChange(game.travelBudget, replaced, playMoney);
  // Coins into the budget as it rises (HudFlight), then the value's pop.
  const budgetRef = useRef<HTMLSpanElement>(null);
  const coins = budgetCue?.change.direction === "up" ? flightTokens(budgetCue.change.from, budgetCue.change.to) : 0;
  const coinsFlying = useCuePlaying(coins ? budgetCue?.count : undefined, FLIGHT_TOTAL_MS);
  const spentIcon = spentCue ? itemDefinition(spentCue.change[0])?.iconPath : undefined;
  const newItemIds = items.filter((item) => seenItemIds && !seenItemIds.has(item.id)).map((item) => item.id);
  // The last photo's print to fly into 「旅の記録」: kept after the flight, so the button does not bounce again.
  const [printKey, setPrintKey] = useState<number>();
  if (photoFlight && printKey !== photoFlight.key) setPrintKey(photoFlight.key);
  // In a tour's car (its leg's narration begun, the move not yet) the leg's label, not the place left behind; while the
  // scene shows a background that says where it is (a station, the hotel's alley in a finale), that place.
  const backdrop = sceneBackgroundId === undefined ? undefined : presentation.backgrounds[sceneBackgroundId];
  const placeJa = hudPlaceName(placeDisplayName(game, place), { legJa: tourLegUnderway(game)?.labelJa, backdrop },
    backdrop?.placeId ? mapCities() : []);
  return (
    // A landmark of its own (2026-11-29, an axe check: the place and the held items lay outside every landmark).
    <section className="journey-hud" aria-label={t("旅の状況")} data-testid="journey-bar" data-view={view} data-awake={awake || undefined}
      ref={measured} onMouseDown={keepFocusOffControls} onPointerDown={wake}>
      <div className="hud-status">
        {/* A new place shows its plate again in a talk, where it fades after a while (journey-hud.css). Words only, no
            marks before them (2026-11-25 user decision: the header as blended as it can be). */}
        <p key={placeJa} className="hud-plate" data-testid="journey-context">
          <span className="hud-place"><span className="sr-only">{t("現在地：")}</span>{placeJa}</span>
          <span className="hud-time">
            {t("{day}日目", { day: shownClock.day })}{weekday === undefined ? null : <span aria-label={weekdayLabel(weekday).spoken}>{weekdayLabel(weekday).short}</span>} {formatTravelTime(shownClock.minute)}
          </span>
        </p>
        <p className="hud-wallet">
          {/* A new key per change the player sees plays its cue once (journey-hud.css). */}
          <span key={`budget-${budgetCue?.count ?? 0}`} ref={budgetRef} className="travel-budget" data-cue={budgetCue?.change.direction} data-fly={coins ? "" : undefined}
            data-length={moneyLength(money)} aria-label={t("旅行予算 {amount}", { amount: `${game.travelBudget}${currencyForCity(game.currentCityId).unitJa}` })}>{money}</span>
        </p>
      </div>
      <div className="hud-actions">
        <HudRecordTools onNote={actions.onNote} noteLabel={actions.noteLabel} noteNew={noteNew} onRecords={actions.onRecords}
          recordsNew={actions.recordsNew} photoMark={printKey} noteGleam={noteGleam} noteClues={noteClues} onSaveLoad={actions.onSaveLoad} notices={notices} />
        <HudOutfits options={outfitOptions} worn={game.outfit ?? null} canChange={canChangeOutfit(game)}
          onWear={(id) => onWearOutfit?.(id)} gained={outfitsCue?.count} fresh={(outfitsCue?.count ?? 0) > outfitsOpenedAt}
          onSeen={() => setOutfitsOpenedAt(outfitsCue?.count ?? 0)} />
        <HeldItems items={items} gained={itemsCue?.count}
          spent={spentCue ? { count: spentCue.count, iconPath: spentIcon } : undefined}
          newIds={newItemIds} onSeen={() => onItemsSeen?.(items.map((item) => item.id))} />
        <nav className="hud-tools" aria-label={t("旅の操作")}>
          <span id={HUD_SCREEN_TOOL_ID} className="hud-screen-tool" />
          <HudMenu onScreenCredits={actions.onScreenCredits} onSettings={actions.onSettings} onReturnToFreeTime={actions.onReturnToFreeTime} onDebugBudget={actions.onDebugBudget} />
        </nav>
      </div>
      <HudNotices notices={notices} held={holdNotices || view === "quiet"} inventory={game.inventory} replaced={replaced} />
      {coinsFlying && <HudFlight key={`coins-${budgetCue?.count}`} count={coins} to={budgetRef} />}
      {itemFlight && <ItemShowFlight key={itemFlight.key} itemId={itemFlight.itemId} toBag={itemFlight.held && keysShown} />}
      {photoFlight && <PhotoShowFlight key={`photo-${photoFlight.key}`} flight={photoFlight} toRecords={view !== "quiet"} />}
      {itemOutFlight && <ItemOutFlight key={`out-${itemOutFlight.key}`} itemId={itemOutFlight.itemId} toBag={itemOutFlight.held && keysShown} />}
    </section>
  );
}

/**
 * The notices under the header, one at a time: the session's word first, then the clue's, then 「…を手に入れました」
 * (noticeHolds, from one snapshot of the store). `held`: JourneyHud's `holdNotices` or a quiet line. Their status
 * regions stay mounted with the header, so screen readers announce what comes into them; only this draws again as a word
 * comes or goes.
 */
function HudNotices({ notices, held, inventory, replaced }: { notices: NoticeStore; held: boolean; inventory: GameState["inventory"]; replaced: number }) {
  const now = useNotices(notices);
  const { clueWord, clueHeld, itemHeld } = noticeHolds(now, held);
  const { toast } = now;
  return (
    <>
      <ClueRecordedNotice notice={clueWord} hold={clueHeld} onDone={notices.dropClueWord} />
      <ItemGainNotice inventory={inventory} replaced={replaced} hold={itemHeld} />
      {/* The session's word (a save, a load, a tour's end): under the header like 「…を手に入れました」, taking no press and
          pushing nothing down; also over a quiet line (journey-hud.css), as it answers what the player just did. */}
      <div className="hud-toast-region" role="status" data-testid="session-toast">
        {toast && <p key={toast.key} className="item-gain-notice hud-toast ds-glass ds-toast">{toast.text}</p>}
      </div>
    </>
  );
}

type Cue<C> = { change: C; count: number };

/**
 * The changes of one of the header's values that the player has seen, for its cue (display only;
 * the header always shows the value itself). The budget waits for a choice over a story scene, the held
 * items for a line that is not quiet (`shown` false, hud-view.ts), so a change made while they are hidden counts when
 * they show again. Null until the first change; nothing on the first showing. `replaced`
 * (JourneyHud's): when it changes, the value then is taken as seen, with no cue.
 */
function useSeenChange<T, C>(value: T, shown: boolean, change: (seen: T, now: T) => C | null, replaced: number): Cue<C> | null {
  const seen = useRef({ value, replaced });
  const [cue, setCue] = useState<Cue<C> | null>(null);
  useEffect(() => {
    if (seen.current.replaced !== replaced) {
      seen.current = { value, replaced };
      return;
    }
    if (!shown) return;
    const found = change(seen.current.value, value);
    seen.current = { value, replaced };
    if (found !== null) setCue((last) => ({ change: found, count: (last?.count ?? 0) + 1 }));
  }, [value, shown, change, replaced]);
  return cue;
}
/** A budget that rose or fell, from what to what. */
const valueChange = (seen: number, now: number): { direction: Direction; from: number; to: number } | null => {
  const direction = numberChange(seen, now);
  return direction && { direction, from: seen, to: now };
};
/** The held items given away or used (not those a departure left behind). */
const spentChange = (seen: GameState["inventory"], now: GameState["inventory"]): string[] | null => {
  const spent = spentItemIds(seen, now);
  return spent.length ? spent : null;
};

/** Calls `onChange` as `value` changes in play: not on the first showing nor for a load (`replaced`, JourneyHud's). */
function usePlayChange(value: number, replaced: number, onChange: (before: number, now: number) => void) {
  const seen = useRef({ value, replaced });
  useEffect(() => {
    const before = seen.current;
    seen.current = { value, replaced };
    if (before.replaced === replaced && before.value !== value) onChange(before.value, value);
  }, [value, replaced, onChange]);
}
const playMoney = () => playSe("money");

/**
 * 🗒️「ノート」 and 📱「旅の記録」 at the left of the header's pressables (2026-11-28 user decision: left of the held items,
 * to open the note and the SNS and photos at once), and 「セーブ・ロード」 after them (2026-11-29 user decision): white
 * marks as the header's other tools, each opening its dialog (not in ≡メニュー too: 2026-11-29 user decision). Like ≡メニュー they show also over a talk that waits for no choice (2026-11-29 user decision; only a quiet line
 * hides the whole header). Their dots (`noteNew`, the note's pages with something new; `recordsNew`) are on them. Pressing one closes the free-time band's open 待機 menu and puts the focus on the button, so the dialog gives
 * it back as it closes (Safari does not focus a pressed button); the dialogs take no press for a moment
 * (settlePresses), so the second tap of a double tap presses nothing in them. `photoMark`: a photo's print lands on
 * 「旅の記録」 (it bounces); `noteGleam`: a clue recorded while 手がかり帳 is a page of the note gleams on 「ノート」; a save that
 * succeeded (the notices' store's `saveMark`) drops a small ribbon onto 「セーブ・ロード」, which fades (SaveMark).
 */
function HudRecordTools({ onNote, noteLabel = t("ノート"), noteNew, noteGleam, noteClues, onRecords, recordsNew = false, photoMark, onSaveLoad, notices }: {
  onNote?: () => void; noteLabel?: string; noteNew: readonly string[]; noteGleam?: number; noteClues: boolean; onRecords: () => void; recordsNew?: boolean;
  photoMark?: number; onSaveLoad: () => void; notices: NoticeStore;
}) {
  const gleaming = useCuePlaying(noteGleam, SPARKLE_MS) && noteClues;
  const photoLanding = useCuePlaying(photoMark, PHOTO_LANDING_MS);
  const press = (action: () => void) => (event: ReactMouseEvent<HTMLButtonElement>) => {
    focusQuietly(event.currentTarget);
    action();
  };
  const newIn = noteNew.join(t("と"));
  return (
    <div className="hud-records">
      {onNote && <button type="button" className="hud-tool fx-host" data-testid="hud-note" onClick={press(onNote)}>
        <Icon name="note" /><span className="hud-tool-word">{noteLabel}</span>
        <Sparkle playing={gleaming} cue={noteGleam} />
        {newIn && <NewDot label={t("{pages}に新しい項目あり", { pages: newIn })} />}
      </button>}
      <button type="button" className="hud-tool fx-host" data-testid="hud-records" data-photo-landing={photoLanding || undefined}
        onClick={press(onRecords)}>
        <Icon name="phone" /><span className="hud-tool-word">{t("旅の記録")}</span>
        {recordsNew && <NewDot label={t("新しい写真・投稿あり")} />}
      </button>
      <button type="button" className="hud-tool fx-host" data-testid="hud-save-load" onClick={press(onSaveLoad)}>
        <Icon name="save" /><span className="hud-tool-word">{t("セーブ・ロード")}</span>
        <SaveMark notices={notices} />
      </button>
    </div>
  );
}

/** A save's ribbon on 「セーブ・ロード」 while it plays (SAVE_MARK_MS); only this draws again as a save drops one. */
function SaveMark({ notices }: { notices: NoticeStore }) {
  const saveMark = useSaveMark(notices);
  const playing = useCuePlaying(saveMark, SAVE_MARK_MS);
  return playing ? <span key={saveMark} className="hud-save-mark" aria-hidden="true"><span className="hud-save-ribbon" /></span> : null;
}

/**
 * A press on the header's text (the place, the money) keeps the focus where it
 * is, as on a page's plain text, instead of dropping it to the page: the open
 * ≡メニュー panel then gives it back to its button (HudMenu).
 */
/**
 * Over a talk the keys stand faint (journey-hud.css; 2026-12-03 user decision: the immersion first): a tap anywhere on
 * the header brings them out clear for a while (NOTICE.long), each tap from its start again; then they step back.
 */
function useAwake(): [boolean, () => void] {
  const [taps, setTaps] = useState(0);
  const [awake, setAwake] = useState(false);
  useEffect(() => {
    if (!taps) return;
    setAwake(true);
    const timer = window.setTimeout(() => setAwake(false), NOTICE.long);
    return () => window.clearTimeout(timer);
  }, [taps]);
  return [awake, () => setTaps((count) => count + 1)];
}

function keepFocusOffControls(event: { target: EventTarget; preventDefault: () => void }) {
  if (event.target instanceof Element && !event.target.closest("button, a, input, select, summary, [tabindex]")) event.preventDefault();
}

/**
 * ≡メニュー (U2, U24; 「設定」 with a gear until 2026-11-14, renamed as it is the game's main menu): a disclosure button
 * with its small panel right under the header (APG Disclosure, not an ARIA menu: ordinary buttons, and Tab works as
 * everywhere else), its items: 画面の出典 (one item for free time's and a story scene's photos since 2026-11-20, on every
 * screen with the way into 出典・権利の一覧) and ゲームの設定 (U28); Debug's 移動画面に戻る comes last. セーブ・ロード, 旅の記録
 * and ノート are the header's own marks only (HudRecordTools; 2026-11-29 user decision: not in the menu too).
 * Opening moves the focus to the first item (ArrowUp/ArrowDown also move between the items); Esc closes and
 * returns it to ≡メニュー; leaving the group with the focus or a press elsewhere
 * closes it. A tap on the page outside the header only closes it (DismissLayer).
 * Choosing an item closes the panel and puts the focus on ≡メニュー before the action
 * runs, so a dialog it opens gives the focus back to ≡メニュー when it closes. The
 * panel then leaves from under the finger: ゲームの設定 opens a dialog that takes no press for a moment, so the second
 * tap of a double tap presses nothing that lay under it; 画面の出典 opens its dialog at once (the second tap lands
 * inside the dialog).
 */
function HudMenu({ onScreenCredits, onSettings, onReturnToFreeTime, onDebugBudget }: Pick<MenuActions, "onScreenCredits" | "onSettings" | "onReturnToFreeTime" | "onDebugBudget">) {
  const [open, setOpen] = useState(false);
  const group = useRef<HTMLDivElement>(null);
  const gear = useRef<HTMLButtonElement>(null);
  const panel = useRef<HTMLDivElement>(null);
  const backToGear = () => gear.current && focusQuietly(gear.current);

  useLayoutEffect(() => {
    if (open) panel.current?.querySelector("button")?.focus({ preventScroll: true });
  }, [open]);

  useEffect(() => {
    if (!open) return;
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key !== "Escape" || document.querySelector("dialog[open]")) return;
      event.preventDefault();
      setOpen(false);
      backToGear();
    };
    // A press on the header outside the group (another of its buttons, its text):
    // the panel closes and that button works as usual; on the text the focus,
    // which the press leaves where it was, goes back to ≡メニュー. The dismiss layer
    // handles presses on the rest of the page.
    const onPointerDown = (event: PointerEvent) => {
      const target = event.target instanceof Element ? event.target : null;
      if (!target || group.current?.contains(target) || target.closest(".dismiss-layer")) return;
      const focusWasInside = !!group.current?.contains(document.activeElement);
      setOpen(false);
      if (focusWasInside && !target.closest("button, a, input, select, summary, [tabindex]")) backToGear();
    };
    document.addEventListener("keydown", onKeyDown);
    document.addEventListener("pointerdown", onPointerDown, true);
    return () => {
      document.removeEventListener("keydown", onKeyDown);
      document.removeEventListener("pointerdown", onPointerDown, true);
    };
  }, [open]);

  const choose = (action: () => void) => () => {
    setOpen(false);
    backToGear();
    action();
  };
  const moveWithArrows = (event: ReactKeyboardEvent) => {
    if (event.key !== "ArrowDown" && event.key !== "ArrowUp") return;
    const buttons = [...(panel.current?.querySelectorAll("button") ?? [])];
    const index = buttons.indexOf(document.activeElement as HTMLButtonElement);
    if (index < 0) return;
    event.preventDefault();
    buttons[(index + (event.key === "ArrowDown" ? 1 : buttons.length - 1)) % buttons.length].focus();
  };
  return (
    <div
      className="hud-menu"
      ref={group}
      onBlur={(event) => {
        const next = event.relatedTarget;
        if (open && next instanceof Node && !group.current?.contains(next)) setOpen(false);
      }}
    >
      <button
        ref={gear}
        type="button"
        className="hud-tool fx-host"
        data-testid="hud-menu"
        aria-expanded={open}
        aria-controls="hud-menu-panel"
        onClick={() => {
          // No sound as the menu's panel opens or closes (user decision 2026-11-14): it is pressed often.
          setOpen(!open);
        }}
      >
        <Icon name="menu" /><span className="hud-tool-word">{t("メニュー")}</span>
      </button>
      <div id="hud-menu-panel" className="hud-menu-panel ds-glass ds-card" data-testid="hud-menu-panel" ref={panel} hidden={!open} onKeyDown={moveWithArrows}>
        {onScreenCredits && <button type="button" className="secondary" onClick={choose(onScreenCredits)}><Icon name="credit" />{t("画面の出典")}</button>}
        <button type="button" className="secondary" onClick={choose(onSettings)}><Icon name="sliders" />{t("ゲームの設定")}</button>
        {/* Last, apart from the items of normal play; it opens a confirmation that settles presses. */}
        {onReturnToFreeTime && <button type="button" className="secondary" onClick={choose(onReturnToFreeTime)}><Icon name="map" />移動画面に戻る（Debug）</button>}
        {onDebugBudget && <button type="button" className="secondary" data-testid="hud-debug-budget" onClick={choose(onDebugBudget)}><Icon name="coin" />旅行予算を足す（Debug）</button>}
      </div>
      {open && <DismissLayer owner={group.current} onClose={(focusWasInside) => {
        setOpen(false);
        if (focusWasInside) backToGear();
      }} />}
    </div>
  );
}
