import { conditionIssues, ITEM_STATUSES, RELATIONSHIP_AXES, type Condition } from "./condition-schemas";

/**
 * The text form of a condition, as Ink's head tags (`# when: item smp_x held`) and a scene's
 * `cond("…")` write it: one part, optionally after `not`. It becomes the JSON condition of
 * condition-schemas.ts. Every part of the table below is read; a part planned for a later stage
 * (LATER_PARTS, condition-schemas.ts; none now) would be refused with its stage, since it could
 * never be true until then.
 *
 * | text | JSON leaf |
 * |---|---|
 * | `item <item> held` (`obtained`・`gifted`・`used`・`left_behind`) | `item` |
 * | `seen <scene>` / `done <scene>` (a scene a bare `# scene` writes) | `sceneSeen` / `sceneDone` |
 * | `started <scene>` (the scene on screen or seen; docs/17 stage 2c-3b, for the epilogue's `epilogue_started`) | `sceneStarted` |
 * | `city <city>` | `cityCompleted` |
 * | `date <date>` | `datePlayed` |
 * | `time day` / `time night` | `time` |
 * | `day >= 2` / `day <= 3` | `cityDay` |
 * | `journey_day >= 5` / `journey_day <= 7` | `journeyDay` |
 * | `weekday 5,6` | `weekday` |
 * | `rides <mode> >= 1` / `rented <mode>` | `rides` / `rented` |
 * | `rel affection >= 3` / `rel trust <= -1` (`affection`・`trust`・`spark`; 2a) | `relationship` |
 * | `money >= 300` / `money <= 0` (2a) | `money` |
 * | `stage >= 2` / `stage <= 3` (2a) | `romanceStage` |
 * | `couple` (2a) | `couple` |
 * | `date_since_rejection` (no rejection waits: a new ordinary date or a recovery since it; 2026-11-15) | `dateSinceRejection` |
 * | `rejected` (the last confession's answer was a rejection; 2026-11-29) | `rejected` |
 * | `deferred` (the last confession was deferred, her answer waits; docs/17 stage 4a) | `deferred` |
 * | `dates >= 1` / `dates <= 3` (the completed dates the stages count; 2026-11-15) | `datesCompleted` |
 * | `confession_ready` (a confession would be accepted now; 2026-11-15) | `confessionReady` |
 * | `normal_date_available` (an ordinary date of the city can be started now; 2026-11-15) | `normalDateAvailable` |
 * | `flag <flag>` (3a) | `flag` |
 * | `met <person>` (3a) | `met` |
 * | `condition <name>` (3a) | `condition` |
 * | `clue <clue>` (found in an observation or heard in a scene; 2026-11-18) | `clue` |
 * | `tour <tour> by <offer>` (booked or running through that offer; 2026-11-26) | `tourOffer` |
 * | `outfit <outfit>` (the party owns it; 2026-11-26) | `outfit` |
 * | `comment <post>.<comment>` (the SNS comment has arrived; 2026-11-26) | `snsComment` |
 * | `liked <post>` (the player likes the SNS post now; 2026-11-26) | `snsLiked` |
 * | `count <name> >= 3` / `count <name> <= 2` (a count the scenes add to with `# on_done: count`; docs/17 stage 2b) | `count` |
 */
const LATER_PARTS: Record<string, number> = {};

const whole = (value: string) => (/^[1-9][0-9]*$/u.test(value) ? Number(value) : undefined);
/** A whole number as written: 0, or with a sign for a negative relationship value. */
const integer = (value: string) => (/^(?:0|-?[1-9][0-9]*)$/u.test(value) ? Number(value) : undefined);

