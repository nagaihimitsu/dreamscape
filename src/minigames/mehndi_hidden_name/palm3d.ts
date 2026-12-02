import {
  AmbientLight, CanvasTexture, DirectionalLight, LinearFilter, Mesh, MeshLambertMaterial, OrthographicCamera, PlaneGeometry, Scene, ShaderChunk, SpotLight,
  SRGBColorSpace, WebGLRenderer, type Texture,
} from "three";
import { PALM_H, PALM_W } from "./pattern";

// Her palm in 3D (three.js; the user's decision of 2026-12-02: 「three.js などで再現して名前を探すゲームに」): the painted
// palm (pattern.ts) worn by a mesh with the hand's relief (the fingers round, the mounds of the palm, the hollow in its
// middle), in the courtyard's night, lit by the lamp itself: a spotlight from a little above and to the right of where the
// lamp is held, its pool as wide as the field's (the stylesheet's --mehndi-lamp-r, flickering with --mehndi-lamp-k and
// gliding with --mehndi-lamp-x and -y, all read back from the page each frame, so the lamp's picture, its glow and its
// light never part), and a faint moonlight that only just shows the broad lines in the dark. The camera looks straight
// down at the palm (orthographic, the field's 300 × 420 units edge to edge), so a point on the screen is the same point of
// the hand as before: the places, the rings, her words and every tap stay where marks.ts says. What moves in depth does
// not move across: her fingers curl toward the player (a bend about their roots; on screen they shorten), and the writing
// glints in the lamp's light (its glow, white over it, only inside the pool; never in the dark).

/** The relief's grid: a vertex every this many units. */
const STEP = 2;
/** How high the hand stands (units) at its thickest, and how far the mounds rise and the hollow sinks. */
const THICKNESS = 15;
/** The lamp's light stands this high over the palm (units), a little up and to the right of what it lights. */
const LAMP_HEIGHT = 130;
const LAMP_LEAN = { x: 0.3, y: 0.42 };
/** Where the fingers bend when she curls them (the field's y of their roots), and how far at the most (radians per unit). */
const KNUCKLE_Y = 214;
const CURL_MAX = 0.0062;
/** Light in the dark: the night's (only just shows the broad lines), the lamp's, and how bright the writing's glint goes. */
const NIGHT = { ambient: 0.16, moon: 0.32 };
const LAMP_LIGHT = 3.5;

/** What the 3D palm wears (pattern.ts's painting). */
export interface Palm3dPainting { colour: HTMLCanvasElement; letters: HTMLCanvasElement; relief: HTMLCanvasElement; glow: HTMLCanvasElement }
/** One frame's light: the lamp's place and pool (units), its brightness (0 out), the writing's glint, and her fingers' curl. */
export interface Palm3dFrame { x: number; y: number; r: number; lamp: number; glint: number; curl: number }
export interface Palm3d {
  render(frame: Palm3dFrame): void;
  resize(width: number, height: number): void;
  dispose(): void;
}

/**
 * The hand's heights on the relief's grid: the silhouette (the painting's alpha) blurred so that the fingers and the
 * palm's edges round off, then the palm's mounds and hollow. Pure but for reading the painting.
 */
