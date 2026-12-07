// Reading JSON that is not checked yet (a content file, a catalog entry, a saved value): an object is a plain one, never
// an array or null. Pure.

export type JsonObject = Record<string, unknown>;

/** Whether a value is a JSON object (not an array, not null). */
export const isObject = (value: unknown): value is JsonObject => typeof value === "object" && value !== null && !Array.isArray(value);

/** The objects of a list (anything else in it left out); not a list: none. */
export const objectList = (value: unknown): JsonObject[] => (Array.isArray(value) ? value.filter(isObject) : []);
