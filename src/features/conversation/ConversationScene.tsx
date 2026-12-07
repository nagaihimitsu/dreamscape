import type { MouseEventHandler, ReactNode } from "react";
import type { ReactionMark } from "../../content/dialogue-reactions";
import type { StoryFrame } from "../../story/frame-reader";
import type { MiniGameTag } from "../../minigames/tag";
import { ChoicePoint } from "../../minigames/host/ChoicePoint";
import { MiniGameSlot } from "../../minigames/host/MiniGameProvider";
import { CharacterFigure } from "../../components/CharacterPortrait";
import { DialogueControls, DialogueWindowHead } from "../../components/DialogueControls";
import { DIALOGUE_WINDOW_ATTRIBUTE, DialogueText } from "../../components/DialogueText";
import { DialogueWindowHide, DialogueWindowRestore } from "../../components/DialogueWindowVisibility";
import { keepsAboveHeads } from "../../components/figures-top";
import type { ItemOutCard } from "../../components/ItemOut";
import { LineCards } from "../../components/LineCards";
import { LineStage } from "../../components/LineStage";
import { lineCues, lineSpeed, showsSpeakerPlate, type PhoneNames } from "../../components/line-staging";
import { SceneTint } from "../../components/SceneAtmosphere";
import { SceneDress } from "../../components/scene-dress";
import type { StageFigure } from "../../components/scene-stage";
import { SceneOverlays } from "../../components/SceneOverlays";
import { StageCast, type StageLook } from "../../components/StageCast";
import type { Conversation } from "../../components/useConversation";
import { sceneTimeTint } from "../journey/time-of-day";
import "./conversation.css";
import "./conversation-choices.css";

// The parts of a conversation screen (useConversation runs its hooks): the scene with its picture, figures, window and
// tools (ConversationScene), the line in the window (ConversationLine), the choices above it (ConversationChoices) and
// the window's 「→」 (NextButton). A date, a guide, an arrival, an epilogue or a tour
// leg, an encounter and a quiz's talk (with its questions and their explanations) are the whole scene; a quiz's
// reasoning and its result keep a layout of their own (BattleScreen, battle.css).

/** The 「→」 that goes on at a part's end: its words for screen readers alone (2026-11-27 user decision: no words). */
export function NextButton({ testId, label, disabled, onPress }: { testId: string; label: string; disabled?: boolean; onPress: () => void }) {
  return <button type="button" className="next" data-testid={testId} disabled={disabled} aria-label={label} onClick={onPress}>
    <span aria-hidden="true">→</span>
  </button>;
}

/** What the window shows of a line: its words and voice, and its scene tags that change how it reads (line-staging.ts). */
export type ConversationLineFrame = Pick<StoryFrame, "text" | "japanese" | "delivery" | "voiceId" | "seId" | "speaker" | "speakerPersonId"
  | "quiet" | "phone" | "letter" | "recall" | "recallKept">;

/**
 * The line in the window (DialogueText, keyed by the save's revision): on a phone's screen or a letter's sheet when it
 * is written there (LineStage; `compact` while choices follow), and the 「→」 at the part's end (`next`).
 */
export function ConversationLine({ talk, frame, names, compact, speed, next }: {
  talk: Conversation;
  frame: ConversationLineFrame;
  names: PhoneNames;
  compact: boolean;
  speed: number;
  next?: { testId: string; label: string } | false;
}) {
  return <>
    <LineStage frame={frame} names={names} compact={compact}>
      <DialogueText key={talk.revision} ref={talk.sceneTap.line} text={frame.text} japanese={frame.japanese} delivery={frame.delivery}
        voiceId={frame.voiceId} seId={frame.seId} cues={lineCues(frame, !!talk.nameCut)} voice={talk.auto.voice}
        speed={talk.auto.fast ? 0 : lineSpeed(speed, frame)} onReady={talk.onReady} onAdvance={talk.advance} />
    </LineStage>
    {next && <NextButton testId={next.testId} label={next.label} disabled={!talk.ready} onPress={talk.advance} />}
  </>;
}

/**
 * The choices, floating above the window, which keeps the line they answer (conversation-choices.css .vn-choices). A line's
 * `# minigame:` plays instead of them (ChoicePoint), with her face on the line and the person opposite her.
 */
export function ConversationChoices({ talk, minigame, heroineEmotion, children }: {
  talk: Conversation;
  minigame: MiniGameTag | undefined;
  heroineEmotion: string;
  children: ReactNode;
}) {
  const opposite = talk.stage.opposite?.figure;
  return <div className="vn-choices">
    <ChoicePoint minigame={minigame} ready={talk.ready} cast={{
      heroineEmotion,
      ...(opposite ? { person: <CharacterFigure characterId={opposite} /> } : {}),
    }}>
      {children}
    </ChoicePoint>
  </div>;
}

/** The talk's tools at the scene's lower left corner (DialogueControls; with the window while it is hidden), and 隠す's way back. */
function ConversationTools({ talk }: { talk: Conversation }) {
  return <>
    <DialogueControls close={<DialogueWindowHide state={talk.window} />} entries={talk.entries} auto={talk.auto} hidden={talk.window.hidden} />
    <DialogueWindowRestore state={talk.window} />
  </>;
}

/** The scene tags of a line that the scene shows around its window. */
export type SceneStaging = Pick<StoryFrame, "weather" | "tint" | "recall" | "photo" | "itemShow" | "speaker" | "quiet" | "stand" | "phone" | "letter">;

/** What a screen sets on its scene's root beside its own: its state for its stylesheet (`data-*`) and a tap's first look. */
export type SceneRoot = { [attribute: `data-${string}`]: string | boolean | undefined; onClickCapture?: MouseEventHandler<HTMLDivElement> };