function reliefHeights(colour: HTMLCanvasElement, columns: number, rows: number): Float32Array {
  const small = colour.ownerDocument.createElement("canvas");
  small.width = columns;
  small.height = rows;
  const ctx = small.getContext("2d", { willReadFrequently: true })!;
  ctx.drawImage(colour, 0, 0, columns, rows);
  const { data } = ctx.getImageData(0, 0, columns, rows);
  let field = new Float32Array(columns * rows);
  for (let index = 0; index < field.length; index++) field[index] = data[index * 4 + 3] / 255;
  // Three box blurs each way: about a Gaussian, wide enough to round a finger.
  const radius = 4;
  for (let pass = 0; pass < 3; pass++) {
    for (const [along, across, stride, step] of [[columns, rows, columns, 1], [rows, columns, 1, columns]] as const) {
      const next = new Float32Array(field.length);
      for (let line = 0; line < across; line++) {
        const start = line * stride;
        for (let at = 0; at < along; at++) {
          let sum = 0;
          for (let k = -radius; k <= radius; k++) sum += field[start + Math.min(along - 1, Math.max(0, at + k)) * step];
          next[start + at * step] = sum / (2 * radius + 1);
        }
      }
      field = next;
    }
  }
  const mound = (x: number, y: number, cx: number, cy: number, r: number) => Math.max(0, 1 - ((x - cx) ** 2 + (y - cy) ** 2) / (r * r));
  const heights = new Float32Array(field.length);
  for (let row = 0; row < rows; row++) {
    for (let column = 0; column < columns; column++) {
      const x = column * STEP;
      const y = row * STEP;
      const body = Math.sqrt(Math.min(1, field[row * columns + column] * 1.15));
      const shape = 3 * mound(x, y, 212, 330, 42) ** 2 + 1.8 * mound(x, y, 86, 318, 34) ** 2 + 1.2 * mound(x, y, 150, 222, 70) ** 2 - 2.2 * mound(x, y, 148, 292, 52) ** 2;
      heights[row * columns + column] = body * (THICKNESS + shape * body);
    }
  }
  return heights;
}

const texture = (canvas: HTMLCanvasElement, colour: boolean): Texture => {
  const map = new CanvasTexture(canvas);
  if (colour) map.colorSpace = SRGBColorSpace;
  map.minFilter = LinearFilter;
  map.generateMipmaps = false;
  map.anisotropy = 4;
  return map;
};

