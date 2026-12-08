import { describe, expect, it } from "vitest";
import { compileInk } from "./ink-validation";
import { MODULES_FILE, MODULES_INK } from "./modules-ink";
import { readPlaceFile } from "./place-files";
import { placeScenes } from "./scene-table";
import type { SceneEntry } from "../src/content/scene-schemas";

// A tour's steps in the scene table (tour stages 2b, 3; `# at: tour <tour> <step>`): the scenes before and after a step (a leg's
// narration and its in-car talk are scenes before its move, in number order since docs/17 stage 1-3), and what content:build
// refuses: an unknown tour or step, and the old forms `# scene: tour_leg` and `# priority: after leg`.

const top = "INCLUDE modules.ink\n-> DONE\n";
/** The fictional tour smp_x_tour_fort: out (a leg), visit (an event step), back (a leg), in the city x. */
const tourStep = (tourId: string, stepId: string) => tourId !== "smp_x_tour_fort" ? undefined
  : stepId === "out" || stepId === "back" ? { cityId: "x", kind: "leg" as const } : stepId === "visit" ? { cityId: "x", kind: "event" as const } : undefined;
const at = (step: string) => `# at: tour smp_x_tour_fort ${step}\n`;
const choice = (id: string, tags = "") => `* [はい。 # option: ${id}]\n${tags}    y\n    -> END\n`;

/** The scene entries of one place file whose knots are [name, head, body]. */
function scenesOf(...knots: [name: string, head: string, body?: string][]): SceneEntry[] {
  const source = top + knots.map(([name, head, body = "x\n-> END\n"]) => `\n=== ${name} ===\n${head}${body}`).join("");
  const file = readPlaceFile("places/smp_x_tour_fort", source);
  const compiled = compileInk(file.source, "places/smp_x_tour_fort.ink", { [MODULES_FILE]: MODULES_INK });
  return placeScenes({ file, compiled, mains: [], landmarkCity: () => "x", tourStep }).map((item) => item.entry);
}
const talk = (step: string, priority: string) => `# scene\n${at(step)}# priority: ${priority}\n`;

describe("a tour's steps in the scene table (tour stages 2b, 3)", () => {
  it("reads the scenes before and after the steps (the narration and the in-car talk among them), in the tour's city", () => {
    const scenes = scenesOf(["smp_x_morning", talk("out", "-3")], ["smp_x_out_leg", talk("out", "-2")],
      ["smp_x_out_car", talk("out", "-1"), choice("yes", "    # rel: trust +1\n    # set: smp_x_flag\n")],
      ["smp_x_after_visit", talk("visit", "+1")], ["smp_x_home", talk("back", "+1")]);
    expect(scenes.map(({ id, kind, cityId, at: moments, priority }) => ({ id, kind, cityId, at: moments, priority }))).toEqual([
      { id: "smp_x_morning", kind: "scene", cityId: "x", at: [{ tour: "smp_x_tour_fort", step: "out" }], priority: -3 },
      { id: "smp_x_out_leg", kind: "scene", cityId: "x", at: [{ tour: "smp_x_tour_fort", step: "out" }], priority: -2 },
      { id: "smp_x_out_car", kind: "scene", cityId: "x", at: [{ tour: "smp_x_tour_fort", step: "out" }], priority: -1 },
      { id: "smp_x_after_visit", kind: "scene", cityId: "x", at: [{ tour: "smp_x_tour_fort", step: "visit" }], priority: 1 },
      { id: "smp_x_home", kind: "scene", cityId: "x", at: [{ tour: "smp_x_tour_fort", step: "back" }], priority: 1 },
    ]);
    expect(scenes[2].options).toEqual([{ id: "yes", knot: "smp_x_out_car", rel: { trust: 1 }, set: ["smp_x_flag"] }]);
  });

  const refusals: [what: string, knots: [string, string, string?][], message: string][] = [
    ["an unknown tour", [["smp_x_a", "# scene\n# at: tour smp_x_tour_nowhere out\n# priority: -1\n"]], "Unknown tour or tour step in # at: tour smp_x_tour_nowhere step out"],
    ["an unknown step", [["smp_x_a", talk("lunch", "-1")]], "Unknown tour or tour step in # at: tour smp_x_tour_fort step lunch"],
    ["the old narration", [["smp_x_a", `# scene: tour_leg\n${at("out")}`]], "# scene: tour_leg is now a bare # scene with a negative # priority:"],
    ["the old in-car priority", [["smp_x_a", talk("out", "after leg")]], "# priority: takes a whole number or after <part>"],
  ];
  it.each(refusals)("refuses %s", (_what, knots, message) => {
    expect(() => scenesOf(...knots)).toThrow(message);
  });
});
