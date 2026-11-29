/** The keys that press a control as a tap does (2026-11-29: written once): Enter and Space. */
export const isPressKey = (event: { key: string }): boolean => event.key === "Enter" || event.key === " ";

/** A held key repeats its keydown: only its first press counts (the guards against a pressed-twice control). */
export function ignoreRepeat(event: { key: string; repeat: boolean; preventDefault(): void }): void {
  if (event.repeat && isPressKey(event)) event.preventDefault();
}
