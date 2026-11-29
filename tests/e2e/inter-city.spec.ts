import { expect, expectNoActiveScene, generated, journeyCatalog, ops, placeSave, playUntil, readSave, savedGame, test, tier } from "./helpers";

type TravelFile = { events: { placeId: string; category: string }[] };
const mainPlaces = (cityId: string) =>
  generated<TravelFile>(`travel/${cityId}.json`).events.filter((event) => event.category === "main").map((event) => event.placeId);

// Chosen from the generated catalog (never a fixed journey): the first available journey with two cities. A city is
// left only after its epilogue: by itself (cityTransition after_epilogue) or with 「…へ出発」 and its confirmation.
const journey = journeyCatalog().journeys.find((item) => item.status === "available" && item.cities.length >= 2);

// docs/07 「旅行の変更」 and AGENTS.md 「都市間の出発時…思い出・関係値・イベント履歴を維持する」.
test("finishing a journey's first city reads its ending and moves the journey to the next city's map", { tag: tier.gate }, async ({ page }) => {
  expect(journey, "an available journey with two cities").toBeDefined();
  const { id: journeyId, cities: [from, to] } = journey!;
  const source = savedGame(journeyId);
  test.setTimeout(120_000);
  await page.goto("/");
  // State shortcut (lane 2 in docs/10): playing a whole city through the UI takes
  // minutes, so the page's own scene builders (src/dev/scenario-builders.ts, the
  // same ones the unit tests and Debug use) play the first city's arrival, every
  // sightseeing battle and the finale with the real rules, and the game's own
  // saveGame stores the finale's result as a normal save. The move itself is played in the UI.
  await placeSave(page, journeyId, "cityFinaleResult", from.id, { names: ["旅人", "澪"] });

  await ops.chooseJourney(page, journeyId);
  await expect(page.getByTestId("battle-result")).toBeVisible();
  const finale = await readSave(page, journeyId);
  expect(finale.completedCityIds).toEqual([from.id]);
  await ops.toEpilogue(page);

  // A journey left by choice: the ending read, back in the city, 「…へ出発」 and its confirmation.
  if (journey!.cityTransition !== "after_epilogue") {
    await playUntil(page, (state) => state.viewedEpilogueCityIds.includes(from.id) && !state.occasion && !state.activeEpilogue, { source });
    await page.getByRole("button", { name: `${to.nameJa}へ出発` }).click();
    await page.getByRole("button", { name: "出発する" }).click();
  }
  // The departure (a city's departure scenes play in it and may spend money, as Delhi's station does), then the next
  // city's arrival and its own map. The move itself keeps every value.
  let leaving = finale;
  const arrived = await playUntil(page, (state) => {
    if (state.currentCityId === from.id) leaving = state;
    return state.currentCityId === to.id && !state.activeEpilogue;
  }, { source });
  const menu = page.getByTestId("travel-menu");
  await expect(menu).toHaveAttribute("aria-label", `${to.nameJa}の行き先`);
  // The next city's photo cards, the first one chosen with its small map.
  await expect(menu.getByTestId("place-inset-map")).toBeVisible();
  await expect(page.getByTestId(`travel-place-${mainPlaces(to.id)[0]}`)).toHaveCount(1);
  for (const placeId of mainPlaces(from.id)) await expect(page.getByTestId(`travel-place-${placeId}`)).toHaveCount(0);
  expectNoActiveScene(arrived);
  expect(arrived.viewedEpilogueCityIds).toEqual([from.id]);
  expect(arrived.travel.currentPlaceId).toBe(arrived.travel.hotelPlaceId);
  for (const field of ["playerName", "heroineName", "travelBudget", "completedCityIds", "completedEpisodeIds", "memories"] as const)
    expect(arrived[field], field).toEqual(leaving[field]);
  for (const field of ["playerName", "heroineName", "completedCityIds", "completedEpisodeIds", "memories"] as const)
    expect(arrived[field], field).toEqual(finale[field]);

  // A reload reopens the journey last opened on this device with its save, without choosing it again.
  await page.reload();
  await expect(menu).toHaveAttribute("aria-label", `${to.nameJa}の行き先`);
  expect(await readSave(page, journeyId)).toEqual(arrived);
});