function leafOf(words: string[]): Condition {
  const [part, ...rest] = words;
  const fail = (form: string): never => { throw new Error(`Write the condition part "${part}" as: ${form}`); };
  const one = (form: string) => (rest.length === 1 ? rest[0] : fail(form));
  const compared = (form: string, start: number, read = whole) => {
    const [operator, number] = rest.slice(start);
    const value = read(number ?? "");
    if (rest.length !== start + 2 || (operator !== ">=" && operator !== "<=") || value === undefined) return fail(form);
    return operator === ">=" ? { atLeast: value } as { atLeast: number } : { atMost: value } as { atMost: number };
  };
  switch (part) {
    case "item": {
      const [id, status] = rest;
      if (rest.length !== 2 || !(ITEM_STATUSES as readonly string[]).includes(status))
        return fail(`item <item> ${ITEM_STATUSES.join("|")}`);
      return { item: { id, is: status as (typeof ITEM_STATUSES)[number] } };
    }
    case "seen": return { sceneSeen: one("seen <scene>") };
    case "done": return { sceneDone: one("done <scene>") };
    case "started": return { sceneStarted: one("started <scene>") };
    // The visits of landmarks are gone from docs/17 stage 3c-2: a map event opens its scene, which the scene's own record tells.
    case "visited": throw new Error("The condition visited <landmark> is gone: write started <scene> or seen <scene> (the scene its map " +
      "event opens: the map event's ID; docs/17 stage 3c-2)");
    // The guide is a knot of its landmark's scene from docs/17 stage 3b: the scene's done covers it.
    case "guide": throw new Error("The condition guide <landmark> is gone: the guide is read in its landmark's scene now, so write done <scene> " +
      "(that scene's ID; docs/17 stage 3b)");
    // The episodes are scenes from docs/17 stage 3c-1: a story is done as its scene is, and a city's stories are a count.
    case "episode": throw new Error("The condition episode <episode> is gone: write done <scene> (the scene the map event starts; " +
      "the map event's ID is the scene's ID now; docs/17 stage 3c-1)");
    case "episodes": throw new Error("The condition episodes <city> >= N is gone: write count <name> >= N, and # on_done: count <name> " +
      "in the head of each scene it counts (the stories of a city: count <city>_stories; docs/17 stage 3c-1)");
    case "city": return { cityCompleted: one("city <city>") };
    case "date": return { datePlayed: one("date <date>") };
    case "rented": return { rented: one("rented <mode>") };
    case "time": {
      const period = one("time day|night");
      return period === "day" || period === "night" ? { time: period } : fail("time day|night");
    }
    case "rides": {
      const range = compared("rides <mode> >= N", 1);
      return "atLeast" in range ? { rides: { mode: rest[0], atLeast: range.atLeast } } : fail("rides <mode> >= N");
    }
    case "day": return { cityDay: compared("day >= N (or <= N)", 0) };
    case "journey_day": return { journeyDay: compared("journey_day >= N (or <= N)", 0) };
    case "rel": {
      const axis = rest[0] as (typeof RELATIONSHIP_AXES)[number];
      if (!RELATIONSHIP_AXES.includes(axis)) return fail(`rel ${RELATIONSHIP_AXES.join("|")} >= N (or <= N)`);
      return { relationship: { axis, ...compared(`rel ${axis} >= N (or <= N)`, 1, integer) } };
    }
    case "money": return { money: compared("money >= N (or <= N)", 0, integer) };
    case "stage": return { romanceStage: compared("stage >= N (or <= N), N from 1 to 4", 0) };
    case "couple": return rest.length ? fail("couple") : { couple: true };
    case "date_since_rejection": return rest.length ? fail("date_since_rejection") : { dateSinceRejection: true };
    case "rejected": return rest.length ? fail("rejected") : { rejected: true };
    case "deferred": return rest.length ? fail("deferred") : { deferred: true };
    case "dates": return { datesCompleted: compared("dates >= N (or <= N)", 0, integer) };
    case "confession_ready": return rest.length ? fail("confession_ready") : { confessionReady: true };
    case "normal_date_available": return rest.length ? fail("normal_date_available") : { normalDateAvailable: true };
    case "flag": return { flag: one("flag <flag>") };
    case "met": return { met: one("met <person>") };
    case "condition": return { condition: one("condition <name>") };
    case "clue": return { clue: one("clue <clue>") };
    case "tour": {
      const [tour, by, offer] = rest;
      return rest.length === 3 && by === "by" ? { tourOffer: { tour, offer } } : fail("tour <tour> by <offer>");
    }
    case "outfit": return { outfit: one("outfit <outfit>") };
    case "comment": return { snsComment: one("comment <post>.<comment>") };
    case "liked": return { snsLiked: one("liked <post>") };
    case "count": {
      if (!/^[a-z][a-z0-9_]*$/u.test(rest[0] ?? "")) return fail("count <name> >= N (or <= N)");
      return { count: { name: rest[0], ...compared("count <name> >= N (or <= N)", 1, (value) => (/^(?:0|[1-9][0-9]*)$/u.test(value) ? Number(value) : undefined)) } };
    }
    case "weekday": {
      const days = one("weekday 5,6 (Monday is 0)").split(",").map((day) => (/^[0-6]$/u.test(day) ? Number(day) : NaN));
      return days.some(Number.isNaN) ? fail("weekday 5,6 (Monday is 0)") : { weekday: days };
    }
  }
  if (part in LATER_PARTS)
    throw new Error(`Condition part "${part}" is not available yet (stage ${LATER_PARTS[part]}): until then it is never recorded, so it could never be true`);
  throw new Error(`Unknown condition part: ${part}`);
}

