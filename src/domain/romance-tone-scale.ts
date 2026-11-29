import { progression } from "../content";
import type { RelationshipValues } from "./romance-random";
import { deriveRelationshipTone, type RelationshipTone, type ToneScale } from "./romance-tone";

const stage = (number: number) => progression.stages.find((item) => item.stage === number)!;
/**
 * The tone's scale from romance/progression.json's stages (2026-11-29): warm from stage 3's affection and trust, romantic
 * tension from stage 4's affection, trust and spark. The stage and the tone then grow over the journey together.
 */
export const toneScale: ToneScale = {
  warm: { affection: stage(3).minAffection, trust: stage(3).minTrust },
  romanticTension: { affection: stage(4).minAffection, trust: stage(4).minTrust, spark: stage(4).minSpark },
};
/** The relationship's tone the scenes read (`relationship_tone`), on the stages' scale. */
export const relationshipTone = (values: RelationshipValues): RelationshipTone => deriveRelationshipTone(values, toneScale);
