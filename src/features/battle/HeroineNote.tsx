import { CharacterFace } from "../../components/CharacterPortrait";
import { SceneDress } from "../../components/scene-dress";
import "./heroine-note.css";

/**
 * A few words of the heroine's by the quiz card: her small face and a speech bubble headed by
 * her name (user-set). With `hideLabel` the heading is kept for screen readers only, since her face
 * already says who speaks (the quiz hint and the town-walk place line; 2026-11-19 user decision). The text is shown as written: quotation marks are the author's to add.
 * Presentation only; it never holds input back.
 */
export function HeroineNote({ id, className, label, hideLabel = false, text, emotion, cityId, testId }: {
  id?: string;
  className?: string;
  /** The bubble's heading, e.g. her name, or 「{name}の耳打ち」 for a hint. */
  label: string;
  /** Show no heading on screen; screen readers still hear it. */
  hideLabel?: boolean;
  text: string;
  emotion?: string;
  /** Outside a scene (a place card, the night): the city whose outfit she wears. In a scene, the scene dresses her (SceneDress). */
  cityId?: string;
  testId?: string;
}) {
  const face = <CharacterFace characterId="heroine" emotion={emotion} />;
  return (
    <div id={id} className={`heroine-note${className ? ` ${className}` : ""}`} data-testid={testId}>
      {cityId === undefined ? face : <SceneDress cityId={cityId}>{face}</SceneDress>}
      <p className={`heroine-note-bubble${hideLabel ? " heroine-note-bubble--unlabeled" : ""}`}>
        <span className={hideLabel ? "sr-only" : "heroine-note-name"}>{label}<span className="sr-only">：</span></span>
        {text}
      </p>
    </div>
  );
}