/**
 * A conversation's scene (a date, a guide, an arrival, an epilogue or a tour leg, an encounter, a quiz's talk): its
 * picture under the time of day's colour, what the line brings over it (SceneOverlays), its heading, who stands there
 * (StageCast), the window with the speaker's name band over it, the window's body (`children`) and the choices above it,
 * the talk's tools, the place of a mini-game's play (MiniGameSlot) and what lies over the whole scene (`over`).
 */
export function ConversationScene({ talk, dress, className, testId, root, tapsHere = true, hasChoices, picture, minute, staging, atmosphere, itemOut,
  itemsHeld = false, heading, pictureAlt, cast, plate, window: dialogue, choices, tools = true, over, children }: {
  talk: Conversation;
  /** The scene and the city whose outfits dress its figures (SceneDress). */
  dress: { sceneId?: string; cityId?: string };
  className?: string;
  testId?: string;
  root?: SceneRoot;
  /** The scene takes its own taps (useSceneTap); a guide's are its screen's, its heading and the margins beside it with it. */
  tapsHere?: boolean;
  hasChoices: boolean;
  /** The scene's picture (CanalScene, a place's photo), under the colour of the time of day (`minute`, the game clock). */
  picture: ReactNode;
  minute: number;
  /** The line's scene tags (none over an encounter's quiz, which shows no line). */
  staging: SceneStaging | undefined;
  /** The scene's weather and tint where they are not the line's (an encounter's stay over its quiz). */
  atmosphere?: Pick<StoryFrame, "weather" | "tint">;
  /** The line's `# item_out:` card (itemOutCard). */
  itemOut: ItemOutCard | undefined;
  /** A title card over the scene holds the items the line shows (an arrival's). */
  itemsHeld?: boolean;
  heading?: ReactNode;
  /** The picture's words for screen readers (a guide's landmark photo). */
  pictureAlt?: string;
  /**
   * Who stands there: `shown` (the default; an encounter's quiz has no one), `opposite` when someone may stand opposite
   * her though no one does yet (the default: someone does), how she looks and how a figure opposite her does.
   */
  cast: { shown?: boolean; opposite?: boolean; heroine: { emotion: string; mark?: ReactionMark }; lookOf?: (figure: StageFigure) => StageLook | undefined };
  /** The line's plate (speakerPlate): the name on its band, the narration's (no band), remembered (`# remembered`). */
  plate: { name: ReactNode; narration: boolean; remembered?: boolean };
  /** The window: its classes beside `vn-dialogue`, its name and test ID, `covered` while a title card lies over it. */
  window: { className?: string; label?: string; testId?: string; covered?: boolean };
  choices?: ReactNode;
  /** The talk's tools under the window (none over a quiz's question and its explanation). */
  tools?: boolean;
  /** What lies over the whole scene (a quiz's stamp and its cut-in). */
  over?: ReactNode;
  children: ReactNode;
}) {
  const hidden = talk.window.hidden;
  const air = atmosphere ?? staging;
  return (
    <SceneDress sceneId={dress.sceneId} cityId={dress.cityId}>
      <div {...root} className={className ? `vn-scene ${className}` : "vn-scene"} data-testid={testId} data-dialogue-hidden={hidden || undefined}
        data-has-choices={hasChoices} data-quiet={staging?.quiet} data-establishing={talk.establishing || undefined} {...(tapsHere ? talk.sceneTap.props : {})}>
        <div className="vn-background" data-testid="scene-picture">
          {picture}
          <SceneTint color={sceneTimeTint(minute, air?.tint === "off")} />
        </div>
        <SceneOverlays weather={air?.weather} recall={staging?.recall} photo={staging?.photo} nameCut={talk.nameCut} itemShow={itemsHeld ? undefined : staging?.itemShow}
          aboveHeads={keepsAboveHeads(staging?.speaker)} quiet={!!staging?.quiet} itemOut={itemsHeld ? undefined : itemOut} />
        {heading}
        {pictureAlt !== undefined && <span className="sr-only">{pictureAlt}</span>}
        {cast.shown !== false && <StageCast layerRef={talk.stageLayer} stage={talk.stage} focus={talk.focus} leaving={talk.leaving}
          opposite={cast.opposite ?? !!talk.stage.opposite} heroine={{ ...cast.heroine, stand: staging?.stand }} lookOf={cast.lookOf}
          reduceMotion={talk.reduceMotion} cueKey={talk.lineKey} />}
        <section className={dialogue.className ? `vn-dialogue ${dialogue.className}` : "vn-dialogue"} {...{ [DIALOGUE_WINDOW_ATTRIBUTE]: "" }} aria-label={dialogue.label}
          data-testid={dialogue.testId} data-has-choices={hasChoices} data-remembered={plate.remembered || undefined}
          inert={hidden || dialogue.covered} aria-hidden={hidden || dialogue.covered || undefined}>
          {/* The choice just taken, leaving the scene (useLeavingChoice). */}
          {talk.choice.leaving && <div key={talk.choice.leaving.key} className="vn-choice-exit" aria-hidden="true" onAnimationEnd={talk.choice.gone}>
            {talk.choice.leaving.text}
          </div>}
          <div className="vn-window">
            <DialogueWindowHead speaker={showsSpeakerPlate(staging) && plate.name} narration={plate.narration} remembered={plate.remembered} band={talk.band} />
            <div ref={talk.bodyRef} className="vn-window-body">{children}</div>
            <LineCards />
          </div>
          {choices}
        </section>
        {tools && <ConversationTools talk={talk} />}
        <MiniGameSlot />
        {over}
      </div>
    </SceneDress>
  );
}
