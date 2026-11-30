import type { Ref } from "react";
import type { StoryFrame } from "../story/frame-reader";
import { DialogueText, type DialogueTextHandle } from "./DialogueText";
import { lineCues, lineSpeed } from "./line-staging";
import type { VoiceLink } from "./useVoice";

/**
 * A talk's line on screen from its story frame (a date, a guide, an epilogue, a quiz's talk): its text written on at the
 * reading speed (none while 高速送り), its pauses and size, its voice, sound and the sounds of its scene tags
 * (lineCues; the name cut-in's own when one plays), starting afresh at each revision of the game.
 */
export function SceneLine({ revision, frame, lineRef, nameCut, auto, speed, onReady, onAdvance }: {
  revision: number;
  frame: StoryFrame;
  lineRef: Ref<DialogueTextHandle>;
  nameCut: boolean;
  auto: { fast: boolean; voice: VoiceLink };
  speed: number;
  onReady: (ready: boolean) => void;
  onAdvance: () => void;
}) {
  return <DialogueText key={revision} ref={lineRef} text={frame.text} japanese={frame.japanese} delivery={frame.delivery} voiceId={frame.voiceId}
    seId={frame.seId} cues={lineCues(frame, nameCut)} voice={auto.voice} speed={auto.fast ? 0 : lineSpeed(speed, frame)}
    onReady={onReady} onAdvance={onAdvance} />;
}
