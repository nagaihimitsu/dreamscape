import { readFileSync, readdirSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { GRAY } from "../components/greys";
import { EASE, MOTION, MOTION_STAGGER, NOTICE, PRESENT } from "../components/motion";

/**
 * The design's rules (2026-11-25 user decision, remade 2026-11-28; styles.css :root, docs/14 「デザインの決まり」): every
 * stylesheet takes its font sizes, line heights, room (margins, padding, gaps: --ds-space-*, since 2026-11-28), corners,
 * layers and colours from them (all stylesheets since 2026-11-26). What is a thing's
 * own (a phone's body and corners, a game's artwork, an effect's word larger than the steps or following the screen) is
 * named once as a custom property at the head of its stylesheet and used by that name. A colour of the rules at an alpha
 * is color-mix() of its name. A part orders its own pieces with 0–9; every layer above that is a --ds-layer-*.
 */
const read = (path: string) => readFileSync(new URL(`../../${path}`, import.meta.url), "utf8").replace(/\/\*[\s\S]*?\*\//g, "");

/** Every stylesheet under src/. */
const STYLESHEETS = (readdirSync(new URL("../", import.meta.url), { recursive: true }) as string[])
  .filter((path) => path.endsWith(".css"))
  .map((path) => `src/${path.replaceAll("\\", "/")}`)
  .sort();

/** The declarations of a stylesheet: property and value (a value never holds `{`, `}` or `;`). */
const declarations = (css: string) =>
  [...css.matchAll(/([-\w]+)\s*:\s*([^;{}]+);/g)].map(([, property, value]) => ({ property, value: value.replace(/\s+/g, " ").trim() }));

const COLOUR_LITERAL = /#[0-9a-fA-F]{3,8}\b|\b(?:rgba?|hsla?)\((?!\s*var\()/;

/** A value without its functions (calc(), env(), var(), color-mix()…), so what is left is what was written bare. */
const bareOf = (value: string) => {
  let bare = value;
  for (let before = ""; before !== bare; ) [before, bare] = [bare, bare.replace(/[a-z-]*\([^()]*\)/g, "")];
  return bare;
};
/** The positive pixel lengths written bare in a value. */
const barePixels = (value: string) => [...bareOf(value).matchAll(/(?<![\w.-])(\d*\.?\d+)px\b/g)].map(([, px]) => Number(px)).filter((px) => px > 0);
/** The layers of a value, split at its top-level commas. */
const layersOf = (value: string) => {
  const layers: string[] = [];
  let depth = 0;
  let current = "";
  for (const character of value) {
    if (character === "(") depth += 1;
    if (character === ")") depth -= 1;
    if (character === "," && depth === 0) {
      layers.push(current.trim());
      current = "";
    } else current += character;
  }
  return [...layers, current.trim()];
};
const KEYFRAMES = /@keyframes[^{]*\{(?:[^{}]*\{[^{}]*\})*[^{}]*\}/g;
/** A light the layer is made of (a glow, a gleam, a ring of a colour): not a shadow. */
const LIGHT_LAYER = /--ds-(?:light|game-mark|glass-mark|focus|here|on-dark|action-edge|surface|field|right|wrong)|--[\w-]*-(?:fill|mark|glow|edge|line|ground|ring)\b/;

const typeErrors = (css: string, drawing = false) => {
  const wrong: string[] = [];
  // A typeface of a thing's own: one this stylesheet loads itself (@font-face), as a mini-game's handwriting.
  const ownFaces = [...css.matchAll(/@font-face\s*\{[^}]*font-family\s*:\s*([^;}]+)/g)].map(([, face]) => face.trim());
  for (const { property, value } of declarations(css.replace(/@font-face\s*\{[^}]*\}/g, ""))) {
    if (property === "font-size" && !/^(?:var\(--[\w-]+\)|inherit|calc\(.*var\(.*\))$/.test(value)) {
      wrong.push(`font-size: ${value} (not a step of the type scale)`);
    }
    if (property === "line-height" && !/^(?:var\(--[\w-]+\)|1|0|normal|inherit|calc\(.*var\(.*\))$/.test(value)) {
      wrong.push(`line-height: ${value} (not one of the rules' line heights)`);
    }
    if (/^border(?:-(?:top|bottom)-(?:left|right))?-radius$/.test(property) && /(?<![\w.(-])[\d.]+px\b/.test(value.replace(/calc\([^)]*var\([^)]*\)[^)]*\)/g, ""))) {
      wrong.push(`${property}: ${value} (not one of the rules' corners)`);
    }
    // The room: a step of --ds-space-* (0, a negative pull such as a bleed's, and a calc() or env() are geometry).
    if (/^(?:margin|padding)(?:-[a-z-]+)?$|^(?:row-|column-)?gap$/.test(property)) {
      let bare = value;
      for (let before = ""; before !== bare; ) [before, bare] = [bare, bare.replace(/[a-z-]*\([^()]*\)/g, "")];
      if ([...bare.matchAll(/(?<![\w.-])(\d*\.?\d+)px\b/g)].some(([, px]) => Number(px) > 0)) {
        wrong.push(`${property}: ${value} (not a step of the room: --ds-space-*)`);
      }
    }
    // The weight: one of three (a face's own @font-face is left out above).
    if (property === "font-weight" && !/^(?:var\(--ds-weight-[\w-]+\)|inherit)$/.test(value)) {
      wrong.push(`font-weight: ${value} (not one of the rules' weights: --ds-weight-*)`);
    }
    // The letter spacing: one of four, or none (a negative pull that sets two marks together is geometry).
    if (property === "letter-spacing" && !/^(?:var\(--ds-tracking-\d\)|0|normal|inherit|-[\d.]+em)$/.test(value)) {
      wrong.push(`letter-spacing: ${value} (not one of the rules' letter spacings: --ds-tracking-*)`);
    }
    // An edge's width (a border, an outline): one of four; a wider one is a shape's geometry (a triangle, a frame).
    if (/^(?:border|outline)(?:-(?:top|right|bottom|left|block|inline)(?:-(?:start|end))?)?(?:-width)?$/.test(property) && barePixels(value).some((px) => px <= 8)) {
      wrong.push(`${property}: ${value} (not one of the rules' edges: --ds-edge-*)`);
    }
    // A position's offset: a step of the room (a negative pull and a far place are geometry).
    if (/^(?:top|left|right|bottom|inset(?:-[a-z-]+)?)$/.test(property) && barePixels(value).some((px) => px >= 2 && px <= 32)) {
      wrong.push(`${property}: ${value} (an offset not a step of the room: --ds-space-*)`);
    }
    // Room added in a calc(): a step of the room too.
    if (/^(?:margin|padding)(?:-[a-z-]+)?$|^(?:row-|column-)?gap$|^(?:top|left|right|bottom|inset(?:-[a-z-]+)?)$|^(?:max-|min-)?(?:width|height)$/.test(property)
      && [...value.matchAll(/calc\([^;]*?[+-]\s*(\d*\.?\d+)px/g)].some(([, px]) => Number(px) >= 2 && Number(px) <= 32)) {
      wrong.push(`${property}: ${value} (room in a calc() not a step of the room: --ds-space-*)`);
    }
    // Room in em follows the text, not the rules: the steps of the room.
    if (/^(?:margin|padding)(?:-[a-z-]+)?$|^(?:row-|column-)?gap$/.test(property) && /(?<![\w.-])\d*\.?\d+em\b/.test(bareOf(value))) {
      wrong.push(`${property}: ${value} (room in em, not a step of the room: --ds-space-*)`);
    }
    // A card's width in rem: one of two.
    if (/^(?:max-)?width$/.test(property) && /\d*\.?\d+rem\b/.test(value)) wrong.push(`${property}: ${value} (a card's width not one of the rules': --ds-card*)`);
    // The focus ring's distance from its control: one of two.
    if (property === "outline-offset" && !/^(?:0|var\(--ds-focus-offset(?:-in)?\))$/.test(value)) wrong.push(`outline-offset: ${value} (not one of the rules': --ds-focus-offset*)`);
    // A picture's shape: one of four (a mini-game's drawing keeps its own).
    if (!drawing && property === "aspect-ratio" && !/^(?:1|3 \/ 2|2 \/ 3|4 \/ 3|auto|var\(.*\))$/.test(value)) wrong.push(`aspect-ratio: ${value} (not one of the rules' shapes: 1, 3 / 2, 2 / 3, 4 / 3)`);
    // The height of a press or a row: one of three.
    if (property === "min-height" && barePixels(value).some((px) => px >= 30 && px <= 70)) {
      wrong.push(`min-height: ${value} (not one of the rules' press heights: --ds-press-*)`);
    }
    // The width of a panel, a dialog, the page: one of three (inside min() and calc() too).
    if (/^(?:max-)?width$/.test(property) && [...value.matchAll(/(?<![\w.-])(\d+)px\b/g)].some(([, px]) => Number(px) >= 500 && Number(px) <= 900)) {
      wrong.push(`${property}: ${value} (not one of the rules' widths: --ds-width-*)`);
    }
    if (property === "z-index" && /^\d{2,}$/.test(value)) wrong.push(`z-index: ${value} (a layer not named: --ds-layer-*)`);
    if (property === "font" && value !== "inherit") wrong.push(`font: ${value} (write font-family, font-size and line-height from the rules)`);
    if (property === "font-family" && !/^(?:var\(--[\w-]+\)|inherit)$/.test(value) && !ownFaces.some((face) => value.startsWith(face))) {
      wrong.push(`font-family: ${value} (not one of the rules' typefaces)`);
    }
  }
  // An icon's size: one of four.
  for (const [, selector, body] of css.replace(KEYFRAMES, "").matchAll(/([^{}]+)\{([^{}]*)\}/g)) {
    if (!selector.includes(".icon")) continue;
    for (const { property, value } of declarations(body + ";")) {
      if (/^(?:width|height)$/.test(property) && /^\d+px$/.test(value)) wrong.push(`${property}: ${value} (an icon's size not one of the rules': --ds-icon-*)`);
    }
  }
  for (const { property, value } of declarations(css.replace(KEYFRAMES, ""))) {
    // A blur: one of three.
    if (!property.startsWith("--") && /blur\(\s*\d*\.?\d+px/.test(value)) wrong.push(`${property}: ${value} (a blur not one of the rules': --ds-blur-*)`);
    // An opacity between 0 and 1: one of four (a keyframe's steps are its motion's own).
    if (property === "opacity" && !/^(?:0|1|var\(--[\w-]+\))$/.test(value)) {
      wrong.push(`opacity: ${value} (not one of the rules' opacities: --ds-opacity-*)`);
    }
    if (property === "box-shadow") {
      for (const layer of layersOf(value)) {
        // A ring (0 0 0 and its width): its width is an edge's.
        if (/^(?:inset )?0 0 0 \d*\.?\d+px\b/.test(layer) && barePixels(layer).some((px) => px <= 8)) {
          wrong.push(`box-shadow: ${layer} (a ring's width not one of the rules' edges: --ds-edge-*)`);
        }
      }
    }
  }
  return wrong;
};

/** A value without its gradients (their stops are a curve, not a colour's alpha). */
const withoutGradients = (value: string) => {
  let bare = value;
  for (let before = ""; before !== bare; ) [before, bare] = [bare, bare.replace(/(?:repeating-)?(?:linear|radial|conic)-gradient\((?:[^()]|\([^()]*\)|\((?:[^()]|\([^()]*\))*\))*\)/g, "")];
  return bare;
};
const ALPHAS = new Set([0, 8, 16, 32, 50, 70, 88, 100]);
/** A colour's transparency (color-mix's share): one of six, with 0 and 100 (a gradient's stops and a motion's steps are theirs). */
const alphaErrors = (css: string) =>
  declarations(css.replace(KEYFRAMES, ""))
    .filter(({ property, value }) => !(property.startsWith("--") && /transparent\)\s*(?:calc\(|\d+%)/.test(value)))
    .flatMap(({ property, value }) => [...withoutGradients(value).matchAll(/color-mix\(in srgb, [^,]*? (\d+(?:\.\d+)?)%/g)]
      .filter(([, share]) => !ALPHAS.has(Number(share)))
      .map(([, share]) => `${property}: ${share}% (not one of the rules' transparencies: 8, 16, 32, 50, 70, 88)`));
/** A grey a stylesheet names for a thing of its own (not a mini-game's drawing): one of the six (--ds-gray-*), white or black. */
const greyErrors = (css: string) =>
  declarations(css)
    .filter(({ property }) => property.startsWith("--") && !property.startsWith("--ds-"))
    .flatMap(({ property, value }) => [...value.matchAll(/#([0-9a-fA-F]{6})(?:[0-9a-fA-F]{2})?\b|rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)/g)]
      .filter(([, hex, r, g, b]) => {
        const channels = hex ? [0, 2, 4].map((at) => parseInt(hex.slice(at, at + 2), 16)) : [r, g, b].map(Number);
        return Math.max(...channels) - Math.min(...channels) <= 16;
      })
      .map(([literal]) => `${property}: ${literal} (a grey not one of the rules': --ds-gray-*, --ds-light, --ds-shade)`));

/**
 * A motion's length and way (not a mini-game's: its timing is its play): up to 1.4 s, one of the six (--motion-*), and one
 * of the three ways (--ease-*), or linear or steps(). A longer one is a presentation's own length; under 10 ms, an instant
 * reset; inside calc(), an offset.
 */
const motionErrors = (css: string, ambient = false) =>
  declarations(css.replace(KEYFRAMES, ""))
    .filter(({ property }) => /^(?:transition|animation)(?:-(?:duration|delay|timing-function))?$/.test(property))
    .flatMap(({ property, value }) => {
      const bare = bareOf(value.replace(/var\([^()]*\)/g, ""));
      const wrong: string[] = [];
      for (const [, number, unit] of bare.matchAll(/(?<![\w.-])(\d*\.?\d+)(ms|s)\b/g)) {
        const ms = Number(number) * (unit === "s" ? 1000 : 1);
        if (ms >= 10 && ms <= 1400) wrong.push(`${property}: ${value} (a length not one of the rules': --motion-*)`);
        if (ms > 1400 && !ambient) wrong.push(`${property}: ${value} (a presentation's length not one of the rules': --present-*)`);
      }
      if (/\b(?:ease|ease-in|ease-out|ease-in-out)\b|cubic-bezier\(/.test(bareOf(value))) wrong.push(`${property}: ${value} (a way not one of the rules': --ease-*)`);
      return wrong;
    });

/**
 * The screen sizes a layout changes at (2026-11-28 user decision): widths 360, 480, 600 and 700 px, heights 500, 620 and
 * 700 px; a query's upper bound is the size, its lower bound the size and 1 px (a pair never overlaps nor leaves a gap).
 */
const BREAKPOINTS = {
  "max-width": [360, 480, 600, 700], "min-width": [361, 481, 601, 701],
  "max-height": [500, 620, 700], "min-height": [501, 621, 701],
} as const;
const breakpointErrors = (text: string) =>
  [...text.matchAll(/\b((?:max|min)-(?:width|height)):\s*(\d+)px/g)]
    .filter(([, feature, px]) => !(BREAKPOINTS[feature as keyof typeof BREAKPOINTS] as readonly number[]).includes(Number(px)))
    .map(([query]) => `${query} (not one of the rules' screen sizes)`);
const mediaErrors = (css: string) => [...css.matchAll(/@media([^{]+)\{/g)].flatMap(([, query]) => breakpointErrors(query));

/** A face, an item's picture, a thumbnail, a dot or a map's mark: its size one of the rules' (not a drawn shape's ::before). */
const THING = /face|\bimg\b|picture|thumb|(?:^|[-.])dot\b|-dot|avatar|marker|token|legend|trail|-photo\b/;
const sizeErrors = (css: string) =>
  [...css.replace(KEYFRAMES, "").matchAll(/([^{}]+)\{([^{}]*)\}/g)]
    .filter(([, selector]) => THING.test(selector) && !/::(?:before|after)|\.icon/.test(selector))
    .flatMap(([, , body]) => declarations(body + ";"))
    .filter(({ property, value }) => /^(?:min-|max-)?(?:width|height)$/.test(property) && /^(\d+)px$/.test(value) && Number.parseInt(value, 10) >= 6 && Number.parseInt(value, 10) <= 112)
    .map(({ property, value }) => `${property}: ${value} (a thing's size not one of the rules': --ds-size-*, --ds-press-*)`);
/** A plain way of coming in (fading, rising, dropping, growing) is one of the four shared ones (styles.css's ds-*-in). */
const entranceErrors = (css: string) =>
  [...css.matchAll(/@keyframes\s+([\w-]+)\s*\{\s*(?:from|0%)\s*\{([^{}]*)\}\s*\}/g)]
    .filter(([, name, body]) => !name.startsWith("ds-") && declarations(body.trim().replace(/;?$/, ";")).every(({ property, value }) =>
      (property === "opacity" && value === "0") || (property === "transform" && /^(?:translateY\([^()]*\)|scale\([\d.]+\)|\s)+$/.test(value))))
    .map(([, name]) => `@keyframes ${name} (a plain way of coming in: use ds-fade-in, ds-rise-in, ds-drop-in or ds-pop-in)`);

/** The shadows a thing casts: one of the rules' (a mini-game's drawing keeps its own, and a glow of light is not a shadow). */
const shadowErrors = (css: string) =>
  declarations(css.replace(KEYFRAMES, ""))
    .filter(({ property }) => property === "box-shadow" || property === "text-shadow")
    .flatMap(({ value }) => layersOf(value))
    .filter((layer) => !layer.startsWith("var(") && !layer.startsWith("inset") && !/^0 0 0 /.test(layer) && !LIGHT_LAYER.test(layer))
    .filter((layer) => {
      const lengths = layer.match(/^(-?\d*\.?\d+(?:px)?\s+){2}(\d*\.?\d+)px/);
      return lengths !== null && Number(lengths[2]) > 0;
    })
    .map((layer) => `${layer} (a shadow not one of the rules': --ds-shadow-*, --ds-scene-text-shadow, --ds-action-text-shadow)`);

/**
 * A press that cannot be pressed now, one of two forms (2026-11-28): a pane to press goes flat (opacity 1, the disabled
 * ground and ink, no edge, no shadow), and a bare mark or word fades (--ds-opacity-faint, styles.css's button:disabled).
 * The pointer is the plain one. Under the pointer, a press without a lighter ground of its own lifts by --ds-hover-filter.
 */
const stateErrors = (css: string) =>
  [...css.replace(KEYFRAMES, "").matchAll(/([^{}]+)\{([^{}]*)\}/g)].flatMap(([, selector, body]) => {
    const said = Object.fromEntries(declarations(body + ";").map(({ property, value }) => [property, value]));
    const wrong: string[] = [];
    const name = selector.trim().replace(/\s+/g, " ");
    if (said.cursor === "not-allowed") wrong.push(`${name} { cursor: not-allowed } (a press that cannot be pressed keeps the plain pointer)`);
    if (/:disabled|\[aria-disabled|\[data-settling\]/.test(selector)) {
      if (said.opacity !== undefined && !["1", "var(--ds-opacity-faint)"].includes(said.opacity)) wrong.push(`${name} { opacity: ${said.opacity} } (disabled: 1, flat, or --ds-opacity-faint)`);
      if (said.background === "var(--ds-disabled-bg)") {
        const flat = { opacity: "1", color: "var(--ds-disabled-ink)", "box-shadow": "none" };
        for (const [property, value] of Object.entries(flat)) if (said[property] !== value) wrong.push(`${name} { ${property}: ${said[property] ?? "(unset)"} } (the flat disabled form: ${property}: ${value})`);
      }
    }
    // A focus ring is the two-tone one (2026-11-29): white (--ds-focus) with the dark halo, outside a control or inside a picture.
    if (/:focus-visible/.test(selector) && said.outline !== undefined && said.outline !== "none"
      && !/^var\(--ds-edge-thick\) solid var\(--ds-focus\)$/.test(said.outline)) wrong.push(`${name} { outline: ${said.outline} } (the focus ring: --ds-focus with --ds-focus-halo)`);
    if (/:hover/.test(selector) && said.filter !== undefined && said.filter !== "var(--ds-hover-filter)") wrong.push(`${name} { filter: ${said.filter} } (under the pointer: --ds-hover-filter)`);
    return wrong;
  });

/**
 * The parts written one way (2026-11-29): a press's square in --ds-press-* (not 44, 48 or 56px written bare), the
 * phone's edges in --ds-safe-* (env() is named once in styles.css), a pane's blur with its -webkit- twin, and words
 * for screen readers hidden by styles.css's one rule (.sr-only), never a recipe of a part's own.
 */
const partErrors = (css: string, path: string) => {
  const wrong: string[] = [];
  for (const { property, value } of declarations(css.replace(KEYFRAMES, ""))) {
    if (/^(?:min-|max-)?(?:width|height)$/.test(property) && /^(?:44|48|56)px$/.test(value)) wrong.push(`${property}: ${value} (a press's size: --ds-press-*)`);
    if (path !== "src/app/styles.css" && /env\(safe-area-inset-/.test(value)) wrong.push(`${property}: ${value} (the phone's edges: --ds-safe-*)`);
    if (/^(?:margin|padding)(?:-[a-z-]+)?$/.test(property) && /\d+px \+ var\(--ds-safe-/.test(value)) wrong.push(`${property}: ${value} (the room beside the phone's edges: --ds-space-*)`);
    if (path !== "src/app/styles.css" && property === "clip-path" && value === "inset(50%)") wrong.push(`${property}: ${value} (words for screen readers: .sr-only)`);
    if (property === "clip" && /rect\(/.test(value)) wrong.push(`${property}: ${value} (words for screen readers: .sr-only)`);
    // The face has no tabular figures (its figures are one width already) and no italic (font-synthesis: none): neither is written.
    if ((property === "font-variant-numeric" && /tabular-nums/.test(value)) || (property === "font-style" && value === "italic")) wrong.push(`${property}: ${value} (the face has none)`);
    // A pane's, a dialog's or a card's width (300–500 px) is a card's (--ds-card-narrow, --ds-card); a drawn presentation keeps its own.
    if (/^(?:min-|max-)?width$|^grid-template-columns$/.test(property) && !/travel-transition|reasoning-cutin|time-passage|city-arrival/.test(path)
      && [...value.matchAll(/(?<![\w.-])(\d+)px\b/g)].some(([, px]) => Number(px) >= 300 && Number(px) <= 500)) wrong.push(`${property}: ${value} (a card's width: --ds-card-narrow, --ds-card)`);
  }
  for (const [, body] of css.matchAll(/\{([^{}]*)\}/g)) {
    const plain = body.match(/(?<![-\w])backdrop-filter\s*:\s*([^;]+);/)?.[1].trim();
    const webkit = body.match(/-webkit-backdrop-filter\s*:\s*([^;]+);/)?.[1].trim();
    if (plain !== webkit) wrong.push(`backdrop-filter: ${plain ?? "(unset)"} / -webkit-backdrop-filter: ${webkit ?? "(unset)"} (the same, both)`);
  }
  return wrong;
};

/** The steps of a scale defined in styles.css: its custom properties with this prefix. */
const stepsOf = (root: string, prefix: string) => [...new Set([...root.matchAll(new RegExp(`(${prefix}[\\w-]*)\\s*:`, "g"))].map(([, name]) => name))];

/** A mini-game's own drawing (its skin.css): the shapes, shadows, sizes and moves of a picture keep their own; its frame
 * (host.css, engines/*.css: the start card, the result card, the presses) is the screens' UI and keeps the rules. */
const drawing = (path: string) => /^src\/minigames\/[\w-]+\/skin\.css$/.test(path);

describe("the design's rules", () => {
  // Six patterns at most of each (2026-11-28 user decision), with 0, white and black.
  it("keeps each scale to six steps at most", () => {
    const root = read("src/app/styles.css");
    expect(stepsOf(root, "--ds-text-")).toHaveLength(6);
    expect(stepsOf(root, "--ds-leading-")).toHaveLength(3);
    expect(stepsOf(root, "--ds-space-")).toHaveLength(6);
    expect(stepsOf(root, "--ds-radius-")).toHaveLength(4);
    expect(stepsOf(root, "--ds-weight-")).toHaveLength(3);
    expect(stepsOf(root, "--ds-tracking-")).toHaveLength(4);
    expect(stepsOf(root, "--ds-edge")).toHaveLength(4);
    expect(stepsOf(root, "--ds-opacity-")).toHaveLength(4);
    expect(stepsOf(root, "--ds-gray-")).toHaveLength(6);
    expect(stepsOf(root, "--ds-shadow")).toHaveLength(4);
    expect(stepsOf(root, "--ds-press").filter((name) => !name.endsWith("-shadow"))).toHaveLength(3);
    expect(stepsOf(root, "--ds-icon")).toHaveLength(4);
    expect(stepsOf(root, "--ds-width")).toHaveLength(3);
    expect(stepsOf(root, "--ds-blur")).toHaveLength(3);
    expect(stepsOf(root, "--ds-size-")).toHaveLength(6);
    expect(stepsOf(root, "--ds-card")).toHaveLength(2);
  });

  // One typeface for the words, Noto Sans JP (2026-11-28 user decision), and the hand a photo's print is written in,
  // Klee One (2026-11-29 user decision: the print came back; --ds-font-hand).
  it("loads the web fonts of the rules: Noto Sans JP for the words, Klee One for a photo's hand", () => {
    const html = readFileSync(new URL("../../index.html", import.meta.url), "utf8");
    const families = [...html.matchAll(/fonts\.googleapis\.com\/css2\?([^"']+)/g)].flatMap(([, query]) =>
      [...query.matchAll(/family=([^:&]+)/g)].map(([, family]) => decodeURIComponent(family.replaceAll("+", " "))));
    expect(families).toEqual(["Noto Sans JP", "Klee One"]);
  });

  it("keeps the motion's six lengths and three ways, the same in the stylesheet and the code (src/components/motion.ts)", () => {
    const root = read("src/app/styles.css");
    const lengths = Object.fromEntries([...root.matchAll(/--motion-([a-z]+):\s*(\d+)ms;/g)].map(([, name, ms]) => [name, Number(ms)]));
    const { stagger, ...steps } = lengths;
    expect(steps).toEqual({ ...MOTION });
    expect(stagger).toBe(MOTION_STAGGER);
    const ways = Object.fromEntries([...root.matchAll(/--ease-([a-z-]+):\s*([^;]+);/g)].map(([, name, value]) =>
      [name.replace(/-([a-z])/g, (_, letter: string) => letter.toUpperCase()), value.trim()]));
    expect(ways).toEqual({ ...EASE });
    const presents = Object.fromEntries([...root.matchAll(/--present-([a-z]+):\s*(\d+)ms;/g)].map(([, name, ms]) => [name, Number(ms)]));
    expect(presents).toEqual({ ...PRESENT });
    const notices = Object.fromEntries([...root.matchAll(/--notice-([a-z]+):\s*(\d+)ms;/g)].map(([, name, ms]) => [name, Number(ms)]));
    expect(notices).toEqual({ ...NOTICE });
  });

  it("changes a layout in the code at the stylesheets' screen sizes", () => {
    const queries = ["src/features/tourism/LandmarkObservation.tsx", "src/features/journey/free-time-layout.ts"]
      .flatMap((path) => [...readFileSync(new URL(`../../${path}`, import.meta.url), "utf8").matchAll(/"(\([^"]*(?:max|min)-(?:width|height)[^"]*)"/g)].map(([, query]) => query));
    expect(queries.length).toBeGreaterThan(0);
    expect(queries.flatMap(breakpointErrors)).toEqual([]);
  });

  it("never defines a rule by itself", () => {
    const root = read("src/app/styles.css");
    const selfReferring = [...root.matchAll(/(--ds-[\w-]+)\s*:([^;]*);/g)].filter(([, name, value]) => value.includes(`var(${name})`)).map(([, name]) => name);
    expect(selfReferring).toEqual([]);
  });

  it("names every grey of the rules once, as one of the six", () => {
    const root = read("src/app/styles.css").split(/\n\}\n/)[0];
    const greys = [...root.matchAll(/(--ds-[\w-]+)\s*:\s*(#[0-9a-fA-F]{6})\b/g)].filter(([, , hex]) => {
      const [r, g, b] = [1, 3, 5].map((at) => parseInt(hex.slice(at, at + 2), 16));
      return Math.max(r, g, b) - Math.min(r, g, b) < 24;
    });
    // The colours that carry a meaning (a right or missed answer, the current place, an action that cannot be undone,
    // an emphasised word) are tinted, not greys.
    const meaning = /^--ds-(?:right|wrong|danger|here|emphasis)/;
    expect(greys.map(([, name]) => name).filter((name) => !meaning.test(name) && !/^--ds-(?:gray-[1-6]|light|shade)$/.test(name))).toEqual([]);
  });

  it("gives the code the six greys of the stylesheet (src/components/greys.ts)", () => {
    const root = read("src/app/styles.css");
    const greys = Object.fromEntries([...root.matchAll(/--ds-gray-([1-6]):\s*(#[0-9a-f]{6});/g)].map(([, step, hex]) => [step, hex]));
    expect(greys).toEqual(Object.fromEntries(Object.entries(GRAY)));
  });

  // What the code draws or plays outside a mini-game takes its greys from GRAY and its ways of motion from EASE (a drawn
  // scene or portrait keeps the colours of what it draws).
  const DRAWINGS = /SceneView|transport-art|EnemyPortrait|greys\.ts$/;
  const CODE = (readdirSync(new URL("../", import.meta.url), { recursive: true }) as string[])
    .map((path) => `src/${path.replaceAll("\\", "/")}`)
    .filter((path) => /\.tsx?$/.test(path) && !/\.test\.tsx?$|^src\/(?:minigames|dev)\//.test(path));
  it("draws the code's greys with the rules' greys and plays its motions in the rules' ways", () => {
    const wrong = CODE.flatMap((path) => {
      const text = readFileSync(new URL(`../../${path}`, import.meta.url), "utf8");
      const found = [...text.matchAll(/easing:\s*["'`]([^"'`]+)/g)].map(([, way]) => `${path}: easing "${way}" (EASE)`);
      if (!DRAWINGS.test(path)) {
        for (const [hex] of text.matchAll(/#[0-9a-fA-F]{6}\b/g)) {
          const [r, g, b] = [1, 3, 5].map((at) => parseInt(hex.slice(at, at + 2), 16));
          if (Math.max(r, g, b) - Math.min(r, g, b) < 24 && !/^#(?:ffffff|000000)$/i.test(hex)) found.push(`${path}: ${hex} (GRAY)`);
        }
      }
      return found;
    });
    expect(CODE.length).toBeGreaterThan(100);
    expect(wrong).toEqual([]);
  });

  // The screen's words, one way (2026-11-28; docs/14 「言葉の書き方」): a button or a name quoted in 「」 (『』 is the
  // narration's, for words remembered), and a wait said 「読み込み中…」.
  it("writes the screen's words one way", () => {
    const wrong = CODE.filter((path) => !/content\/tags\.ts$|components\/item-out\.ts$/.test(path)).flatMap((path) => {
      const text = readFileSync(new URL(`../../${path}`, import.meta.url), "utf8").replace(/\/\*[\s\S]*?\*\/|\/\/.*$/gm, "");
      return [...text.matchAll(/『[^』]*』|読み込んでいます…/g)].map(([words]) => `${path}: ${words}`);
    });
    expect(wrong).toEqual([]);
  });

  // One word, one mark, one way for each (2026-11-29; docs/14 「言葉の書き方」): the hotel and its 「休む」 and 「待機」, a right
  // answer's ○ (✓ is done, found or chosen), a place's one mark in PLACE_MARK (●; docs/17 stage 5: no ◆ ♥ ◇ ♡ for its kinds).
  it("names each thing on the screen one way", () => {
    const wrong = CODE.filter((path) => !/place-marks\.ts$/.test(path)).flatMap((path) => {
      const text = readFileSync(new URL(`../../${path}`, import.meta.url), "utf8").replace(/\/\*[\s\S]*?\*\/|\/\/.*$/gm, "");
      return [...text.matchAll(/滞在先|ホテルに戻る」|ホテルで休む|時間を進める|✓ 正解|[◇♡◆♥]|[^\s`(（]約\$\{|\$\{[^}]*\.minutes\}分 ·|再試行|再読み込み|>前の写真<\/button>|>次の写真<\/button>/g)].map(([words]) => `${path}: ${words}`);
    });
    expect(wrong).toEqual([]);
  });

  // A text's lines run to its right edge (2026-11-27 user decision; docs/14 「見出しの字の収め方」): iPhone's Safari
  // wraps a `text-wrap: pretty` text early to even its lines and leaves room at the right (the notes of 「オフラインで遊ぶ」,
  // 2026-11-29), and a rule that keeps a word or a phrase whole cuts the lines short in a narrow place. Two even lines are
  // a heading's (FitText, a title bar: `balance`).
  it("wraps every text to its right edge", () => {
    const styles = STYLESHEETS.flatMap((path) => declarations(read(path))
      .filter(({ property, value }) => (/^text-wrap(?:-style)?$/.test(property) && /\bpretty\b/.test(value))
        || (property === "word-break" && /keep-all|auto-phrase/.test(value)))
      .map(({ property, value }) => `${path}: ${property}: ${value}`));
    const code = CODE.flatMap((path) => [...readFileSync(new URL(`../../${path}`, import.meta.url), "utf8")
      .matchAll(/textWrap(?:Style)?:\s*["']pretty["']|wordBreak:\s*["'](?:keep-all|auto-phrase)["']/g)].map(([words]) => `${path}: ${words}`));
    expect([...styles, ...code]).toEqual([]);
  });

  // The code asks whether motion is reduced through src/components/reduced-motion.ts alone (one state, the system's setting
  // or 「演出を短縮する」; a part that follows it as it changes uses its useMotionReduced: 2026-12-13), and no picture says
  // draggable (main.tsx keeps every picture still).
  it("asks one way whether motion is reduced, and keeps every picture from being dragged in one place", () => {
    const wrong: string[] = CODE.filter((path) => !/components\/reduced-motion\.ts$/.test(path)).flatMap((path) => {
      const text = readFileSync(new URL(`../../${path}`, import.meta.url), "utf8").replace(/\/\*[\s\S]*?\*\/|\/\/.*$/gm, "");
      const found: string[] = [];
      if (text.includes("prefers-reduced-motion")) found.push(`${path}: prefers-reduced-motion (motionReduced, useMotionReduced)`);
      if (text.includes("draggable={false}")) found.push(`${path}: draggable={false} (main.tsx)`);
      if (!/press-keys\.ts$/.test(path) && /key === "Enter" \|\| \w+\.key === " "|key === " " \|\| \w+\.key === "Enter"/.test(text)) found.push(`${path}: Enter or Space (press-keys.ts isPressKey)`);
      return found;
    });
    // 2026-12-13「全部止める」: the system's setting and 「演出を短縮する」 share one mark, .reduce-motion on <html>, so a
    // stylesheet writes only that; a second @media copy can lose to it on specificity and stop less.
    for (const path of STYLESHEETS) if (read(path).includes("prefers-reduced-motion")) wrong.push(`${path}: prefers-reduced-motion (.reduce-motion)`);
    expect(wrong).toEqual([]);
  });

  const defined = new Set([...read("src/app/styles.css").matchAll(/(--ds-[\w-]+)\s*:/g)].map(([, name]) => name));

  it("finds the stylesheets", () => expect(STYLESHEETS.length).toBeGreaterThan(50));

  // The shared parts (2026-12-12 user decision: one look for the same kind of thing): what styles.css's layer ds-parts
  // draws is what docs/14 「共通の部品」 lists, so a part is never added, renamed or dropped in one place only.
  it("draws in the layer ds-parts the shared parts that docs/14 lists, and no other", () => {
    const css = read("src/app/styles.css");
    const start = css.indexOf("@layer ds-parts {");
    let end = start;
    for (let depth = 0, at = css.indexOf("{", start); at < css.length; at++) {
      if (css[at] === "{") depth++;
      else if (css[at] === "}" && --depth === 0) { end = at; break; }
    }
    const classes = (text: string) => [...text.matchAll(/\.([a-z][\w-]*)/g)].map(([, name]) => name);
    const drawn = new Set([...css.slice(start, end).matchAll(/([^{}]+)\{/g)].flatMap(([, selector]) => classes(selector)));
    const doc = readFileSync(new URL("../../docs/14_DESIGN_RULES.md", import.meta.url), "utf8");
    const section = doc.slice(doc.indexOf("## 共通の部品"), doc.indexOf("\n## ", doc.indexOf("## 共通の部品") + 1));
    const listed = new Set([...section.matchAll(/`(\.[^`]+)`/g)].flatMap(([, code]) => classes(code)));
    expect([...drawn].filter((name) => !listed.has(name))).toEqual([]);
    expect([...listed].filter((name) => name.startsWith("ds-") && !drawn.has(name))).toEqual([]);
  });

  for (const path of STYLESHEETS) {
    it(`${path} takes its type, room, edges, corners, shadows and layers from the rules`, () => {
      const css = read(path);
      const wrong = typeErrors(css, drawing(path));
      for (const [, name] of css.matchAll(/var\((--ds-[\w-]+)/g)) if (!defined.has(name)) wrong.push(`${name} (not defined in styles.css)`);
      wrong.push(...alphaErrors(css), ...mediaErrors(css));
      if (!drawing(path)) wrong.push(...shadowErrors(css), ...greyErrors(css), ...motionErrors(css, /scene-atmosphere\.css$|character-portrait\.css$/.test(path)), ...sizeErrors(css), ...entranceErrors(css), ...stateErrors(css), ...partErrors(css, path));
      expect(wrong).toEqual([]);
    });
  }

  for (const path of STYLESHEETS) {
    it(`${path} takes its colours from the rules`, () => {
      const wrong = declarations(read(path))
        .filter(({ property, value }) => !property.startsWith("--") && COLOUR_LITERAL.test(value))
        .map(({ property, value }) => `${property}: ${value} (a colour not named)`);
      expect(wrong).toEqual([]);
    });
  }
});
