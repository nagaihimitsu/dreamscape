import { getActiveBattleContent, getBattleObservationLandmarkId, advanceBattle, answerBattle, battleChoiceDisplay, battleDialogueStop, canSubmitBattleEvidence, canToggleReasoningClue, chooseBattle, pressBattleClaim, selectReasoningClue, submitBattleEvidence } from "./battle";
import { getBattleResultExits } from "./chapter";
import { advanceCompletedJourneyCity, getPlayerDeparture, isJourneyComplete } from "./city-travel";
import { deliverSns } from "./sns";
import { recordAlbumPhoto } from "./album";
import { recordGlossaryTerms } from "./glossary";
import { metPersonIds, recordMetTimes } from "./met-people";
import { advanceOccasion, closeRomanceEnding, completeArrivalLogo, enterShop, openOccasion, shopScenesNow } from "./occasion";
import { screenFor } from "./screen";
import { secureRomanceRoll } from "../random/romance-source";
import {
  activeSceneEntry, advanceScene, chooseScene, continueAfterScene, sceneCanFinish, finishScene, leaveBattleToFreeTime,
  getSceneOptionAvailability, proceedFromTourism,
} from "./scene";
import { answerSceneQuiz, canSubmitSceneEvidence, canToggleSceneClue, pressSceneClaim, selectSceneClue, submitSceneEvidence } from "./scene-quiz";
import { frameCall } from "../story/runtime";
import { advanceCityEpilogue, canReadCityEpilogue, chooseCityEpilogue, epilogueChoiceDisplay } from "./epilogue";
import { advanceDate, chooseDate, dateChoiceDisplay, finishDate, type GameState } from "./game";
import { getDayEnd, type NightAction } from "./day-end";
import { openTourism, advanceTourismGuide, chooseTourismGuide, discoverClue, getDiscoverableClueIds, guideChoiceDisplay, landmarkHasGuide, replayTourismGuide } from "./tourism";
import { getTravelDestinations, getTravelWaitOptions } from "./travel-destinations";
import { miniGameOutcomeChoice, openMiniGame, type MiniGameScene } from "./minigame";
import { miniGameDefinition } from "../minigames/registry";
import { miniGameChoice } from "../minigames/tag";
import { getRentalOffers, rentTransport } from "./transport";
import { bookTour, cancelTourBooking, continueTour, getTourOffers } from "./tour";
import { buyOutfit, canChangeOutfit, ownedOutfitIds, shopOutfits, wearOutfit } from "./outfits";
import {
  beginTravelEvent, finishTravelEventIfComplete, getTravelEventAvailability, getTravelSleepOptions, sleepAtHotel, waitForTravel,
  type TravelMode,
} from "./travel-game";

/**
 * One player action as the game applies it: the change, the map event it completes, and the
 * automatic departure of a completed city, as one snapshot (the one that is saved). Returns
 * `previous` itself when the action changed nothing.
 */
export function applyPlayerAction(previous: GameState, change: (state: GameState) => GameState, nextRoll: () => number = secureRomanceRoll): GameState {
  // The action, its occasion run to its next stop (4.1), the trip's window, the tour's next steps (a booked tour's start on its
  // morning, a running tour's legs after its visit; tour stage 2a), the city's automatic move, the occasion that move opened
  // (its negative scenes start in the same action), and the album's photo and 旅の図鑑's terms of the line then on screen.
  // Nothing runs after an action that changed nothing (a load is never changed).
  const changed = finishTravelEventIfComplete(previous, advanceOccasion(change(previous), nextRoll));
  if (changed === previous) return previous;
  // The people the action meets are recorded where and when it met them (met-times.ts): those met before the city's
  // automatic move at the city left, the others (its arrival's) after it.
  const before = metPersonIds(previous);
  const toured = recordMetTimes(continueTour(changed, nextRoll), before);
  // The line the action leaves on screen takes its # photo: into the album (once per image; album.ts) and its # term:
  // terms into 旅の図鑑 (once per term; glossary.ts).
  const done = recordMetTimes(recordGlossaryTerms(recordAlbumPhoto(advanceOccasion(advanceCompletedJourneyCity(toured, toured.revision), nextRoll))), before);
  // The SNS (src/domain/sns.ts): what arrives is checked at night, as the night screen shows (getDayEnd: free time at 21:00 or
  // later with nothing open; a rest and leaving a city check in their own steps), and once more as the journey ends.
  return getDayEnd(done) || (isJourneyComplete(done) && !isJourneyComplete(previous)) ? deliverSns(done) : done;
}