/** Her palm on a canvas of its own (null: no WebGL here; Skin.tsx then shows the painting as a picture). */
export function createPalm3d(canvas: HTMLCanvasElement, painting: Palm3dPainting): Palm3d | null {
  let renderer: WebGLRenderer;
  try {
    renderer = new WebGLRenderer({ canvas, antialias: true, alpha: true, powerPreference: "low-power" });
  } catch {
    return null;
  }
  renderer.setPixelRatio(Math.min(2, canvas.ownerDocument.defaultView?.devicePixelRatio || 1));
  renderer.setClearColor(0x000000, 0);
  const scene = new Scene();
  // Looking straight down, the field's units edge to edge (y up: the field's y is minus the world's).
  const camera = new OrthographicCamera(0, PALM_W, 0, -PALM_H, 1, 1000);
  camera.position.set(0, 0, 500);

  const columns = PALM_W / STEP + 1;
  const rows = PALM_H / STEP + 1;
  const geometry = new PlaneGeometry(PALM_W, PALM_H, columns - 1, rows - 1);
  geometry.translate(PALM_W / 2, -PALM_H / 2, 0);
  const heights = reliefHeights(painting.colour, columns, rows);
  const position = geometry.attributes.position;
  // The plane's vertices run row by row from the top, as the grid does.
  for (let index = 0; index < position.count; index++) position.setZ(index, heights[index]);
  geometry.computeVertexNormals();

  const map = texture(painting.colour, true);
  const bump = texture(painting.relief, false);
  const glow = texture(painting.glow, false);
  const letters = texture(painting.letters, true);
  const uniforms = {
    uLetters: { value: letters },
    uLamp: { value: [150, 60] as [number, number] },
    uPool: { value: [20, 35] as [number, number] },
    uCurl: { value: 0 },
  };
  // Matt, as the album's flat colours: the lamp adds no white sheen over the henna.
  const material = new MeshLambertMaterial({
    map, bumpMap: bump, bumpScale: 0.25, emissiveMap: glow, emissive: 0xffffff, emissiveIntensity: 0, transparent: true, alphaTest: 0.02,
  });
  material.onBeforeCompile = (shader) => {
    Object.assign(shader.uniforms, uniforms);
    shader.vertexShader = shader.vertexShader
      .replace("#include <common>", "#include <common>\nuniform float uCurl;\nvarying vec2 vField;")
      // Her fingers bend about their roots toward the player (an arc: the more, the further from the root), the thumb not.
      .replace("#include <beginnormal_vertex>", `#include <beginnormal_vertex>
        float curlBend = 0.0;
        float curlFrom = position.y + ${KNUCKLE_Y.toFixed(1)};
        float curlK = uCurl * (1.0 - smoothstep(222.0, 238.0, position.x));
        if (abs(curlK) > 0.000001 && curlFrom > 0.0) {
          curlBend = curlK * curlFrom;
          objectNormal = vec3(objectNormal.x, objectNormal.y * cos(curlBend) - objectNormal.z * sin(curlBend), objectNormal.y * sin(curlBend) + objectNormal.z * cos(curlBend));
        }`)
      .replace("#include <begin_vertex>", `#include <begin_vertex>
        vField = vec2(position.x, -position.y);
        if (curlBend != 0.0) {
          transformed.y = -${KNUCKLE_Y.toFixed(1)} + sin(curlBend) / curlK - transformed.z * sin(curlBend);
          transformed.z = transformed.z * cos(curlBend) + (1.0 - cos(curlBend)) / curlK;
        }`);
    shader.fragmentShader = shader.fragmentShader
      .replace("#include <common>", "#include <common>\nuniform vec2 uLamp;\nuniform vec2 uPool;\nuniform sampler2D uLetters;\nvarying vec2 vField;\nfloat bumpKeep = 1.0;")
      // The henna's relief stays under the letters' patches of skin (in the dark no patch shows), but flat where they show.
      .replace("#include <bumpmap_pars_fragment>", ShaderChunk.bumpmap_pars_fragment.replace("return vec2( dBx, dBy );", "return vec2( dBx, dBy ) * bumpKeep;"))
      // The letters over the henna, only in the lamp's pool (the writing).
      .replace("#include <map_fragment>", `#include <map_fragment>
        float pool = 1.0 - smoothstep(uPool.x, uPool.y, distance(vField, uLamp));
        vec4 letter = texture2D(uLetters, vMapUv);
        diffuseColor.rgb = mix(diffuseColor.rgb, letter.rgb, letter.a * pool);
        bumpKeep = 1.0 - letter.a * pool;`)
      // The writing's glint only where the lamp lights it.
      .replace("#include <emissivemap_fragment>", `#include <emissivemap_fragment>
        totalEmissiveRadiance *= pool;`);
  };
  const palm = new Mesh(geometry, material);
  scene.add(palm);

  const ambient = new AmbientLight(0xffffff, NIGHT.ambient);
  const moon = new DirectionalLight(0xffffff, NIGHT.moon);
  moon.position.set(-260, 160, 150);
  const lamp = new SpotLight(0xffffff, LAMP_LIGHT, 0, Math.PI / 8, 0.43, 0);
  scene.add(ambient, moon, lamp, lamp.target);

  return {
    render({ x, y, r, lamp: on, glint, curl }) {
      // The pool: full within r, fading out to 1.75 times it (the stylesheet's), from a lamp that leans in.
      const reach = Math.max(1, r * 1.75);
      // It leans in from the upper right by a little (never more, however wide the pool opens: the find lights the whole palm evenly).
      const lean = Math.min(reach, 60);
      // The wider the pool, the higher the lamp: the find lights the whole palm evenly, fingertips and all.
      const height = Math.max(LAMP_HEIGHT, reach * 1.3);
      lamp.position.set(x + lean * LAMP_LEAN.x, -y + lean * LAMP_LEAN.y, height);
      lamp.target.position.set(x, -y, 0);
      lamp.angle = Math.min(Math.PI / 2 - 0.01, Math.atan(reach / height));
      lamp.penumbra = 1 - 1 / 1.75;
      lamp.intensity = LAMP_LIGHT * on;
      material.emissiveIntensity = glint * on;
      uniforms.uLamp.value = [x, y];
      uniforms.uPool.value = [r, reach];
      uniforms.uCurl.value = CURL_MAX * curl;
      renderer.render(scene, camera);
    },
    resize(width, height) {
      if (width > 0 && height > 0) renderer.setSize(width, height, false);
    },
    dispose() {
      geometry.dispose();
      material.dispose();
      map.dispose();
      bump.dispose();
      glow.dispose();
      letters.dispose();
      renderer.dispose();
      renderer.forceContextLoss();
    },
  };
}
