/** Named display assets only; these do not change the story or game state. */
export const REACTION_MARKS = [
  "question", "exclamation", "interrobang", "anger", "sweat", "blush",
  "gloom", "dizzy", "music", "heart", "sparkle", "sleep", "sigh",
] as const;
export type ReactionMark = (typeof REACTION_MARKS)[number];
export type ReactionTarget = "heroine" | "enemy";

/** A line's silent reaction for one person (Ink `# reaction:`; tags.ts): an expression, a mark, or both. */
export type DialogueReaction = { expression?: string; mark?: ReactionMark };
