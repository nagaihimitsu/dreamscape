import type { RelationshipValues } from "./romance-random";

/** A descriptive, transient view of the current relationship, not a stage. */
export const RELATIONSHIP_TONES = [
  "reserved",
  "strained",
  "comfortable",
  "guarded_attraction",
  "warm",
  "romantic_tension",
] as const;

export type RelationshipTone = (typeof RELATIONSHIP_TONES)[number];

/**
 * Where the warm and the romantic tones begin. The game reads them from the stages of romance/progression.json
 * (romance-tone-scale.ts: warm at stage 3's affection and trust, romantic tension at stage 4's three values), so the
 * tone grows on the same scale as the stage; this default is the scale the tones were first written for.
 */
export type ToneScale = {
  warm: { affection: number; trust: number };
  romanticTension: { affection: number; trust: number; spark: number };
};
export const DEFAULT_TONE_SCALE: ToneScale = { warm: { affection: 4, trust: 3 }, romanticTension: { affection: 6, trust: 4, spark: 4 } };

/**
 * Order matters: attraction without trust is guarded, even if affection is
 * high. Strongly negative trust indicates strain even with high spark; a new
 * neutral relationship is reserved. The warm and romantic thresholds follow `scale`.
 */
export function deriveRelationshipTone({ affection, trust, spark }: RelationshipValues, scale: ToneScale = DEFAULT_TONE_SCALE): RelationshipTone {
  const { warm, romanticTension: romantic } = scale;
  if (trust <= -2) return "strained";
  if (trust <= 1 && spark >= 3) return "guarded_attraction";
  if (trust < 0 || (trust <= 1 && affection >= 3)) return "strained";
  if (affection >= romantic.affection && trust >= romantic.trust && spark >= romantic.spark) return "romantic_tension";
  if (trust >= 3 && spark <= 1) return "comfortable";
  if (affection >= warm.affection && trust >= warm.trust) return "warm";
  return "reserved";
}
