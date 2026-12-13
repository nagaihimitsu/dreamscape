import { inEnglish } from "../i18n";
import { defaultJourneyId, getJourney, type Journey } from "../content/journeys";
import { DAY_END } from "./travel";
import { validateSceneState } from "./scene";
import {
  validateJourneyState,
} from "./chapter";
import { validateTourismState } from "./tourism";
import { balance, getCityContent } from "../content";
import { GAME_STATE_VERSION, gameStateSchema, nameReadingSchema, nameSchema, type GameState } from "./game-state-schema";
import { validateTravelState, validateGameHistory, validateStoryProgress } from "./game-state-validation";
import { validateOccasionState } from "./occasion";
import { validateTourState } from "./tour";
import { validateRoundTripState } from "./round-trip";
import { validateAlbum } from "./album";
import { validateGlossary } from "./glossary";
import { validateExhibits } from "./exhibits";
import { validateOutfits } from "./outfits";
import { validateLivedTimes } from "./lived-times";
import { validateDebugMet, validateMetTimes } from "./met-people";
import { validateSns } from "./sns";
import { EMPTY_SNS } from "./sns-state";
import { DEFAULT_DIFFICULTY, difficultySchema, startingBudget, type Difficulty } from "./difficulty";

export { GAME_STATE_VERSION, gameStateSchema } from "./game-state-schema";
export type { GameState } from "./game-state-schema";
export {
  completedDateCount, evaluateProgression, getPlayerAddress,
  canConfessSuccessfully, confessionResult, deferralAnswer,
} from "./romance-rules";

export interface Availability {
  available: boolean;
  reason: string;
}

export function createGame(
  playerName = balance.defaultPlayerName,
  heroineName = balance.defaultHeroineName,
  options: {
    journeyId: string;
    initialState?: NonNullable<Journey["initialState"]>;
    /** The reading of the player's name captured as it was typed (none: not known or not needed; the field is left out). */
    playerNameReading?: string;
    /** The difficulty chosen at the title (none: the default; difficulty.ts). */
    difficulty?: Difficulty;
  } = { journeyId: defaultJourneyId },
): GameState {
  const journey = getJourney(options.journeyId);
  if (!journey || journey.status !== "available" || journey.initialBudget === null)
    throw new Error(`Journey is not ready: ${options.journeyId}`);
  const cityId = journey.cities[0].id;
  const { travelSettings } = getCityContent(cityId);
  const initial = options.initialState ?? journey.initialState;
  const difficulty = difficultySchema.parse(options.difficulty ?? DEFAULT_DIFFICULTY);
  return {
    schemaVersion: GAME_STATE_VERSION,
    currentCityId: cityId,
    travel: { currentPlaceId: travelSettings.hotelPlaceId, hotelPlaceId: travelSettings.hotelPlaceId, day: 1, minute: 540, returnReserve: 0, returnDeadline: DAY_END, activeEvent: null, rentedModeIds: [], rideCounts: {}, temporaryFlags: [], todayPlaceIds: [],
      ...(journey.startWeekday === undefined ? {} : { calendar: { journeyDay: 1, cityStartJourneyDay: 1, startWeekday: journey.startWeekday } }) },
    travelBudget: startingBudget(journey.initialBudget ?? travelSettings.initialBudget, difficulty.economy),
    difficulty,
    ...(inEnglish ? { language: "en" as const } : {}),
    inventory: {},
    doneSceneIds: [],
    seenSceneIds: [],
    itemUses: {},
    storyProgress: { lines: {}, flags: [] },
    activeScene: null,
    observingScene: null,
    occasion: null,
    tour: null,
    completedTourIds: [],
    revision: 0,
    playerName: nameSchema.parse(playerName),
    heroineName: nameSchema.parse(heroineName),
    ...(options.playerNameReading === undefined ? {} : { playerNameReading: nameReadingSchema.parse(options.playerNameReading) }),
    affection: initial?.affection ?? 0,
    trust: initial?.trust ?? 0,
    spark: initial?.spark ?? 0,
    lastRejectedDateCount: null,
    romanceStage: initial?.romanceStage ?? 1,
    memories: [],
    album: [],
    glossary: [],
    exhibits: [],
    metTimes: [],
    sns: EMPTY_SNS,
    confessionStatus: initial?.confessionStatus ?? "none",
    endingReached: false,
    discoveredClueIds: [],
    completedCityIds: [],
  };
}

/**
 * ゲームの設定's 「名前を保存」, outside any scene: the names, and the reading of the player's name captured as it was
 * typed (undefined: not known or not needed, which removes a saved one). Nothing changes when one is not valid, or
 * when all three are as saved.
 */
export function setNames(
  state: GameState,
  playerName: string,
  heroineName: string,
  playerNameReading?: string,
): GameState {
  if (state.activeScene) return state;
  const player = nameSchema.safeParse(playerName),
    heroine = nameSchema.safeParse(heroineName),
    reading = playerNameReading === undefined ? undefined : nameReadingSchema.safeParse(playerNameReading);
  if (
    !player.success ||
    !heroine.success ||
    reading?.success === false ||
    (state.playerName === player.data && state.heroineName === heroine.data && state.playerNameReading === reading?.data)
  )
    return state;
  const { playerNameReading: _replaced, ...rest } = state;
  return {
    ...rest,
    playerName: player.data,
    heroineName: heroine.data,
    ...(reading ? { playerNameReading: reading.data } : {}),
    revision: state.revision + 1,
  };
}

export function validateGameState(input: unknown): GameState {
  const state = gameStateSchema.parse(input);
  validateTravelState(state);
  validateOccasionState(state);
  validateSceneState(state);
  validateTourismState(state);
  validateJourneyState(state);
  validateTourState(state);
  validateRoundTripState(state);
  validateGameHistory(state);
  validateStoryProgress(state);
  validateAlbum(state);
  validateGlossary(state);
  validateExhibits(state);
  validateOutfits(state);
  validateLivedTimes(state);
  validateMetTimes(state);
  validateDebugMet(state);
  validateSns(state);
  return state;
}