/**
 * A control a screen offers that changes the game (the name of the screen is in each group).
 * Presentation-only controls (logs, translations, the English note, settings, the clue book's
 * page turning) are not actions.
 */
export type PlayerAction =
  // Free time (FreeTimeHub: PhotoCardFreeTime): PlaceCard's ways (TravelRentals: 借りる; TravelTours: 予約する・予約を取り消す),
  // StayCard and the wait card (待機・休む), FreeTimeExtras (出発), CityProgress.
  | { kind: "travel"; eventId: string; mode: TravelMode }
  | { kind: "rent"; modeId: string }
  | { kind: "book_tour"; tourId: string; offerId: string }
  | { kind: "cancel_tour" }
  // The shop's card (ShopCard: 買う) and the header's 「服」 (HudOutfits: 普段の服 or an outfit bought; 2026-11-20).
  | { kind: "buy_outfit"; outfitId: string }
  | { kind: "enter_shop" }
  | { kind: "wear_outfit"; outfitId: string | null }
  | { kind: "wait"; minutes: number }
  | { kind: "rest"; mode: TravelMode; viaPlaceId: string | null }
  | { kind: "depart" }
  | { kind: "read_epilogue" }
  // An arrival's city-name logo over its scene (SceneScreen; it ends by itself).
  | { kind: "arrival_logo" }
  // The city epilogue: EpilogueScreen.
  | { kind: "epilogue_next" }
  | { kind: "epilogue_choose"; index: number }
  // Sightseeing: TourismScreen, ObservationViewer, the clue book's 「資料を読む」.
  | { kind: "guide_next" }
  | { kind: "guide_choose"; index: number }
  | { kind: "guide_again" }
  | { kind: "discover"; clueId: string }
  | { kind: "observation_next" }
  // Place encounters: SceneScreen.
  | { kind: "scene_choose"; index: number }
  | { kind: "scene_next" }
  | { kind: "scene_finish" }
  // A scene's quiz and reasoning quiz (docs/17 stage 2; its explanation goes on with scene_next).
  | { kind: "scene_answer"; optionId: string }
  | { kind: "scene_press" }
  | { kind: "scene_evidence_toggle"; clueId: string }
  | { kind: "scene_evidence_submit" }
  // Battles: BattleScreen, ReasoningPanel, the clue book (evidence, 「観光に戻って調べる」).
  | { kind: "battle_next" }
  | { kind: "battle_choose"; index: number }
  | { kind: "battle_answer"; optionId: string }
  | { kind: "battle_press" }
  | { kind: "evidence_toggle"; clueId: string }
  | { kind: "evidence_submit" }
  | { kind: "battle_observe"; landmarkId: string }
  | { kind: "battle_epilogue" }
  | { kind: "battle_leave" }
  // A line's # minigame: in any of those scenes (ChoicePoint, docs/13 1.5): played, its outcome takes its choice.
  | { kind: "minigame"; outcome: string }
  // Dates: RomanceScene.
  | { kind: "date_choose"; index: number }
  | { kind: "date_next" }
  | { kind: "date_finish" }
  // The 「交際開始」 screen (a step of the date's occasion, 3.9 (c)).
  | { kind: "romance_close" };

/**
 * What the player can do now: every enabled control of the screen this state shows, built from
 * the same availability rules the screens use (GameApp picks the screen by the same order:
 * encounter, epilogue, sightseeing, battle, date, free time). Used by the exploration tests;
 * when a screen gains or changes a control, change this list with it. Free time at the day's end
 * (21:00 or later, getDayEnd) offers what its night screen does: the night actions open now and
 * the rest by its one way home (alone when there is none: the game then rests by itself).
 */
