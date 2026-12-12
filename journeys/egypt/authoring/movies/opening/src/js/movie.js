/* Dreamscape Egypt opening: "up the Nile, one day of the sun" (15 s, 720x1280).
   Everything is drawn on one canvas from the time t alone: no timers, no CSS animation, no random numbers.
   window.renderAt(t) draws the moment t (seconds). render.mjs steps it at 30 fps and captures each frame.

   Story of the 15 seconds (bars of "Desert City", 86 BPM; one bar = 8 eighth notes = 2.79 s):
     bar 1  night: the lights of the Nile and its delta in three dimensions, from formulas (drawDive); the camera
            falls down the valley into Cairo's light, and the frame goes white on the bar line
     bar 2  morning at Giza: prints of the pyramids and the Sphinx land on frosted glass beside the Cairo mark
            then the Sphinx comes forward and one line of the Dream Stele is told (as the stele's claim)
     bar 3  noon in Cairo: the Nile from Cairo Tower, the court of Ibn Tulun; then the white line runs up the Nile
     bar 4  Luxor: sunset over the west bank, Luxor Temple at night, the morning at Deir el-Bahari
     bar 5  the line turns back north (the way home), the camera draws back to the whole river, the title lands
   Colours (2026-11-29, the user): the lights are gold and amber with turquoise and lapis accents (COL); the glass,
   the type and the prints stay white and grey, as in the game (docs/14). */
