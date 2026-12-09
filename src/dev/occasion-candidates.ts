// Debug only (the unified event design 4.8 「この時点の候補」; the development server, or a production build with Debug
// mode on): the running occasion's
// steps with their position, whether each started, runs next or was passed and why, each condition
// part's truth, the open choice point's hidden choices with their false parts, and the map
// conditions' parts. It reads the game's own functions (the order and the entry rules the game uses).
import { dates, getCityContent } from "../content";
import type { Condition } from "../content/condition-schemas";
import { sceneChoiceDisplay, insertedSceneTitle, momentSceneAvailability, nextObservationScene } from "../domain/scene";
import { observeScenes } from "../domain/moments";
import type { GameState } from "../domain/game";
import { momentStepAvailability, occasionSteps, planThen } from "../domain/occasion";
import { insertedDoneReserve, sceneById, sceneOption } from "../domain/scene-effects";
import { explainCondition, type ExplainedNode } from "./condition-explain";

export type CandidatePart = { label: string; value: boolean };
export type CandidateRow = { position: string; name: string; status: "済み" | "実行中" | "次の候補" | "とばす" | "未到達"; reason: string; parts: CandidatePart[] };
export type OccasionCandidates = { title: string; rows: CandidateRow[]; hiddenChoices: { text: string; parts: CandidatePart[] }[]; mapConditions: { name: string; parts: CandidatePart[] }[] };

const leaves = (node: ExplainedNode): CandidatePart[] => node.kind === "leaf" ? [{ label: node.label, value: node.value }] : node.children.flatMap(leaves);
const partsOf = (state: Readonly<GameState>, condition: Condition | undefined): CandidatePart[] => condition ? leaves(explainCondition(state, condition)) : [];
const positionOf = (id: string) => {
  const priority = sceneById(id)?.priority;
  return typeof priority === "number" ? (priority > 0 ? `+${priority}` : String(priority)) : priority ?? "なし";
};
const partNames = { date: "デート", ending: "「交際開始」の画面", move: "移動", ticket: "入場",
  sleep: "眠る", depart: "出発", logo: "都市の名前の絵", leg_move: "区間の移動", scene: "場面" } as const;
const sceneName = (id: string) => sceneById(id)?.title ?? insertedSceneTitle(id);

/** The candidate table of the running occasion (null when none runs), and the map conditions in free time. */
export function occasionCandidates(state: GameState): OccasionCandidates {
  const occasion = state.occasion;
  const mapConditions = [
    // The scenes the map starts (docs/17 stage 3c-1: the map event has the scene's ID) with a `# when:`.
    ...getCityContent(state.currentCityId).travel.events.flatMap((event) => {
      const scene = sceneById(event.id);
      return scene?.kind === "scene" && !scene.at.length && scene.when ? [{ name: sceneName(event.id), parts: partsOf(state, scene.when) }] : [];
    }),
    ...dates.filter((item) => item.chapterId === state.currentCityId && item.when).map((item) => ({ name: item.titleJa, parts: partsOf(state, item.when) })),
  ];
  if (!occasion) return { title: "時点なし（街歩き）", rows: [], hiddenChoices: [], mapConditions };
  const rows: CandidateRow[] = [];
  const steps = occasionSteps(occasion);
  const atIndex = occasion.at === null ? -1 : steps.findIndex((step) => ("scene" in step ? step.scene : `main:${step.part}`) === occasion.at);
  let nextFound = false;
  // The scenes of a landmark's observation (`# at: observe`; docs/17 stage 3a), as its 「進む」 meets them.
  const observeRows = (landmarkId: string, prefix = "") => {
    for (const id of observeScenes(landmarkId)) {
      const started = occasion.started.includes(id);
      rows.push({ position: `${prefix}${positionOf(id)}`, name: sceneName(id),
        status: started ? (state.activeScene?.sceneId === id ? "実行中" : "済み") : nextObservationScene(state) === id ? "次の候補" : "未到達",
        reason: started ? "" : momentSceneAvailability({ ...state, activeScene: null }, id).reason, parts: partsOf(state, sceneById(id)?.when) });
    }
  };
  steps.forEach((step, index) => {
    if ("part" in step) {
      const ran = occasion.ran.includes(step.part);
      rows.push({ position: "0（本筋）", name: partNames[step.part], status: ran ? (index === atIndex ? "実行中" : "済み") : index < atIndex ? "とばす" : "未到達",
        reason: ran ? "" : index < atIndex ? "この時点では始まらなかった" : "", parts: [] });
      return;
    }
    const id = step.scene;
    const started = occasion.started.includes(id);
    const availability = momentStepAvailability({ ...state, activeScene: null }, id);
    const thenPlan = sceneById(id)?.then && planThen(state, sceneById(id)!.then!, id, insertedDoneReserve(id));
    const reason = started ? "" : occasion.then ? "前の場面の then: で時点が終わる" :
      step.after && !occasion.ran.includes(step.after) ? `${partNames[step.after]}がこの時点で流れていない` :
        thenPlan && thenPlan.ok === false ? `then: が払えない（${thenPlan.reason}）` : availability.available ? "" : availability.reason;
    const status = started ? (occasion.at === id ? "実行中" : "済み") : index < atIndex ? "とばす" : !reason && !nextFound ? "次の候補" : reason ? "とばす" : "未到達";
    if (status === "次の候補") nextFound = true;
    rows.push({ position: positionOf(id), name: sceneName(id), status, reason, parts: partsOf(state, sceneById(id)?.when) });
  });
  // A scene's observation (`-> observe ->`): the scenes met there, while the scene waits at it or one met there runs.
  const observer = state.observingScene ?? (state.activeScene?.call === "observe" ? state.activeScene : null);
  const observed = observer ? sceneById(observer.sceneId)?.observe : undefined;
  if (observed) observeRows(observed, "場面の観察 ");
  const active = state.activeScene;
  const scene = active && sceneById(active.sceneId);
  const hiddenChoices = active && scene ? active.frame.choices.filter((choice) => sceneChoiceDisplay(state, choice.index).show === "hidden").map((choice) => {
    const option = sceneOption(scene, choice.optionId);
    return { text: choice.text, parts: (option?.requires ?? []).flatMap((condition) => partsOf(state, condition)).filter((part) => !part.value) };
  }) : [];
  const kindNames = { date: "デート", hotel: "宿", depart: "都市の出発", arrive: "到着", tour: "ツアーの区間", shop: "お店",
    scene: "場面", place: "場所" } as const;
  const tourStep = occasion.tour ? `${occasion.tour.id} ${occasion.tour.step}` : undefined;
  // A place a `# then: move` went to (docs/17 stage 3c-2), by its name.
  const placeName = occasion.place && (getCityContent(state.currentCityId).travel.places.find((item) => item.id === occasion.place)?.nameJa ?? occasion.place);
  const title = (occasion.trip ? `移動（${occasion.trip.modeId}：${occasion.trip.from} → ${occasion.trip.to}）→ ` : "") + (occasion.ticket ? "窓口 → " : "") +
    (occasion.kind === "tour" ? `${kindNames.tour}：${tourStep}`
      : `${kindNames[occasion.kind]}：${placeName ?? occasion.shop ?? occasion.sceneId ?? occasion.eventId ?? occasion.cityId}${tourStep ? `（ツアー：${tourStep}）` : ""}`);
  return { title, rows, hiddenChoices, mapConditions };
}