export function listPlayerActions(state: GameState): PlayerAction[] {
  const screen = screenFor(state);
  // A line's # minigame: shows its start in place of the choices: what the player can end it with is its outcomes.
  const played = miniGameActions(state);
  if (screen === "romance_ending") return [{ kind: "romance_close" }];
  const encounter = screen === "scene" ? state.activeScene : null;
  if (encounter) {
    if (state.occasion?.logo) return [{ kind: "arrival_logo" }];
    const called = sceneCallActions(state);
    if (called) return called;
    if (encounter.frame.choices.length)
      return played ?? encounter.frame.choices.filter((choice) => getSceneOptionAvailability(state, choice.index).available)
        .map((choice) => ({ kind: "scene_choose", index: choice.index }));
    return [sceneCanFinish(state) ? { kind: "scene_finish" } : { kind: "scene_next" }];
  }
  const epilogue = state.activeEpilogue;
  if (epilogue) {
    if (epilogue.frame.choices.length)
      return played ?? epilogue.frame.choices.filter((choice) => epilogueChoiceDisplay(state, choice.index).show === "open")
        .map((choice) => ({ kind: "epilogue_choose", index: choice.index }));
    return [{ kind: "epilogue_next" }];
  }
  const tourism = state.activeTourism;
  if (tourism) {
    if (tourism.phase === "guide" && tourism.frame?.choices.length)
      return played ?? tourism.frame.choices.filter((choice) => guideChoiceDisplay(state, choice.index).show === "open")
        .map((choice) => ({ kind: "guide_choose", index: choice.index }));
    if (tourism.phase === "guide") return [{ kind: "guide_next" }];
    return [
      { kind: "observation_next" }, ...(landmarkHasGuide(tourism.landmarkId) ? [{ kind: "guide_again" as const }] : []),
      ...getDiscoverableClueIds(state).map((clueId) => ({ kind: "discover" as const, clueId })),
    ];
  }
  const battle = state.activeBattle;
  if (battle) {
    const observe = getBattleObservationLandmarkId(state);
    const back: PlayerAction[] = observe ? [{ kind: "battle_observe", landmarkId: observe }] : [];
    // A flow battle's conversation may stop at its choices (stage 5).
    if (battle.phase === "dialogue" && battleDialogueStop(battle) === "choices")
      return [...played ?? battle.frame!.choices.filter((choice) => battleChoiceDisplay(state, choice.index).show === "open")
        .map((choice) => ({ kind: "battle_choose" as const, index: choice.index })), ...back];
    if (battle.phase === "dialogue" || battle.phase === "feedback") return [{ kind: "battle_next" }, ...back];
    if (battle.phase === "question") {
      const { quiz } = getActiveBattleContent(battle);
      return [
        ...quiz.questions[battle.roundIndex].options.map((option) => ({ kind: "battle_answer" as const, optionId: option.id })),
        ...back,
      ];
    }
    if (battle.phase === "reasoning") {
      const rule = getActiveBattleContent(battle).battle.reasoning!;
      return [
        ...rule.caseClueIds.filter((clueId) => canToggleReasoningClue(state, clueId)).map((clueId) => ({ kind: "evidence_toggle" as const, clueId })),
        ...(rule.kind === "contradiction" ? [{ kind: "battle_press" as const }] : []),
        ...(canSubmitBattleEvidence(state) ? [{ kind: "evidence_submit" as const }] : []),
      ];
    }
    const exits = getBattleResultExits(state);
    return [
      ...(exits.epilogue ? [{ kind: "battle_epilogue" as const }] : []),
      ...(exits.leave ? [{ kind: "battle_leave" as const }] : []),
      ...back,
    ];
  }
  const date = state.activeDate;
  if (date) {
    if (date.frame.choices.length) return played ?? date.frame.choices.filter((choice) => dateChoiceDisplay(state, choice.index).show === "open")
      .map((choice) => ({ kind: "date_choose", index: choice.index }));
    return [date.frame.ended ? { kind: "date_finish" } : { kind: "date_next" }];
  }
  const dayEnd = getDayEnd(state);
  if (dayEnd) return [...dayEnd.actions.flatMap((action) => nightPlayerActions(state, action)),
    { kind: "rest" as const, mode: dayEnd.way.mode, viaPlaceId: dayEnd.way.viaPlaceId ?? null }];
  return [
    ...getTravelDestinations(state).candidates.flatMap((event) => event.routes
      .filter((route) => getTravelEventAvailability(state, event.id, route.mode).available)
      .map((route) => ({ kind: "travel" as const, eventId: event.id, mode: route.mode }))),
    ...(canReadCityEpilogue(state) ? [{ kind: "read_epilogue" as const }] : []),
    ...(getPlayerDeparture(state) ? [{ kind: "depart" as const }] : []),
    ...getTravelWaitOptions(state).filter((option) => option.available).map((option) => ({ kind: "wait" as const, minutes: option.minutes })),
    ...getRentalOffers(state).filter((choice) => choice.available).map((choice) => ({ kind: "rent" as const, modeId: choice.offer.modeId })),
    ...getTourOffers(state).filter((choice) => choice.available).map((choice) => ({ kind: "book_tour" as const, tourId: choice.tour.id, offerId: choice.offer.id })),
    ...(state.tour?.status === "booked" ? [{ kind: "cancel_tour" as const }] : []),
    ...shopOutfits(state).filter((choice) => choice.available).map((choice) => ({ kind: "buy_outfit" as const, outfitId: choice.outfit.id })),
    ...(shopScenesNow(state).length ? [{ kind: "enter_shop" as const }] : []),
    ...(canChangeOutfit(state) ? [null, ...ownedOutfitIds(state)].filter((id) => id !== (state.outfit ?? null))
      .map((outfitId) => ({ kind: "wear_outfit" as const, outfitId })) : []),
    ...getTravelSleepOptions(state).filter((option) => option.plan.ok)
      .map(({ route }) => ({ kind: "rest" as const, mode: route.mode, viaPlaceId: route.viaPlaceId ?? null })),
  ];
}