/** The JSON condition a condition text stands for; throws with the reason when it is not one. */
export function parseConditionText(text: string): Condition {
  const words = text.trim().split(/\s+/u).filter(Boolean);
  if (!words.length) throw new Error("Empty condition");
  const negated = words[0] === "not";
  if (negated && words.length === 1) throw new Error("Empty condition after not");
  const leaf = leafOf(negated ? words.slice(1) : words);
  const condition: Condition = negated ? { not: leaf } : leaf;
  const issues = conditionIssues(condition);
  if (issues.length) throw new Error(`Invalid condition "${text.trim()}": ${issues.map((issue) => issue.message).join("; ")}`);
  return condition;
}

/** All of the `when` conditions and none of the `until` ones (undefined when there is neither). */
export function combineWhenUntil(when: readonly Condition[], until: readonly Condition[]): Condition | undefined {
  const parts = [...when, ...(until.length ? [{ not: until.length === 1 ? until[0] : { any: [...until] } }] : [])];
  return parts.length === 0 ? undefined : parts.length === 1 ? parts[0] : { all: parts };
}

const NAMED: Record<string, string> = {
  sceneSeen: "seen", sceneDone: "done", sceneStarted: "started",
  cityCompleted: "city", datePlayed: "date",
  rented: "rented", time: "time", flag: "flag", met: "met", condition: "condition", clue: "clue", outfit: "outfit", snsComment: "comment",
  snsLiked: "liked",
};
const FLAGS: Record<string, string> = {
  couple: "couple", dateSinceRejection: "date_since_rejection", rejected: "rejected", deferred: "deferred", confessionReady: "confession_ready",
  normalDateAvailable: "normal_date_available",
};
const RANGES: Record<string, string> = { cityDay: "day", journeyDay: "journey_day", money: "money", romanceStage: "stage", datesCompleted: "dates" };
const range = (value: { atLeast?: number; atMost?: number }) => (value.atLeast !== undefined ? `>= ${value.atLeast}` : `<= ${value.atMost}`);

/**
 * The text form of a condition one part (or `not` and one part) is: what parseConditionText reads back into it.
 * Undefined for any other condition (`all`・`any`, or a form the text does not have).
 */
export function conditionText(condition: Condition): string | undefined {
  const text = (() => {
    const entries = Object.entries(condition as Record<string, unknown>);
    if (entries.length !== 1) return undefined;
    const [[key, value]] = entries;
    if (key === "not") {
      const inner = conditionText(value as Condition);
      return inner && !inner.startsWith("not ") ? `not ${inner}` : undefined;
    }
    const object = value as Record<string, unknown>;
    if (key in NAMED) return typeof value === "string" ? `${NAMED[key]} ${value}` : undefined;
    if (key in FLAGS) return value === true ? FLAGS[key] : undefined;
    if (key in RANGES) return `${RANGES[key]} ${range(object)}`;
    switch (key) {
      case "item": return `item ${String(object.id)} ${String(object.is)}`;
      case "rides": return `rides ${String(object.mode)} >= ${String(object.atLeast)}`;
      case "relationship": return `rel ${String(object.axis)} ${range(object)}`;
      case "tourOffer": return `tour ${String(object.tour)} by ${String(object.offer)}`;
      case "count": return `count ${String(object.name)} ${range(object)}`;
      case "weekday": return Array.isArray(value) ? `weekday ${value.join(",")}` : undefined;
    }
    return undefined;
  })();
  if (text === undefined) return undefined;
  try {
    return JSON.stringify(parseConditionText(text)) === JSON.stringify(condition) ? text : undefined;
  } catch {
    return undefined;
  }
}
