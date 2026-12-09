/**
 * When a story scene starts or ends, a new screen appears under the finger.
 * A scene ends when a date finishes, a guide gives way to the observation,
 * 「問題へ進む」 or a scene ends; it starts when a destination
 * opens a date or a guide. The second tap of a quick double tap
 * on the line, the picture or the button that did it would press whatever is
 * there now: a control of the next screen (start another date,
 * answer a question) or the new scene's first line, read on
 * before it is seen. So GameApp holds taps for a moment then (holdTaps,
 * src/components/tap-hold.ts; AGENTS.md 選択肢の誤タップ防止; a quiz's answer
 * guard is the same rule). A load holds them too, also when it brings back the
 * scene on screen (GameApp's loadSavedGame).
 */

/** The parts of the game state that say which story scene is on screen. */
export interface SceneState {
  /** `call` "observe": the scene waits at its observation (`-> observe ->`; docs/17 stage 3a), no story scene on screen. */
  activeScene: { runId: string; call?: string } | null;
  activeTourism: { landmarkId: string; phase: "guide" | "exploring" } | null;
  activeDate: { runId: string } | null;
}

/**
 * The story scene (a scene with the dialogue window) on screen, named so that
 * another scene has another name, or null. Follows GameApp's order of screens:
 * a scene, the tourism screen, the date last.
 */
export function storySceneOnScreen(state: SceneState | null): string | null {
  if (!state) return null;
  if (state.activeScene) return state.activeScene.call === "observe" ? null : `encounter:${state.activeScene.runId}`;
  if (state.activeTourism) return state.activeTourism.phase === "guide" ? `guide:${state.activeTourism.landmarkId}` : null;
  return state.activeDate ? `date:${state.activeDate.runId}` : null;
}

/**
 * Whether a story scene started or ended: the screen went from a story scene to
 * anything else (another scene, a question, the map), or from anything else to one.
 */
export function storySceneChanged(before: string | null, after: string | null): boolean {
  return after !== before;
}

/** The parts of the game state that say which screen is shown (GameApp's order of screens). */
export interface ScreenState extends SceneState {
  currentCityId: string;
  endingReached?: boolean;
  /** An arrival's city-name logo over the scene (occasion.logo). */
  occasion?: { logo?: true } | null;
}

/**
 * The screen on show, named so that a new screen has a new name (UI redesign §3.7 E: a lost
 * focus goes to the new screen's heading, free time opens at the top). A scene a load brings
 * back is a new screen (`sceneEpoch`, as the date and encounter are rebuilt); the
 * sightseeing guide and the free observation are two screens; an arrival's title card is one
 * screen and its talk the next (the window, with its heading, is inert under the card).
 */
export function screenOnShow(state: ScreenState | null, view: { sceneEpoch: number; showRomanceEnding: boolean }): string {
  if (!state) return "title";
  const epoch = view.sceneEpoch;
  if (state.activeScene) return `encounter:${state.activeScene.runId}:${epoch}${state.occasion?.logo ? ":card" : ""}${state.activeScene.call === "observe" ? ":observe" : ""}`;
  if (state.activeTourism) return `tourism:${state.activeTourism.landmarkId}:${state.activeTourism.phase}`;
  if (state.activeDate) return `date:${state.activeDate.runId}:${epoch}`;
  if (state.endingReached && view.showRomanceEnding) return "romance-ending";
  return `free:${state.currentCityId}`;
}