/** The outcomes the mini-game open on screen can end on (miniGameAvailableOutcomes), as the player's actions; null: none open. */
function miniGameActions(state: GameState): PlayerAction[] | null {
  return miniGameAvailableOutcomes(state)?.map((outcome) => ({ kind: "minigame" as const, outcome })) ?? null;
}

/** The choice button of each scene (the one table from a scene's kind to its choice; docs/13 1.5). */
const CHOOSE_ACTION = {
  scene: "scene_choose", epilogue: "epilogue_choose", guide: "guide_choose", battle: "battle_choose", date: "date_choose",
} as const satisfies Record<MiniGameScene, PlayerAction["kind"]>;
/** Whether each scene's choice button can be pressed now (the same rules as its screen's button). */
const CHOICE_OPEN = {
  scene: (state, index) => getSceneOptionAvailability(state, index).available,
  epilogue: (state, index) => epilogueChoiceDisplay(state, index).show === "open",
  guide: (state, index) => guideChoiceDisplay(state, index).show === "open",
  battle: (state, index) => battleChoiceDisplay(state, index).show === "open",
  date: (state, index) => dateChoiceDisplay(state, index).show === "open",
} as const satisfies Record<MiniGameScene, (state: GameState, index: number) => boolean>;

/**
 * The outcomes of the mini-game open on screen (openMiniGame) whose choices can be taken now, in the game's order: its
 * play ends on one of them (a play that ends on another takes its declared fallback; fallback.ts, docs/13 4.2). Null: none open.
 */
/**
 * The controls of the open scene at a quiz's or the reasoning quiz's call (docs/17 stage 2), as SceneScreen shows them: the
 * question's answers, the explanation's 「次へ」 (and the line before a call), the clues to choose, 追及 (B) and the evidence.
 */
function sceneCallActions(state: GameState): PlayerAction[] | null {
  const active = state.activeScene;
  if (!active || (!active.call && !frameCall(active.frame))) return null;
  if (active.call === "question") {
    const question = activeSceneEntry(active).quiz?.[active.answers?.length ?? 0];
    return question?.options.map((option) => ({ kind: "scene_answer" as const, optionId: option.id })) ?? [];
  }
  if (active.call === "reasoning") {
    const rule = activeSceneEntry(active).reasoning!;
    return [
      ...rule.caseClueIds.filter((clueId) => canToggleSceneClue(state, clueId)).map((clueId) => ({ kind: "scene_evidence_toggle" as const, clueId })),
      ...(rule.kind === "contradiction" ? [{ kind: "scene_press" as const }] : []),
      ...(canSubmitSceneEvidence(state) ? [{ kind: "scene_evidence_submit" as const }] : []),
    ];
  }
  return [{ kind: "scene_next" }];
}

export function miniGameAvailableOutcomes(state: GameState): string[] | null {
  const game = openMiniGame(state);
  const definition = game && miniGameDefinition(game.tag.id);
  if (!game || !definition) return null;
  return definition.outcomes.flatMap((outcome) => {
    const choice = miniGameChoice(game.choices, game.tag, outcome.id);
    return choice && CHOICE_OPEN[game.scene](state, choice.index) ? [outcome.id] : [];
  });
}