(function () {
  "use strict";

  /* ---------- frame and time grid ---------- */
  const W = 720, H = 1280, FPS = 30, FRAMES = 450, DUR = FRAMES / FPS;
  const EIGHTH = 60 / 86 / 2, T0 = 0.03;                 // the first bar line of the cut is at 0.03 s
  const at = n => Math.round((T0 + n * EIGHTH) * FPS) / FPS;   // the n-th eighth note, snapped to a frame

  /* ---------- easing ---------- */
  const clamp = (v, a = 0, b = 1) => Math.max(a, Math.min(b, v));
  const lerp = (a, b, u) => a + (b - a) * u;
  const span = (t, a, b) => clamp((t - a) / (b - a));
  const ioCubic = u => u < 0.5 ? 4 * u * u * u : 1 - Math.pow(-2 * u + 2, 3) / 2;
  const ioSine = u => 0.5 - 0.5 * Math.cos(Math.PI * u);
  const outCubic = u => 1 - Math.pow(1 - u, 3);
  const outBack = u => { const c1 = 1.4, c3 = c1 + 1; return 1 + c3 * Math.pow(u - 1, 3) + c1 * Math.pow(u - 1, 2); };

  /* ---------- schedule (seconds, on the eighth-note grid) ---------- */
  const S = {
    fadeIn: [0, 0.4],
    dive: at(8),                                             // the fall through the lights ends on the second bar line, in a flash
    flash: [at(6.4), at(8), at(8) + 0.6],                    // white rises, peaks, clears
    dream: { focus: at(10), line1: at(10.5), line2: at(12.5), out: at(15.5) },
    travel: [at(19), at(24)],                                // the line runs up the Nile, Cairo to Luxor
    home: [at(29), at(32)],                                  // the line turns back north while the camera draws back
    title: [at(30.5), at(32)],
  };

  /* ---------- photographs (src/photos; prepare_photos.py makes them). A missing file is drawn as a grey card ---------- */
  const PHOTOS = {
    giza:      { file: "photos/giza_pyramids.jpg",       aspect: 3 / 2 },
    sphinx:    { file: "photos/giza_sphinx.jpg",         aspect: 3 / 2 },
    nile:      { file: "photos/cairo_nile.jpg",          aspect: 4 / 3 },
    tulun:     { file: "photos/cairo_ibn_tulun.jpg",     aspect: 3 / 2 },
    sunset:    { file: "photos/luxor_west_bank_sunset.jpg", aspect: 4 / 3 },
    temple:    { file: "photos/luxor_temple_night.jpg",  aspect: 3 / 2 },
    deir:      { file: "photos/luxor_hatshepsut.jpg",    aspect: 3 / 2 },
  };

  /* the frosted background follows the hour: [time it is fully in, photo] (each crossfade takes 0.5 s) */
  const BACKDROP = [[at(8), "giza"], [at(16.5), "nile"], [at(21.5), "sunset"], [at(25.5), "temple"], [at(27), "deir"]];
  const BACKDROP_FADE = 0.5;

  /* ---------- map: equirectangular at 28 N, north up. World units = pixels of the last frame (138 px per degree) ---------- */
  const PX = 138, COS = Math.cos(28 * Math.PI / 180), LON0 = 31.9, LAT0 = 30.044;
  const proj = (lat, lon) => [(lon - LON0) * COS * PX, (LAT0 - lat) * PX];
  /* The Nile from Cairo to Luxor, drawn through towns that stand on its banks (an approximation; README.md) */
  const NILE = [
    [30.044, 31.229], [29.95, 31.25], [29.85, 31.31], [29.62, 31.27], [29.35, 31.21], [29.08, 31.11], [28.83, 30.95],
    [28.65, 30.86], [28.40, 30.80], [28.10, 30.76], [27.73, 30.85], [27.45, 30.92], [27.18, 31.19], [26.97, 31.42],
    [26.77, 31.50], [26.56, 31.70], [26.34, 31.90], [26.18, 32.05], [26.05, 32.24], [26.12, 32.48], [26.16, 32.72],
    [25.97, 32.79], [25.86, 32.73], [25.70, 32.64],
  ].map(([la, lo]) => proj(la, lo));
  const SEG = []; let LEN = 0;
  for (let i = 1; i < NILE.length; i++) { const l = Math.hypot(NILE[i][0] - NILE[i - 1][0], NILE[i][1] - NILE[i - 1][1]); SEG.push(l); LEN += l; }
  const pointAt = p => {                                   // the point a share p of the way along the river
    let d = clamp(p) * LEN;
    for (let i = 0; i < SEG.length; i++) { if (d <= SEG[i] || i === SEG.length - 1) { const u = SEG[i] ? clamp(d / SEG[i]) : 0; return [lerp(NILE[i][0], NILE[i + 1][0], u), lerp(NILE[i][1], NILE[i + 1][1], u)]; } d -= SEG[i]; }
    return NILE[NILE.length - 1];
  };
  const CITY = {
    cairo: { ja: "カイロ・ギザ", en: "CAIRO", w: proj(30.044, 31.236), side: 1 },
    luxor: { ja: "ルクソール", en: "LUXOR", w: proj(25.687, 32.639), side: -1 },
  };

  /* ---------- prints: [photo, caption, centre x, centre y, width, tilt (deg), lands at, leaves at, focus] ---------- */
  const PRINTS = [
    { id: "giza",   cap: "ギザ",                     x: 410, y: 560,  w: 500, rot: -3, in: at(8),    out: at(15.5) },
    { id: "sphinx", cap: "大スフィンクス",             x: 450, y: 850,  w: 420, rot: 4,  in: at(9),    out: at(15.5),
      focus: { at: S.dream.focus, x: 360, y: 620, s: 1.3, rot: -1.5 } },
    { id: "nile",   cap: "ナイルとカイロ",             x: 420, y: 600,  w: 500, rot: 2,  in: at(16.5), out: at(19.5) },
    { id: "tulun",  cap: "イブン・トゥールーン・モスク", x: 380, y: 900,  w: 440, rot: -4, in: at(17.5), out: at(19.5) },
    { id: "sunset", cap: "ナイル西岸の夕日",           x: 330, y: 560,  w: 470, rot: -2, in: at(24),   out: at(29) },
    { id: "temple", cap: "ルクソール神殿",             x: 440, y: 800,  w: 430, rot: 3,  in: at(25.5), out: at(29) },
    { id: "deir",   cap: "ハトシェプスト女王葬祭殿",   x: 330, y: 1020, w: 430, rot: -3, in: at(27),   out: at(29) },
  ];
  const LAND = 0.42, LEAVE = 0.4;
  function printPose(P, t) {
    if (t < P.in) return null;
    const ua = span(t, P.in, P.in + LAND), e = outBack(ua);
    let x = P.x, y = P.y + (1 - outCubic(ua)) * -40, s = lerp(1.14, 1, e), rot = P.rot + (1 - e) * 5, alpha = outCubic(clamp(ua * 1.6)), lift = 1 - outCubic(ua);
    let dim = 0;
    if (P.focus) {
      const f = ioCubic(span(t, P.focus.at, P.focus.at + 0.6));
      x = lerp(x, P.focus.x, f); y = lerp(y, P.focus.y, f); s *= lerp(1, P.focus.s, f); rot = lerp(rot, P.focus.rot, f); lift += 0.5 * Math.sin(Math.PI * f);
    } else {
      const other = PRINTS.find(q => q.focus && q.in <= P.in + 2 && q.out === P.out);   // a print that steps back while its neighbour is told about
      if (other) { const f = ioCubic(span(t, other.focus.at, other.focus.at + 0.6)); dim = 0.55 * f; x -= 60 * f; y -= 90 * f; s *= lerp(1, 0.9, f); }
    }
    if (t > P.out) {                                      // leaving: drawn up and away as the camera moves on
      const u = ioCubic(span(t, P.out, P.out + LEAVE));
      if (u >= 1) return null;
      y -= 420 * u; alpha *= 1 - u; rot += 3 * u;
    }
    return { x, y, s, rot, alpha, lift, dim };
  }

  /* ---------- drawing helpers ---------- */
  const canvas = document.getElementById("stage"), ctx = canvas.getContext("2d");
  const FONT_SANS = '"Noto Sans JP"', FONT_HAND = '"Klee One"';
  const GREY_CARD = "#7d7d7d", GREY_BACK = "#3a3a3a";      // placeholders before a photo arrives (docs/14: grey)
  const mk = (w, h) => { const c = document.createElement("canvas"); c.width = w; c.height = h; return c; };
  const cover = (iw, ih, w, h) => { const k = Math.max(w / iw, h / ih); return { k, x: (w - iw * k) / 2, y: (h - ih * k) / 2 }; };

  const IMG = {}, BLUR = {}, CARD = {};
  function loadImage(src) { return new Promise(res => { const im = new Image(); im.onload = () => res(im); im.onerror = () => res(null); im.src = src; }); }

  /* the frosted backdrop of a photo: blurred at quarter size, a little larger than the frame so it can drift */
  function makeBackdrop(id) {
    const c = mk(W / 4, H / 4), g = c.getContext("2d"), im = IMG[id];
    if (!im) { g.fillStyle = GREY_BACK; g.fillRect(0, 0, c.width, c.height); return c; }
    const f = cover(im.naturalWidth, im.naturalHeight, c.width * 1.1, c.height * 1.1);
    g.filter = "blur(7px) saturate(1.05)";
    g.drawImage(im, f.x - c.width * 0.05, f.y - c.height * 0.05, im.naturalWidth * f.k, im.naturalHeight * f.k);
    return c;
  }

  /* a print: the photo on white with a square-cornered border and a handwritten caption below (drawn at 2x) */
  const BORDER = 14, CAP_H = 54, Q = 2;
  function makeCard(P) {
    const ph = PHOTOS[P.id], im = IMG[P.id], pw = P.w - 2 * BORDER, phh = Math.round(pw / ph.aspect);
    const h = BORDER + phh + CAP_H, c = mk(P.w * Q, h * Q), g = c.getContext("2d");
    g.scale(Q, Q);
    g.fillStyle = "#ffffff"; g.fillRect(0, 0, P.w, h);
    if (im) {
      const f = cover(im.naturalWidth, im.naturalHeight, pw, phh);
      g.save(); g.beginPath(); g.rect(BORDER, BORDER, pw, phh); g.clip();
      g.drawImage(im, BORDER + f.x, BORDER + f.y, im.naturalWidth * f.k, im.naturalHeight * f.k); g.restore();
    } else { g.fillStyle = GREY_CARD; g.fillRect(BORDER, BORDER, pw, phh); }
    g.strokeStyle = "rgba(0,0,0,0.18)"; g.lineWidth = 0.6; g.strokeRect(BORDER, BORDER, pw, phh);
    g.fillStyle = "#3c3c3c"; g.font = `600 25px ${FONT_HAND}`; g.textBaseline = "middle"; g.textAlign = "left";
    g.fillText(P.cap, BORDER + 6, BORDER + phh + CAP_H / 2 + 1);
    return { c, w: P.w, h };
  }

  function drawBackdrop(t) {
    let cur = null, prev = null;
    for (const [tt, id] of BACKDROP) if (t >= tt - BACKDROP_FADE) { prev = cur; cur = { id, u: clamp((t - (tt - BACKDROP_FADE)) / BACKDROP_FADE) }; }
    if (!cur) return;
    const drift = -36 * ioCubic(span(t, S.travel[0], S.travel[1]));   // the glass slides a little while the line runs south
    const put = (id, a) => { ctx.globalAlpha = a; ctx.drawImage(BLUR[id], -W * 0.05, -H * 0.05 + drift + 18, W * 1.1, H * 1.1); };
    if (prev && cur.u < 1) put(prev.id, 1);
    put(cur.id, prev ? ioSine(cur.u) : ioSine(cur.u));
    ctx.globalAlpha = 1;
    ctx.fillStyle = "rgba(8,10,18,0.58)"; ctx.fillRect(0, 0, W, H);             // smoked glass, dark enough for the lights
    const v = ctx.createRadialGradient(W / 2, H * 0.46, H * 0.3, W / 2, H * 0.46, H * 0.78);
    v.addColorStop(0, "rgba(0,0,0,0)"); v.addColorStop(1, "rgba(0,0,0,0.45)");
    ctx.fillStyle = v; ctx.fillRect(0, 0, W, H);
  }

  /* ---------- the Nile at night, from formulas (no photograph) ----------
     Each light is a point in the map's own world space, so the lights sit exactly under the map that follows them.
     Where people live along the Nile is where the lights are: a narrow band along the valley (denser at the towns
     the line is drawn through), the fan of the delta between its two branches, Cairo at the fan's apex, the Faiyum
     beside the valley, the coast and the canal. Positions come from one seeded generator (mulberry32), so every
     render draws the same lights. Each light takes one of the colours of COL (below). */
  const LIGHTS = (() => {
    let seed = 0x9E3779B9;
    const rnd = () => { seed = (seed + 0x6D2B79F5) | 0; let x = Math.imul(seed ^ (seed >>> 15), 1 | seed); x = (x + Math.imul(x ^ (x >>> 7), 61 | x)) ^ x; return ((x ^ (x >>> 14)) >>> 0) / 4294967296; };
    const gauss = () => Math.sqrt(-2 * Math.log(1 - rnd())) * Math.cos(2 * Math.PI * rnd());
    const out = [];
    const add = (x, y, b) => out.push({ x, y, b: b * (0.35 + 0.65 * rnd() * rnd()), ph: rnd() * 6.283, f: 1.5 + 3 * rnd() });
    const blob = (lat, lon, sigmaKm, n, b) => { const [cx, cy] = proj(lat, lon), sg = sigmaKm / 111 * PX; for (let i = 0; i < n; i++) add(cx + gauss() * sg, cy + gauss() * sg, b); };
    const band = (pts, widthKm, perKm, b, towns) => {         // lights scattered across a band along a line of [lat, lon]
      const w = pts.map(([la, lo]) => proj(la, lo)), sg = widthKm / 111 * PX;
      for (let i = 1; i < w.length; i++) {
        const dx = w[i][0] - w[i - 1][0], dy = w[i][1] - w[i - 1][1], len = Math.hypot(dx, dy), n = Math.round(len / PX * 111 * perKm);
        for (let k = 0; k < n; k++) { const u = rnd(), o = gauss() * sg; add(w[i - 1][0] + dx * u - dy / len * o, w[i - 1][1] + dy * u + dx / len * o, b); }
        if (towns) blob(pts[i][0], pts[i][1], 3.2, 60, 1);      // a town at each bend
      }
    };
    const VALLEY = [[30.044, 31.229], [29.95, 31.25], [29.85, 31.31], [29.62, 31.27], [29.35, 31.21], [29.08, 31.11], [28.83, 30.95],
      [28.65, 30.86], [28.40, 30.80], [28.10, 30.76], [27.73, 30.85], [27.45, 30.92], [27.18, 31.19], [26.97, 31.42],
      [26.77, 31.50], [26.56, 31.70], [26.34, 31.90], [26.18, 32.05], [26.05, 32.24], [26.12, 32.48], [26.16, 32.72],
      [25.97, 32.79], [25.86, 32.73], [25.70, 32.64], [25.29, 32.55], [24.98, 32.87], [24.47, 32.95], [24.09, 32.90]];
    band(VALLEY, 4.2, 9, 0.7, true);
    // the delta: a fan from Cairo to the coast, between Alexandria and Port Said, denser along the Rosetta and Damietta branches
    const apex = [30.10, 31.24], coast = u => [31.18 + 0.38 * Math.sin(Math.PI * u), lerp(29.95, 32.25, u)];
    for (let i = 0; i < 5200; i++) {
      const u = rnd(), v = Math.sqrt(rnd()), e = coast(u), la = lerp(apex[0], e[0], v), lo = lerp(apex[1], e[1], v);
      const [x, y] = proj(la + gauss() * 0.012, lo + gauss() * 0.012); add(x, y, 0.7);
    }
    band([[30.10, 31.24], [30.47, 30.93], [30.80, 30.82], [31.04, 30.47], [31.40, 30.42]], 3.5, 4.4, 0.8, true);   // Rosetta branch
    band([[30.10, 31.24], [30.46, 31.18], [30.72, 31.26], [31.04, 31.38], [31.42, 31.81]], 3.5, 4.4, 0.8, true);   // Damietta branch
    for (let i = 0; i < 520; i++) { const u = rnd(), e = coast(u), [x, y] = proj(e[0] + gauss() * 0.015, e[1]); add(x, y, 0.55); }   // the coast
    blob(31.20, 29.92, 7, 300, 1); blob(31.26, 32.30, 4, 110, 0.9);                                 // Alexandria, Port Said
    blob(31.04, 31.38, 4, 100, 0.9); blob(30.79, 31.00, 5, 150, 0.9); blob(30.59, 31.50, 4, 100, 0.9);   // Mansoura, Tanta, Zagazig
    band([[31.26, 32.30], [30.60, 32.27], [29.97, 32.55]], 1.6, 1.6, 0.6, true);                    // the canal: Port Said, Ismailia, Suez
    blob(29.31, 30.84, 14, 900, 0.6); blob(29.31, 30.84, 3.5, 120, 1);                               // the Faiyum
    blob(30.044, 31.236, 14, 2600, 0.9); blob(30.044, 31.236, 5, 900, 1);                             // Cairo, the brightest point
    return out;
  })();
  /* The lights have colour (2026-11-29, the user: "not black and white"): the gold and amber of a city at night,
     white where they burn hottest, and the turquoise and lapis blue of Egyptian faience as the accents. */
  const COL = { gold: [255, 196, 96], amber: [255, 138, 48], hot: [255, 240, 205], turq: [64, 224, 208], lapis: [88, 132, 255] };
  const rgba = (c, a) => `rgba(${c[0]},${c[1]},${c[2]},${a})`;
  const SPR = {};                                          // one soft point of light in each colour
  for (const [k, c] of Object.entries(COL)) {
    const cv = mk(32, 32), g = cv.getContext("2d"), r = g.createRadialGradient(16, 16, 0, 16, 16, 16);
    r.addColorStop(0, "rgba(255,255,255,1)"); r.addColorStop(0.16, rgba(c, 0.85)); r.addColorStop(0.5, rgba(c, 0.2)); r.addColorStop(1, rgba(c, 0));
    g.fillStyle = r; g.fillRect(0, 0, 32, 32); SPR[k] = cv;
  }
  const DOT = SPR.gold;
  LIGHTS.forEach((L, i) => { const h = Math.sin(i * 12.9898) * 43758.5453, v = h - Math.floor(h); L.s = SPR[v < 0.5 ? "gold" : v < 0.8 ? "amber" : v < 0.9 ? "hot" : "turq"]; });

  /* ---------- the dive: the same lights in three dimensions ----------
     World x east, y south, z up (map pixels). Above the ground lights float motes of light, thicker over the towns,
     and over Cairo a fountain of them. The camera starts high over Upper Egypt looking north down the valley to the
     delta, and falls along the river into Cairo's light; the frame goes white on the bar line and clears on the map. */
  const MOTES = (() => {
    let seed = 0x51ED270B;
    const rnd = () => { seed = (seed + 0x6D2B79F5) | 0; let x = Math.imul(seed ^ (seed >>> 15), 1 | seed); x = (x + Math.imul(x ^ (x >>> 7), 61 | x)) ^ x; return ((x ^ (x >>> 14)) >>> 0) / 4294967296; };
    const gauss = () => Math.sqrt(-2 * Math.log(1 - rnd())) * Math.cos(2 * Math.PI * rnd());
    const out = [];
    for (const L of LIGHTS) if (rnd() < 0.3) out.push({ x: L.x + gauss() * 1.5, y: L.y + gauss() * 1.5, z: -Math.log(1 - rnd()) * (4 + 16 * L.b), b: 0.5 * L.b + 0.2, r: 0.5 + rnd(), ph: rnd() * 6.283, s: SPR[rnd() < 0.62 ? "gold" : rnd() < 0.7 ? "turq" : "lapis"] });
    const C = CITY.cairo.w;
    for (let i = 0; i < 1900; i++) { const z = -Math.log(1 - rnd()) * 42, w = 4 + z * 0.16; out.push({ x: C[0] + gauss() * w, y: C[1] + gauss() * w, z, b: 0.9, r: 0.6 + rnd(), ph: rnd() * 6.283, s: SPR[rnd() < 0.55 ? "gold" : rnd() < 0.5 ? "hot" : rnd() < 0.6 ? "turq" : "amber"] }); }
    const X = CITY.luxor.w;                                  // and a smaller one over Luxor
    for (let i = 0; i < 800; i++) { const z = -Math.log(1 - rnd()) * 30, w = 3 + z * 0.14; out.push({ x: X[0] + gauss() * w, y: X[1] + gauss() * w, z, b: 0.85, r: 0.6 + rnd(), ph: rnd() * 6.283, s: SPR[rnd() < 0.55 ? "gold" : rnd() < 0.5 ? "hot" : rnd() < 0.6 ? "turq" : "amber"] }); }
    return out;
  })();
  const STARS = (() => {
    let seed = 0x1234ABCD; const rnd = () => { seed = (Math.imul(seed, 1664525) + 1013904223) | 0; return (seed >>> 0) / 4294967296; };
    return Array.from({ length: 420 }, () => { const az = rnd() * 6.283, el = Math.asin(rnd() * 0.9 + 0.02); return { d: [Math.cos(el) * Math.cos(az), Math.cos(el) * Math.sin(az), Math.sin(el)], b: 0.25 + 0.75 * rnd() * rnd(), ph: rnd() * 6.283 }; });
  })();
  const FOCAL = 900;
  function look(eye, tgt, roll) {                          // a camera at eye looking at tgt, banked by roll (rad)
    let f = [tgt[0] - eye[0], tgt[1] - eye[1], tgt[2] - eye[2]]; const fl = Math.hypot(f[0], f[1], f[2]); f = f.map(v => v / fl);
    let r = [-f[1], f[0], 0]; const rl = Math.hypot(r[0], r[1]); r = r.map(v => v / rl);       // up x forward, up = +z
    const up0 = [f[1] * r[2] - f[2] * r[1], f[2] * r[0] - f[0] * r[2], f[0] * r[1] - f[1] * r[0]];
    const cr = Math.cos(roll), sr = Math.sin(roll);
    return { eye, f, r: r.map((v, i) => v * cr + up0[i] * sr), up: up0.map((v, i) => v * cr - r[i] * sr) };
  }
  /* The whole movie is seen through this one camera.
     dive    high over Upper Egypt, falling north along the river into Cairo's light
     hover   over Cairo, looking south (upstream): the delta's lights pass under the prints
     travel  low and fast up the valley behind the head of the line, to Luxor
     hover   over Luxor
     home    a climbing turn through the west, and the flight back north: it ends south of Cairo, looking over
             the city to the fan of the delta, where the title lands */
  function cam3(t) {
    const C = CITY.cairo.w, X = CITY.luxor.w;
    if (t < S.dive) {
      const u = span(t, 0, S.dive), e = 0.38 * u + 0.62 * Math.pow(u, 2.3);   // slow and high at first, then the plunge
      return look([lerp(C[0] + 70, C[0] + 2, e) + 12 * Math.sin(u * 3.1), lerp(C[1] + 470, C[1] + 22, e), lerp(250, 8, e)],
        [C[0] - 12 * (1 - e), C[1] - 46 + 130 * (1 - e) * (1 - e), 30 * e], 0.10 * Math.sin(u * 2.4) * (1 - u));
    }
    // where the eye hovers and what it looks at, from the city: over Cairo from the north, high; over Luxor from the
    // north-west and lower, so that the temple shows its front and its side above the prints
    const VC = { e: [18, -170, 105], g: [4, -88] }, VX = { e: [-100, -125, 58], g: [-54, -73] };
    const hover = (F, k, V) => ({ eye: [F[0] + V.e[0], F[1] + V.e[1] + 6 * k, V.e[2] - 1.2 * k], tgt: [F[0] + V.g[0], F[1] + V.g[1] + 6 * k, 0] });
    if (t < S.travel[0]) { const h = hover(C, t - S.dive, VC); return look(h.eye, h.tgt, 0.02 * Math.sin(t * 0.9)); }
    if (t < S.travel[1]) {
      const u = span(t, S.travel[0], S.travel[1]), e = ioCubic(u), dip = Math.pow(Math.sin(Math.PI * u), 0.8);
      const F = pointAt(e), A = pointAt(Math.min(1, e + 0.1)), a = hover(F, (S.travel[0] - S.dive) * (1 - u), VC), b = hover(F, 0, VX);
      const eye = [lerp(a.eye[0], b.eye[0], e) * (1 - dip) + F[0] * dip, lerp(a.eye[1], b.eye[1], e) + 50 * dip, lerp(a.eye[2], b.eye[2], e) * (1 - dip) + 43 * dip];
      const tgt = [lerp(lerp(a.tgt[0], b.tgt[0], e), A[0], dip), lerp(lerp(a.tgt[1], b.tgt[1], e), A[1] + 40, dip), 0];
      return look(eye, tgt, 0.12 * Math.sin(2 * Math.PI * u) * dip);
    }
    const h = hover(X, t - S.travel[1], VX);
    if (t < S.home[0]) return look(h.eye, h.tgt, 0.02 * Math.sin(t * 0.9));
    const u = span(t, S.home[0], S.home[1]), e = ioCubic(u), turn = ioSine(span(u, 0, 0.62)), k = Math.max(0, t - S.home[1]);
    const h0 = hover(X, S.home[0] - S.travel[1], VX), end = [C[0] + 10, C[1] + 235 - 5 * k, 98 - 1.2 * k];
    const eye = [lerp(h0.eye[0], end[0], e) - 60 * Math.sin(Math.PI * e), lerp(h0.eye[1], end[1], e), lerp(h0.eye[2], end[2], e) + 150 * Math.sin(Math.PI * e)];
    const a0 = Math.atan2(VX.g[0] - VX.e[0], VX.g[1] - VX.e[1]), a = lerp(a0, -Math.PI, turn), d = lerp(Math.hypot(VX.g[0] - VX.e[0], VX.g[1] - VX.e[1]), 275, turn);
    return look(eye, [eye[0] + Math.sin(a) * d - 10 * turn, eye[1] + Math.cos(a) * d, 0], -0.3 * Math.sin(Math.PI * turn));
  }
  const proj3 = (c, x, y, z) => {
    const dx = x - c.eye[0], dy = y - c.eye[1], dz = z - c.eye[2], depth = dx * c.f[0] + dy * c.f[1] + dz * c.f[2];
    if (depth < 1.2) return null;
    const k = FOCAL / depth;
    return [W / 2 + (dx * c.r[0] + dy * c.r[1] + dz * c.r[2]) * k, H * 0.46 - (dx * c.up[0] + dy * c.up[1] + dz * c.up[2]) * k, k];
  };
  /* a line through points on the ground, cut where it passes behind the camera */
  function line3(c, pts, z) {
    const cs = pts.map(([x, y]) => { const dx = x - c.eye[0], dy = y - c.eye[1], dz = z - c.eye[2]; return [dx * c.r[0] + dy * c.r[1] + dz * c.r[2], dx * c.up[0] + dy * c.up[1] + dz * c.up[2], dx * c.f[0] + dy * c.f[1] + dz * c.f[2]]; });
    const NEAR = 3, sc = q => [W / 2 + q[0] * FOCAL / q[2], H * 0.46 - q[1] * FOCAL / q[2]];
    ctx.beginPath();
    for (let i = 1; i < cs.length; i++) {
      let a = cs[i - 1], b = cs[i]; if (a[2] < NEAR && b[2] < NEAR) continue;
      if (a[2] < NEAR) { const u = (NEAR - a[2]) / (b[2] - a[2]); a = a.map((v, j) => v + (b[j] - v) * u); }
      if (b[2] < NEAR) { const u = (NEAR - b[2]) / (a[2] - b[2]); b = b.map((v, j) => v + (a[j] - v) * u); }
      const A = sc(a), B = sc(b); ctx.moveTo(A[0], A[1]); ctx.lineTo(B[0], B[1]);
    }
    ctx.stroke();
  }
  /* ---------- the great buildings, as simple solids of light ----------
     Far larger than life, so that they read from the air: the three pyramids of Giza west of Cairo (in their real
     order along the diagonal, the Great Pyramid to the north-east), and at Luxor a temple (below). Each is a frustum (a pyramid is one whose top has no size). Faces are filled dark gold,
     brighter where they face the light, and their edges glow. */
  const SOLIDS = (() => {
    const frustum = (cx, cy, ax, ay, bx, by, z0, z1) => {
      const v = [[-1, -1], [1, -1], [1, 1], [-1, 1]].map(([i, j]) => [cx + i * ax, cy + j * ay, z0]).concat([[-1, -1], [1, -1], [1, 1], [-1, 1]].map(([i, j]) => [cx + i * bx, cy + j * by, z1]));
      const faces = [[0, 1, 5, 4], [1, 2, 6, 5], [2, 3, 7, 6], [3, 0, 4, 7]]; if (bx > 0.3) faces.push([4, 5, 6, 7]);
      return { v, faces, mid: [cx, cy, (z0 + z1) / 2], top: [cx, cy, z1] };
    };
    const C = CITY.cairo.w, X = CITY.luxor.w, out = [];
    out.push({ ...frustum(C[0] - 34, C[1] + 8, 17, 17, 0, 0, 0, 30), flare: 1 });       // Khufu
    out.push({ ...frustum(C[0] - 54, C[1] + 27, 16, 16, 0, 0, 0, 28), flare: 0.7 });    // Khafre
    out.push({ ...frustum(C[0] - 68, C[1] + 43, 8, 8, 0, 0, 0, 14), flare: 0.5 });      // Menkaure
    /* Luxor: a temple seen from the north, as the camera comes to it. From the front: an avenue of sphinxes, two
       obelisks and two seated colossi, the pylon (two battered towers with flared cornices and the gate between),
       a court with a processional colonnade under its architraves, and the sanctuary at the back. */
    const x0 = X[0] + 12, y0 = X[1] - 4, box = (cx, cy, ax, ay, z0, z1) => frustum(cx, cy, ax, ay, ax, ay, z0, z1);
    for (const sx of [-1, 1]) {
      out.push(frustum(x0 + sx * 11.8, y0, 9, 3.2, 7.6, 1.9, 0, 24), frustum(x0 + sx * 11.8, y0, 7.6, 1.9, 8.3, 2.6, 24, 25.6));   // a tower and its cornice
      out.push(frustum(x0 + sx * 5.2, y0 - 9, 1.25, 1.25, 0.8, 0.8, 0, 29), { ...frustum(x0 + sx * 5.2, y0 - 9, 0.8, 0.8, 0, 0, 29, 32.5), flare: 0.55 });   // an obelisk
      out.push(box(x0 + sx * 3.4, y0 - 5.2, 1.5, 1.7, 0, 6.5), box(x0 + sx * 3.4, y0 - 5.6, 0.85, 0.85, 6.5, 9.2));                 // a seated colossus
      for (let k = 0; k < 7; k++) out.push(box(x0 + sx * 3.2, y0 - 15 - k * 5, 1.0, 1.7, 0, 1.7));                                     // the sphinxes
      for (let k = 0; k < 6; k++) { const y = y0 + 7 + k * 5;                                                                          // the colonnade
        out.push(box(x0 + sx * 4.6, y, 0.85, 0.85, 0, 14), frustum(x0 + sx * 4.6, y, 0.85, 0.85, 1.45, 1.45, 14, 16));
        out.push(box(x0 + sx * 11, y, 0.7, 0.7, 0, 9.5), frustum(x0 + sx * 11, y, 0.7, 0.7, 1.15, 1.15, 9.5, 11)); }
      out.push(box(x0 + sx * 4.6, y0 + 19.5, 1.2, 14.2, 16, 17.6), box(x0 + sx * 11, y0 + 19.5, 1.0, 14.2, 11, 12.2));                 // the architraves
    }
    out.push(box(x0, y0, 2.8, 2.6, 0, 13), frustum(x0, y0, 2.8, 2.6, 3.4, 3.1, 13, 14.4));                                             // the gate and its cornice
    out.push(frustum(x0, y0 + 42, 9, 6.5, 8.4, 6, 0, 11), frustum(x0, y0 + 42, 8.4, 6, 9, 6.6, 11, 12.3));                             // the sanctuary
    return out;
  })();
  function drawSolids(c, t) {
    const cam = q => { const dx = q[0] - c.eye[0], dy = q[1] - c.eye[1], dz = q[2] - c.eye[2]; return [dx * c.r[0] + dy * c.r[1] + dz * c.r[2], dx * c.up[0] + dy * c.up[1] + dz * c.up[2], dx * c.f[0] + dy * c.f[1] + dz * c.f[2]]; };
    const NEAR = 2.5, sc = q => [W / 2 + q[0] * FOCAL / q[2], H * 0.46 - q[1] * FOCAL / q[2]];
    const list = [];
    for (const S3 of SOLIDS) {
      if (cam(S3.mid)[2] < -40) continue;
      for (const f of S3.faces) {
        const P = f.map(i => S3.v[i]), a = P[0], b = P[1], d = P[P.length - 1];
        let n = [(b[1] - a[1]) * (d[2] - a[2]) - (b[2] - a[2]) * (d[1] - a[1]), (b[2] - a[2]) * (d[0] - a[0]) - (b[0] - a[0]) * (d[2] - a[2]), (b[0] - a[0]) * (d[1] - a[1]) - (b[1] - a[1]) * (d[0] - a[0])];
        const nl = Math.hypot(...n) || 1; n = n.map(x => x / nl);
        const m = [0, 1, 2].map(k => P.reduce((sum, q) => sum + q[k], 0) / P.length);
        if (n[0] * (m[0] - S3.mid[0]) + n[1] * (m[1] - S3.mid[1]) + n[2] * (m[2] - S3.mid[2]) < 0) n = n.map(x => -x);   // outward
        if (n[0] * (c.eye[0] - m[0]) + n[1] * (c.eye[1] - m[1]) + n[2] * (c.eye[2] - m[2]) <= 0) continue;                // facing away
        let poly = P.map(cam); const clipped = [];                                                                           // cut at the near plane
        for (let i = 0; i < poly.length; i++) { const u = poly[i], w = poly[(i + 1) % poly.length];
          if (u[2] >= NEAR) clipped.push(u);
          if ((u[2] >= NEAR) !== (w[2] >= NEAR)) { const k = (NEAR - u[2]) / (w[2] - u[2]); clipped.push(u.map((x, j) => x + (w[j] - x) * k)); } }
        if (clipped.length < 3) continue;
        list.push({ depth: cam(m)[2], pts: clipped.map(sc), shade: (n[0] < 0 ? 1 : 0.34) * n[0] * n[0] + 0.7 * n[1] * n[1] + 0.52 * n[2] * n[2] });   // west faces bright, east faces dim, north and south between, tops a little darker
      }
    }
    list.sort((a, b) => b.depth - a.depth);
    ctx.save(); ctx.lineJoin = "round";
    for (const F of list) {
      ctx.beginPath(); F.pts.forEach(([x, y], i) => i ? ctx.lineTo(x, y) : ctx.moveTo(x, y)); ctx.closePath();
      const k = F.shade; ctx.globalCompositeOperation = "source-over";
      ctx.fillStyle = `rgba(${Math.round(30 + 215 * k)},${Math.round(18 + 150 * k)},${Math.round(8 + 60 * k)},0.94)`; ctx.fill();
      ctx.globalCompositeOperation = "lighter"; ctx.strokeStyle = rgba(COL.gold, 0.9); ctx.shadowColor = rgba(COL.amber, 1); ctx.shadowBlur = 12;
      ctx.lineWidth = clamp(FOCAL / F.depth * 0.22, 1, 3.5); ctx.stroke(); ctx.shadowBlur = 0;
    }
    ctx.globalCompositeOperation = "lighter";
    for (const S3 of SOLIDS) if (S3.flare) {                 // a star on each summit
      const q = proj3(c, S3.top[0], S3.top[1], S3.top[2]); if (!q) continue;
      const d = clamp(q[2] * 5, 5, 60) * S3.flare * (0.85 + 0.15 * Math.sin(t * 6 + S3.top[0]));
      ctx.globalAlpha = 0.95; ctx.drawImage(SPR.hot, q[0] - d, q[1] - d, 2 * d, 2 * d);
      ctx.globalAlpha = 0.5; ctx.drawImage(SPR.gold, q[0] - d * 3, q[1] - d * 0.35, d * 6, d * 0.7); ctx.drawImage(SPR.gold, q[0] - d * 0.3, q[1] - d * 2.4, d * 0.6, d * 4.8);
    }
    ctx.restore();
  }
  /* every light and mote through the camera c; gain dims them (under the prints they are a setting, not the subject) */
  function drawField(c, t, gain) {
    const put = (spr, x, y, z, b, size, tw) => {
      const p = proj3(c, x, y, z); if (!p) return;
      let d = size * p[2]; if (p[0] < -d || p[0] > W + d || p[1] < -d || p[1] > H + d) return;
      let a = b * tw * gain; if (d > 5) { a *= 5 / d; d = Math.min(d, 70); }                       // near lights go soft and wide, out of focus
      d = Math.max(d, 0.9); ctx.globalAlpha = Math.min(1, a); ctx.drawImage(spr, p[0] - d, p[1] - d, 2 * d, 2 * d);
    };
    for (const L of LIGHTS) put(L.s, L.x, L.y, 0, 0.3 + 0.7 * L.b, 0.9 + 1.2 * L.b, 0.8 + 0.2 * Math.sin(t * L.f + L.ph));
    for (const M of MOTES) put(M.s, M.x, M.y, M.z + 5 * t * M.r, M.b, 0.8 * M.r + 0.4, 0.65 + 0.35 * Math.sin(t * 4 * M.r + M.ph));
  }
  function drawDive(t) {
    const c = cam3(t), u = span(t, 0, S.dive);
    const sky = ctx.createLinearGradient(0, 0, 0, H);      // the night: lapis above, black below
    sky.addColorStop(0, "#07133a"); sky.addColorStop(0.45, "#040a20"); sky.addColorStop(1, "#010208");
    ctx.fillStyle = sky; ctx.fillRect(0, 0, W, H);
    ctx.save(); ctx.globalCompositeOperation = "lighter";
    for (const st of STARS) {                               // the sky comes into view as the camera levels out
      const depth = st.d[0] * c.f[0] + st.d[1] * c.f[1] + st.d[2] * c.f[2]; if (depth < 0.2) continue;
      const x = W / 2 + (st.d[0] * c.r[0] + st.d[1] * c.r[1] + st.d[2] * c.r[2]) * FOCAL / depth, y = H * 0.46 - (st.d[0] * c.up[0] + st.d[1] * c.up[1] + st.d[2] * c.up[2]) * FOCAL / depth;
      if (x < -4 || x > W + 4 || y < -4 || y > H + 4) continue;
      ctx.globalAlpha = st.b * (0.7 + 0.3 * Math.sin(t * 5 + st.ph)); const d = 1.2 + 1.6 * st.b; ctx.drawImage(st.b > 0.6 ? SPR.hot : SPR.lapis, x - d, y - d, 2 * d, 2 * d);
    }
    drawField(c, t, 1);
    drawSolids(c, t); ctx.globalCompositeOperation = "lighter";
    const g = proj3(c, CITY.cairo.w[0], CITY.cairo.w[1], 12);                                       // Cairo's glow grows as it nears
    if (g) { const gr = Math.min(1400, 60 * g[2]), halo = ctx.createRadialGradient(g[0], g[1], 0, g[0], g[1], gr);
      halo.addColorStop(0, rgba(COL.hot, 0.25 + 0.5 * u)); halo.addColorStop(0.35, rgba(COL.amber, 0.10 + 0.22 * u)); halo.addColorStop(1, rgba(COL.amber, 0));
      ctx.globalAlpha = 1; ctx.fillStyle = halo; ctx.fillRect(0, 0, W, H); }
    ctx.restore();
  }
  /* ---------- flourishes: rings, sparks, drifting motes, the flash ---------- */
  const hash = n => { const x = Math.sin(n * 127.1 + 311.7) * 43758.5453; return x - Math.floor(x); };
  function ring(x, y, t, t0, r1, width) {                 // a ring of light leaving a point
    const u = span(t, t0, t0 + 0.7); if (u <= 0 || u >= 1) return;
    ctx.save(); ctx.globalCompositeOperation = "lighter"; ctx.strokeStyle = rgba(COL.gold, 0.95 * (1 - u) * (1 - u)); ctx.lineWidth = width * (1 - 0.6 * u);
    ctx.shadowColor = rgba(COL.amber, 1); ctx.shadowBlur = 20; ctx.beginPath(); ctx.ellipse(x, y, r1 * outCubic(u), r1 * outCubic(u) * 0.42, 0, 0, 7); ctx.stroke(); ctx.restore();   // lying on the ground
  }
  function burst(x, y, t, t0, n, reach, seed) {           // sparks thrown from a point
    const u = span(t, t0, t0 + 0.75); if (u <= 0 || u >= 1) return;
    ctx.save(); ctx.globalCompositeOperation = "lighter";
    for (let i = 0; i < n; i++) {
      const ang = hash(seed + i) * 6.283, far = reach * (0.35 + 0.65 * hash(seed + i + 50)) * outCubic(u), d = 2 + 5 * hash(seed + i + 90) * (1 - u);
      ctx.globalAlpha = (1 - u) * (0.5 + 0.5 * hash(seed + i + 20));
      ctx.drawImage(i % 5 === 0 ? SPR.turq : i % 3 === 0 ? SPR.hot : SPR.gold, x + Math.cos(ang) * far - d, y + Math.sin(ang) * far + 40 * u * u - d, 2 * d, 2 * d);
    }
    ctx.restore();
  }
  function drawDrift(t) {                                  // slow motes of light across the whole frame, after the dive
    const a = span(t, S.dive, S.dive + 0.8); if (a <= 0) return;
    ctx.save(); ctx.globalCompositeOperation = "lighter";
    for (let i = 0; i < 44; i++) {
      const sp = 14 + 46 * hash(i + 7), x = hash(i) * W + 26 * Math.sin(t * 0.6 + i), y = ((hash(i + 3) * (H + 120) - t * sp) % (H + 120) + (H + 120)) % (H + 120) - 60, d = 3 + 22 * hash(i + 11) * hash(i + 13);
      ctx.globalAlpha = a * (0.07 + 0.2 * hash(i + 17)) * (0.6 + 0.4 * Math.sin(t * 1.7 + i)) * (d > 12 ? 0.55 : 1);
      ctx.drawImage(i % 4 === 0 ? SPR.turq : SPR.gold, x - d, y - d, 2 * d, 2 * d);
    }
    ctx.restore();
  }
  function drawWarp(t) {                                   // streaks of light while the line runs south
    const u = span(t, S.travel[0], S.travel[1]); if (u <= 0 || u >= 1) return;
    const a = Math.pow(Math.sin(Math.PI * u), 1.5);
    ctx.save(); ctx.globalCompositeOperation = "lighter";
    for (let i = 0; i < 60; i++) {
      const x = hash(i + 200) * W, sp = 1500 + 2400 * hash(i + 230), len = 90 + 260 * hash(i + 260), y = ((hash(i + 290) * (H + 600) - t * sp) % (H + 600) + (H + 600)) % (H + 600) - 300;
      const g = ctx.createLinearGradient(0, y, 0, y + len); const wc = i % 4 === 0 ? COL.turq : COL.gold; g.addColorStop(0, rgba(wc, 0.6 * a * hash(i + 320))); g.addColorStop(1, rgba(wc, 0));
      ctx.fillStyle = g; ctx.fillRect(x, y, 1.5 + 1.5 * hash(i + 350), len);
    }
    ctx.restore();
  }
  function drawFlash(t) {
    const up = Math.pow(span(t, S.flash[0], S.flash[1]), 2.4), a = t < S.flash[1] ? up : 1 - outCubic(span(t, S.flash[1], S.flash[2]));
    if (a > 0) { ctx.fillStyle = `rgba(255,${Math.round(238 + 17 * a)},${Math.round(190 + 65 * a)},${a})`; ctx.fillRect(0, 0, W, H); }   // gold, white at its peak
    const hit = (t0, k) => { const v = 1 - span(t, t0, t0 + 0.3); if (t >= t0 && v > 0) { ctx.fillStyle = rgba(COL.hot, k * v * v); ctx.fillRect(0, 0, W, H); } };
    hit(S.travel[1], 0.5); hit(S.title[1], 0.38);          // arriving at Luxor; the title landing
  }

  function pathTo(p) {                                     // the river from Cairo up to the share p
    const out = [NILE[0]]; let d = clamp(p) * LEN;
    for (let i = 0; i < SEG.length && d > 0; i++) { if (d >= SEG[i]) { out.push(NILE[i + 1]); d -= SEG[i]; } else { out.push(pointAt(p)); d = 0; } }
    return out;
  }
  /* what is drawn on the ground: a grid of latitude and longitude, the way travelled, the way home, the two cities */
  function drawRoute(t, c) {
    ctx.save(); ctx.lineCap = "round"; ctx.lineJoin = "round";
    ctx.globalCompositeOperation = "lighter"; ctx.lineWidth = 1; ctx.strokeStyle = rgba(COL.gold, 0.13);
    for (let lat = 32; lat >= 23; lat -= 0.5) { const y = proj(lat, LON0)[1]; line3(c, [[-520, y], [-260, y], [0, y], [260, y], [520, y]], 0); }
    for (let lon = 28; lon <= 36; lon += 0.5) { const x = proj(LAT0, lon)[0], pts = []; for (let lat = 32; lat >= 23; lat -= 0.5) pts.push([x, proj(lat, LON0)[1]]); line3(c, pts, 0); }
    ctx.globalCompositeOperation = "source-over";
    const p = ioCubic(span(t, S.travel[0], S.travel[1]));
    if (p > 0) {                                           // the way travelled: a line of gold light on the ground
      ctx.shadowColor = rgba(COL.amber, 1); ctx.shadowBlur = 22; ctx.strokeStyle = "#ffe6b0";
      const h = proj3(c, ...pointAt(p), 0); ctx.lineWidth = h ? clamp(h[2] * 0.9, 3, 9) : 4; line3(c, pathTo(p), 0.4); ctx.shadowBlur = 0;
      if (p < 1 && h) {                                    // its head: a comet with sparks behind it
        ctx.save(); ctx.globalCompositeOperation = "lighter"; const k = clamp(h[2] / 8, 0.6, 2.2);
        ctx.globalAlpha = 0.9; ctx.drawImage(DOT, h[0] - 60 * k, h[1] - 60 * k, 120 * k, 120 * k); ctx.globalAlpha = 1; ctx.drawImage(SPR.hot, h[0] - 20 * k, h[1] - 20 * k, 40 * k, 40 * k);
        for (let i = 0; i < 30; i++) { const b = pointAt(p - 0.003 - 0.04 * hash(i + 400)), q = proj3(c, b[0] + 5 * (hash(i + 430 + Math.floor(t * 30)) - 0.5), b[1], 1 + 6 * hash(i + 445)); if (!q) continue;
          const d = (2 + 4 * hash(i + 460)) * k; ctx.globalAlpha = 0.8 * hash(i + 490); ctx.drawImage(i % 4 ? DOT : SPR.turq, q[0] - d, q[1] - d, 2 * d, 2 * d); }
        ctx.restore();
      }
    }
    const q = ioCubic(span(t, S.home[0], S.home[1]));      // the way home: turquoise, from Luxor back to Cairo, ahead of the camera
    if (q > 0) {
      const back = pathTo(1).slice().reverse(), upto = Math.min(1, q * 1.25) * LEN, pts = [back[0]]; let acc = 0;
      for (let i = 1; i < back.length; i++) { const l = Math.hypot(back[i][0] - back[i - 1][0], back[i][1] - back[i - 1][1]); if (acc + l <= upto) { pts.push(back[i]); acc += l; } else { const u = (upto - acc) / l; pts.push([lerp(back[i - 1][0], back[i][0], u), lerp(back[i - 1][1], back[i][1], u)]); break; } }
      ctx.shadowColor = rgba(COL.turq, 1); ctx.shadowBlur = 16; ctx.strokeStyle = rgba(COL.turq, 0.95); ctx.lineWidth = 3; ctx.setLineDash([10, 9]); line3(c, pts.map(([x, y]) => [x - 2.2, y]), 0.8); ctx.setLineDash([]); ctx.shadowBlur = 0;
    }
    for (const key of ["cairo", "luxor"]) {
      const C = CITY[key], g = proj3(c, C.w[0], C.w[1], 0); if (!g || g[2] > 60) continue;
      const x = g[0], y = g[1], top = proj3(c, C.w[0], C.w[1], 150), reached = key === "cairo" ? 1 : clamp((p - 0.985) / 0.015);
      if (top && reached > 0) {                            // a pillar of light stands on the city
        ctx.save(); ctx.globalCompositeOperation = "lighter"; const lg = ctx.createLinearGradient(x, y, top[0], top[1]);
        lg.addColorStop(0, rgba(COL.hot, 0.85 * reached)); lg.addColorStop(0.3, rgba(COL.gold, 0.4 * reached)); lg.addColorStop(1, rgba(COL.gold, 0));
        ctx.strokeStyle = lg; ctx.shadowColor = rgba(COL.amber, 1); ctx.shadowBlur = 24; ctx.lineWidth = clamp(g[2] * 1.6, 3, 16); ctx.beginPath(); ctx.moveTo(x, y); ctx.lineTo(top[0], top[1]); ctx.stroke();
        const hr = clamp(g[2] * 16, 30, 260), halo = ctx.createRadialGradient(x, y, 0, x, y, hr); halo.addColorStop(0, rgba(COL.hot, 0.5 * reached)); halo.addColorStop(0.4, rgba(COL.amber, 0.16 * reached)); halo.addColorStop(1, rgba(COL.amber, 0));
        ctx.shadowBlur = 0; ctx.fillStyle = halo; ctx.fillRect(x - hr, y - hr, 2 * hr, 2 * hr); ctx.restore();
      }
      if (key === "luxor") { ring(x, y, t, S.travel[1], 190, 5); ring(x, y, t, S.travel[1] + 0.12, 330, 3); burst(x, y, t, S.travel[1], 34, 250, 600); }
      else { ring(x, y, t, S.dive + 0.05, 260, 5); ring(x, y, t, S.home[1], 300, 5); ring(x, y, t, S.home[1] + 0.14, 480, 3); burst(x, y, t, S.home[1], 36, 300, 700); }
      if (g[2] < 2.4 || x < 20 || x > W - 20 || y < -60 || y > H + 60) continue;   // the name only when the city is near and in the frame
      ctx.strokeStyle = rgba(COL.gold, 0.95); ctx.lineWidth = 2; ctx.beginPath(); ctx.ellipse(x, y, 13, 6, 0, 0, 7); ctx.stroke();
      const lx = x + 26 * C.side, al = C.side > 0 ? "left" : "right";
      ctx.textAlign = al; ctx.textBaseline = "alphabetic"; ctx.shadowColor = "rgba(0,0,0,0.85)"; ctx.shadowBlur = 10;   // readable over the lights
      ctx.fillStyle = "rgba(255,255,255,0.95)"; ctx.font = `700 24px ${FONT_SANS}`; ctx.letterSpacing = "3px"; ctx.fillText(C.en, lx, y - 2);
      ctx.fillStyle = "rgba(255,255,255,0.72)"; ctx.font = `500 16px ${FONT_SANS}`; ctx.letterSpacing = "1px"; ctx.fillText(C.ja, lx, y + 22);
      ctx.letterSpacing = "0px"; ctx.shadowBlur = 0;
    }
    ctx.restore();
  }

  function drawPrints(t) {
    for (const P of PRINTS) {
      const pose = printPose(P, t); if (!pose || pose.alpha <= 0) continue;
      const card = CARD[P.id];
      ctx.save();
      ctx.translate(pose.x, pose.y); ctx.rotate(pose.rot * Math.PI / 180); ctx.scale(pose.s, pose.s);
      ctx.globalAlpha = pose.alpha;
      ctx.shadowColor = "rgba(0,0,0,0.45)"; ctx.shadowBlur = 18 + 26 * pose.lift; ctx.shadowOffsetY = 8 + 18 * pose.lift;
      ctx.drawImage(card.c, -card.w / 2, -card.h / 2, card.w, card.h);
      ctx.shadowColor = "transparent";
      if (pose.dim > 0) { ctx.globalAlpha = pose.alpha * pose.dim; ctx.fillStyle = "#141414"; ctx.fillRect(-card.w / 2, -card.h / 2, card.w, card.h); }
      const fl = 1 - span(t, P.in + 0.02, P.in + 0.36);      // it lands in a flash of light, like a print just exposed
      if (fl > 0 && fl < 1) { ctx.globalCompositeOperation = "lighter"; ctx.globalAlpha = 0.9 * fl * fl * fl; ctx.shadowColor = "#fff"; ctx.shadowBlur = 50; ctx.fillStyle = "#fff"; ctx.fillRect(-card.w / 2, -card.h / 2, card.w, card.h); }
      ctx.restore();
      burst(pose.x, pose.y, t, P.in + 0.08, 26, P.w * 0.85, P.x + P.y);
    }
  }

  /* the Dream Stele, told as the stele's own claim */
  const DREAM1 = "スフィンクスの陰で眠った王子は、夢を見た。", DREAM2 = "――と、碑は語る";
  function drawDream(t) {
    const out = 1 - ioSine(span(t, S.dream.out, S.dream.out + 0.45));
    const a1 = outCubic(span(t, S.dream.line1, S.dream.line1 + 0.5)) * out, a2 = outCubic(span(t, S.dream.line2, S.dream.line2 + 0.5)) * out;
    if (a1 <= 0) return;
    ctx.save(); ctx.textAlign = "center"; ctx.textBaseline = "alphabetic";
    ctx.shadowColor = "rgba(0,0,0,0.6)"; ctx.shadowBlur = 12;
    ctx.globalAlpha = a1; ctx.fillStyle = "#ffffff"; ctx.font = `500 28px ${FONT_SANS}`; ctx.letterSpacing = "1px";
    ctx.fillText(DREAM1, W / 2, 1040 + 8 * (1 - a1));
    ctx.globalAlpha = a2; ctx.fillStyle = "rgba(255,255,255,0.78)"; ctx.font = `500 24px ${FONT_SANS}`; ctx.letterSpacing = "4px";
    ctx.fillText(DREAM2, W / 2 + 120, 1092 + 8 * (1 - a2));
    ctx.restore();
  }

  /* the title on a pane of frosted glass */
  const TITLE = { x: 80, y: 860, w: 560, h: 260, r: 20 };
  function drawTitle(t) {
    const u = span(t, S.title[0], S.title[1]); if (u <= 0) return;
    const a = ioSine(u), { x, w, h, r } = TITLE, y = TITLE.y + (1 - outCubic(u)) * 24;
    ctx.save();
    ctx.save(); ctx.beginPath(); ctx.roundRect(x, y, w, h, r); ctx.clip();       // frosted: what lies behind, blurred
    ctx.globalAlpha = a; ctx.filter = "blur(14px)"; ctx.drawImage(canvas, x - 30, y - 30, w + 60, h + 60, x - 30, y - 30, w + 60, h + 60); ctx.filter = "none";
    ctx.fillStyle = "rgba(255,255,255,0.14)"; ctx.fillRect(x, y, w, h);
    ctx.restore();
    ctx.globalAlpha = a;
    ctx.strokeStyle = rgba(COL.gold, 0.55); ctx.lineWidth = 1; ctx.beginPath(); ctx.roundRect(x + 0.5, y + 0.5, w - 1, h - 1, r); ctx.stroke();
    ctx.textAlign = "center"; ctx.textBaseline = "alphabetic"; ctx.fillStyle = "#ffffff";
    ctx.shadowColor = rgba(COL.amber, 0.95); ctx.shadowBlur = 22 + 30 * (1 - span(t, S.title[1], S.title[1] + 0.8)); ctx.fillStyle = "#fff0cc";
    ctx.font = `500 54px ${FONT_SANS}`; ctx.letterSpacing = `${lerp(10, 2, outCubic(u))}px`; ctx.fillText("Dreamscape", W / 2, y + 74);
    ctx.shadowBlur = 0;
    ctx.fillStyle = rgba(COL.gold, 0.9); ctx.font = `500 16px ${FONT_SANS}`; ctx.letterSpacing = "9px"; ctx.fillText("旅の余白", W / 2 + 4.5, y + 104);
    ctx.fillStyle = rgba(COL.gold, 0.7); ctx.fillRect(W / 2 - 120 * a, y + 126, 240 * a, 1);
    ctx.fillStyle = "rgba(255,255,255,0.82)"; ctx.font = `500 20px ${FONT_SANS}`; ctx.letterSpacing = "2px"; ctx.fillText("カイロ・ギザ ⇄ ルクソール", W / 2, y + 168);
    ctx.fillStyle = "#ffffff"; ctx.font = `700 46px ${FONT_SANS}`; ctx.letterSpacing = "6px"; ctx.fillText("エジプト編", W / 2 + 3, y + 226);
    const gl = span(t, S.title[1] - 0.1, S.title[1] + 0.75);   // a glint runs across the glass
    if (gl > 0 && gl < 1) {
      ctx.beginPath(); ctx.roundRect(x, y, w, h, r); ctx.clip(); ctx.globalCompositeOperation = "lighter";
      const gx = x - 200 + (w + 400) * ioSine(gl), g = ctx.createLinearGradient(gx - 90, 0, gx + 90, 0);
      g.addColorStop(0, rgba(COL.gold, 0)); g.addColorStop(0.5, rgba(COL.hot, 0.55 * Math.sin(Math.PI * gl))); g.addColorStop(1, rgba(COL.gold, 0));
      ctx.setTransform(1, 0, -0.5, 1, 0.5 * (y + h / 2), 0); ctx.fillStyle = g; ctx.fillRect(x - 300, y, w + 600, h);
    }
    ctx.restore(); ctx.letterSpacing = "0px";
    burst(W / 2, TITLE.y + 60, t, S.title[1], 40, 330, 900);
  }

  /* ---------- one frame ---------- */
  function renderAt(t) {
    t = clamp(t, 0, DUR);
    ctx.setTransform(1, 0, 0, 1, 0, 0); ctx.globalAlpha = 1; ctx.filter = "none";
    ctx.fillStyle = "#000"; ctx.fillRect(0, 0, W, H);
    if (t < S.dive) drawDive(t);
    else {
      const c = cam3(t);
      drawBackdrop(t);
      const move = Math.sin(Math.PI * span(t, S.travel[0], S.travel[1])), home = span(t, S.home[0], S.home[0] + 0.5);
      ctx.save(); ctx.globalCompositeOperation = "lighter"; drawField(c, t, Math.min(1, 0.72 + 0.28 * Math.max(move, home))); ctx.restore();
      drawWarp(t);
      drawRoute(t, c);
      drawSolids(c, t);
      drawDrift(t);
      drawPrints(t);
      drawDream(t);
      drawTitle(t);
    }
    drawFlash(t);
    const fade = 1 - span(t, S.fadeIn[0], S.fadeIn[1]);
    if (fade > 0) { ctx.fillStyle = `rgba(0,0,0,${fade})`; ctx.fillRect(0, 0, W, H); }
  }

  /* how far anything on screen travels between t and t + dt (px): render.mjs blends more captures when it is large */
  function probe(t) {
    const c = cam3(t), C = CITY.cairo.w, X = CITY.luxor.w, F = pointAt(ioCubic(span(t, S.travel[0], S.travel[1]))), pts = [];
    const near = q => (q && q[2] > 0.6 && q[2] < 40 ? q : null);   // far points hardly move; points almost in the lens are out of focus anyway
    for (const [x, y, z] of [[C[0], C[1], 0], [C[0] - 60, C[1] - 150, 0], [C[0] + 20, C[1] + 200, 0], [C[0], C[1], 60], [X[0], X[1], 0], [X[0], X[1] - 120, 0], [F[0], F[1], 0], [F[0] - 30, F[1] - 60, 0], [F[0] + 30, F[1] + 80, 0]]) pts.push(near(proj3(c, x, y, z)));
    for (const P of PRINTS) { const p = printPose(P, t); if (p) pts.push([p.x, p.y], [p.x + Math.cos(p.rot * Math.PI / 180) * p.s * P.w / 2, p.y + Math.sin(p.rot * Math.PI / 180) * p.s * P.w / 2]); else pts.push(null, null); }
    return pts;
  }
  function motionPx(t, dt) {
    const a = probe(t), b = probe(t + dt); let m = 0;
    for (let i = 0; i < Math.min(a.length, b.length); i++) if (a[i] && b[i]) m = Math.max(m, Math.hypot(a[i][0] - b[i][0], a[i][1] - b[i][1]));
    return m;
  }

  /* ---------- load ---------- */
  const ready = (async () => {
    await Promise.all([`500 16px ${FONT_SANS}`, `700 16px ${FONT_SANS}`, `600 16px ${FONT_HAND}`].map(f => document.fonts.load(f, "カイロDreamscape")));
    await Promise.all(Object.entries(PHOTOS).map(async ([id, p]) => { IMG[id] = await loadImage(p.file); }));
    for (const id of Object.keys(PHOTOS)) BLUR[id] = makeBackdrop(id);
    for (const P of PRINTS) CARD[P.id] = makeCard(P);
    window.GT_MISSING = Object.keys(PHOTOS).filter(id => !IMG[id]);
  })();
  ready.then(() => { window.GT_READY = true; }, e => { window.GT_ERROR = String(e && e.stack || e); });

  window.GT = { W, H, FPS, FRAMES, DUR, at, S, motionPx, ready };
  window.renderAt = renderAt;
})();
