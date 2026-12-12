import { useRef } from "react";
import type { LineDelivery } from "../content/tags";
import { useDialogueLog } from "./DialogueLog";
import { dialogueObstructed } from "./dialogueObstructed";
import { useDialogueWindow } from "./DialogueWindowVisibility";
import { nameBandAt, speakerSpot } from "./name-band";
import { useNameCutIn } from "./NameCutIn";
import type { ReadSkip } from "./read-skip";
import { stageKeeping, type StageFigure, type StageLine, type StageScene } from "./scene-stage";
import type { NameCutIn } from "./speaker-plate";
import { useAutoAdvance } from "./useAutoAdvance";
import { useDialogueScrollReset } from "./useDialogueScrollReset";
import { useEstablishingShot } from "./useEstablishingShot";
import { useLeavingChoice } from "./useLeavingChoice";
import { stageLayout, useSceneStage } from "./useSceneStage";
import { useSceneTap } from "./useSceneTap";
import { useStageGlide } from "./useStageGlide";

/**
 * What a conversation (a date, a guide, an arrival, an epilogue or a tour leg, an encounter, a quiz's talk) reads of its
 * scene. Each screen says only what differs: its keys, its line, who may stand, when it reads on.
 */
export interface ConversationOptions {
  /** The scene: a new one starts a new log (useDialogueLog) and opens on its establishing shot (useEstablishingShot). */
  scene: string;
  /**
   * Its establishing shot's scene, when it is not `scene` (a guide's landmark, each part of a quiz's talk); `false`: no
   * establishing shot now (a quiz's question and its explanation, seen as near as its talk).
   */
  shot?: string | false;
  /** The saved revision of the line shown (the line's element is keyed by it). */
  revision: number;
  /**
   * The line on screen: a new `key` brings its name plate (`# cutin: name`, NameCutIn; `held` while a title card holds
   * it) and replays its reaction marks; `speaker` as the log names it (loggedSpeaker); its text, delivery and a letter's
   * translation for the log.
   */
  line: { key: string; speaker: string; text: string; delivery?: LineDelivery; letterJa?: string; cutIn?: NameCutIn; cutInHeld?: boolean };
  /**
   * Who may stand (useSceneStage; `key`: a new part of the scene starts its stage again), whether they glide
   * (useStageGlide), and `only`: who of those opposite her is shown now (stageKeeping; a quiz's question: its opponent).
   */
  stage: { line: StageLine; scene: StageScene; key?: string; glide?: boolean; only?: (figure: StageFigure) => boolean };
  reduceMotion: boolean;
  /**
   * Reading on (a tap on the line or the scene, the 「→」, auto mode): `go` runs unless `blocked`, choices are shown
   * (`tap.choicesShown`: they take the press), the window is hidden, something lies over the talk (dialogueObstructed)
   * or, with `needsReady` (the default), the line is still coming.
   */
  advance: { go: () => void; blocked?: boolean; needsReady?: boolean };
  /** Auto mode and 高速送り (useAutoAdvance): `can` read on by itself now (and the window is shown); the line's read-skip ID. */
  auto: { can: boolean; enabled: boolean; readSkip?: ReadSkip; lineId: string | null };
  /**
   * The scene's taps (useSceneTap): `active` while it shows its talk (the default), `choicesShown` while choices take
   * the press; `result`: an answer's result standing in the line's place, where a tap calls `go` (else reads on).
   */
  tap: { active?: boolean; choicesShown: boolean; result?: { shown: boolean; go?: () => void } };
  /** The name band over the speaker (name-band.ts): `shown` while a line names someone (the default). */
  band?: { shown?: boolean };
}

/**
 * The hooks every conversation screen runs, in one: its stage and how its figures glide, the name plate of a line, the
 * log, the window (隠す), reading on, auto mode, the scene's taps, the establishing shot, the name band and the choice
 * just taken, leaving the scene.
 */
export function useConversation({ scene, shot, revision, line, stage: staged, reduceMotion, advance: reading, auto: automatic, tap, band: banded = {} }: ConversationOptions) {
  const dialogueWindow = useDialogueWindow();
  // Each new line starts the window's reading area at its top (useDialogueScrollReset).
  const bodyRef = useDialogueScrollReset<HTMLDivElement>(line.key);
  const standing = useSceneStage(staged.line, staged.scene, staged.key ?? "", reduceMotion);
  const { stage, focus } = staged.only ? stageKeeping(standing.stage, standing.focus, staged.only) : standing;
  const leaving = standing.leaving;
  // Those who stay walk to their new places as someone comes or goes (useStageGlide).
  const stageLayer = useRef<HTMLDivElement>(null);
  useStageGlide(stageLayer, stageLayout(stage), { enabled: staged.glide ?? true, reduceMotion });
  const nameCut = useNameCutIn(line.cutIn, line.key, line.cutInHeld);
  const { ready, onReady, entries } = useDialogueLog(scene, revision, line.speaker, line.text, line.delivery, line.letterJa);
  const advance = () => {
    if (((reading.needsReady ?? true) && !ready) || reading.blocked || tap.choicesShown || dialogueWindow.hidden || dialogueObstructed()) return;
    reading.go();
  };
  const result = tap.result;
  /** An answer's result: a tap on the scene or its 「→」 goes on. */
  const continueResult = () => {
    if (!result?.shown || dialogueWindow.hidden || dialogueObstructed()) return;
    (result.go ?? reading.go)();
  };
  const auto = useAutoAdvance({
    ready,
    canAdvance: automatic.can && !dialogueWindow.hidden,
    text: line.text,
    onAdvance: advance,
    defaultEnabled: automatic.enabled,
    readSkip: automatic.readSkip,
    lineId: automatic.lineId,
  });
  const sceneTap = useSceneTap({ active: tap.active ?? true, lineShown: ready, choicesShown: tap.choicesShown, resultShown: result?.shown,
    windowHidden: dialogueWindow.hidden, onResult: result ? (result.go ? continueResult : advance) : undefined });
  const establishing = useEstablishingShot(shot === false ? "" : shot ?? scene, revision) && shot !== false;
  const band = nameBandAt((banded.shown ?? true) ? speakerSpot(stage, focus) : undefined);
  const choice = useLeavingChoice(reduceMotion);
  return {
    revision,
    reduceMotion,
    /** The line's key: what replays its figures' reaction marks (ComicEffect's cueKey). */
    lineKey: line.key,
    ready,
    onReady,
    entries,
    /** The window's 隠す (useDialogueWindow). */
    window: dialogueWindow,
    bodyRef,
    stage,
    focus,
    leaving,
    stageLayer,
    nameCut,
    advance,
    continueResult,
    auto,
    sceneTap,
    establishing,
    band,
    /** The choice just taken, leaving the scene (useLeavingChoice: `leave` it with its words). */
    choice,
  };
}

export type Conversation = ReturnType<typeof useConversation>;