/**
 * A mini-game's outcome (docs/13 1.5): the choice whose `# option:` is the outcome's, taken through the same action as the
 * scene's choice button. Unchanged when the revision moved on, no mini-game is open or its choice cannot be taken.
 */
export function chooseMiniGameOutcome(state: GameState, outcome: string, revision: number, nextRoll: () => number = secureRomanceRoll): GameState {
  if (state.revision !== revision) return state;
  return playerActionChange({ kind: "minigame", outcome }, nextRoll)(state);
}

/** A night screen's button as the actions it offers (GameApp wires it to the same control as in free time). */
function nightPlayerActions(state: GameState, action: NightAction): PlayerAction[] {
  if (action === "book_tour")
    return getTourOffers(state).filter((choice) => choice.available).map((choice) => ({ kind: "book_tour" as const, tourId: choice.tour.id, offerId: choice.offer.id }));
  return [{ kind: action }];
}

/** The change a screen commits for `action` (with the shown revision), as GameApp wires each control. */
export function playerActionChange(action: PlayerAction, nextRoll: () => number): (state: GameState) => GameState {
  return (state) => {
    const revision = state.revision;
    switch (action.kind) {
      case "travel": return beginTravelEvent(state, action.eventId, action.mode, revision, nextRoll);
      case "wait": return waitForTravel(state, action.minutes, revision);
      case "rent": return rentTransport(state, action.modeId, revision);
      case "book_tour": return bookTour(state, action.tourId, action.offerId, revision);
      case "cancel_tour": return cancelTourBooking(state, revision);
      case "buy_outfit": return buyOutfit(state, action.outfitId, revision);
      case "enter_shop": return enterShop(state, revision, nextRoll);
      case "wear_outfit": return wearOutfit(state, action.outfitId, revision);
      case "rest": return sleepAtHotel(state, action.mode, revision, action.viaPlaceId, nextRoll);
      case "depart": return openOccasion(state, { kind: "depart" }, revision, nextRoll);
      case "read_epilogue": case "battle_epilogue": return openOccasion(state, { kind: "epilogue" }, revision, nextRoll);
      case "arrival_logo": return completeArrivalLogo(state, revision);
      case "epilogue_next": return advanceCityEpilogue(state, revision);
      case "epilogue_choose": return chooseCityEpilogue(state, action.index, revision, nextRoll);
      case "guide_next": return advanceTourismGuide(state, revision);
      case "guide_choose": return chooseTourismGuide(state, action.index, revision, nextRoll);
      case "guide_again": return replayTourismGuide(state, revision);
      case "discover": return discoverClue(state, action.clueId, revision);
      case "observation_next": return proceedFromTourism(state, revision, nextRoll);
      case "scene_choose": return chooseScene(state, action.index, revision, nextRoll);
      case "scene_next": return continueAfterScene(state, advanceScene(state, revision), nextRoll);
      case "scene_finish": return continueAfterScene(state, finishScene(state, revision), nextRoll);
      case "scene_answer": return answerSceneQuiz(state, action.optionId, revision);
      case "scene_press": return pressSceneClaim(state, revision);
      case "scene_evidence_toggle": return selectSceneClue(state, action.clueId, revision);
      case "scene_evidence_submit": return submitSceneEvidence(state, revision);
      case "battle_next": return advanceBattle(state, revision);
      case "battle_choose": return chooseBattle(state, action.index, revision, nextRoll);
      case "battle_answer": return answerBattle(state, action.optionId, revision);
      case "battle_press": return pressBattleClaim(state, revision);
      case "evidence_toggle": return selectReasoningClue(state, action.clueId, revision);
      case "evidence_submit": return submitBattleEvidence(state, revision);
      case "battle_observe": return openTourism(state, action.landmarkId);
      case "battle_leave": return leaveBattleToFreeTime(state, revision, nextRoll);
      case "minigame": {
        const choice = miniGameOutcomeChoice(state, action.outcome);
        return choice ? playerActionChange({ kind: CHOOSE_ACTION[choice.scene], index: choice.index }, nextRoll)(state) : state;
      }
      case "date_choose": return chooseDate(state, action.index, revision);
      case "date_next": return advanceDate(state, revision);
      case "date_finish": return finishDate(state, revision);
      case "romance_close": return closeRomanceEnding(state, revision, nextRoll);
    }
  };
}
