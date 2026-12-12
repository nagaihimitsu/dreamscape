/* Dreamscape Milano opening: "one point" (15 s, 720x1280).
   Everything is drawn on one canvas from the time t alone: no timers, no CSS animation, no random numbers.
   window.renderAt(t) draws the moment t (seconds). render.mjs steps it at 30 fps and captures each frame.

   The idea: the whole movie is one perspective drawing, built the way a Renaissance painter builds a room. Every line
   of it runs to one point, and that point is the vanishing point of Leonardo's Last Supper (Christ's right temple).
   Story of the 15 seconds (bars of Kevin MacLeod's Brandenburg Concerto No. 4, I; 3/8, one bar = 1.00 s exactly,
   bar lines at 0.05 + n s):
     bars 0-2   a point of light in the dark; white threads shoot out of it, one or more on each eighth note, and become
                the edges of a long hall; its cross lines come in from far to near
     bars 3-8   the camera flies down the hall. On each bar line a print develops in the distance, hangs from the ceiling
                on two threads, comes near and passes (the Duomo, the Galleria, La Scala, the Castello, San Satiro, the Navigli)
     bars 9-11  the far wall develops into the Last Supper: the threads of the ceiling run on as the painted beams, and
                all of them meet at the point the movie began with. Two lines tell what the point is
     bars 12-14 the title lands on frosted glass below the painting
   Colours: white and grey only (docs/14); the colour of the movie is the colour of the photographs. */
(function () {
  "use strict";

  /* ---------- frame and time grid ---------- */
  const W = 720, H = 1280, FPS = 30, FRAMES = 450, DUR = FRAMES / FPS;
  const EIGHTH = 1 / 3, T0 = 0.05;                        // the first bar line of the cut is at 0.05 s; 3 eighths a bar
  const at = n => Math.round((T0 + n * EIGHTH) * FPS) / FPS;   // the n-th eighth note, snapped to a frame

  /* ---------- easing ---------- */
  const clamp = (v, a = 0, b = 1) => Math.max(a, Math.min(b, v));
  const lerp = (a, b, u) => a + (b - a) * u;
  const span = (t, a, b) => clamp((t - a) / (b - a));
  const ioCubic = u => u < 0.5 ? 4 * u * u * u : 1 - Math.pow(-2 * u + 2, 3) / 2;
  const ioSine = u => 0.5 - 0.5 * Math.cos(Math.PI * u);
  const outCubic = u => 1 - Math.pow(1 - u, 3);
  const smooth = u => u * u * (3 - 2 * u);

  /* ---------- schedule (seconds, on the eighth-note grid) ---------- */
  const S = {
    fadeIn: [0, 0.35],
    point: at(0),                                           // the point of light
    threads: at(1),                                         // the first threads (THREADS[i].n eighths later)
    cross: [at(6), at(9)],                                  // the cross lines come in, far to near
    fly: [at(9), at(10.5)],                                 // the camera sets off (speeds up over this span)
    develop: [at(9), at(12), at(15), at(18), at(21), at(24)],   // a print develops on each bar line
    brake: [at(27), at(32)],                                // the camera slows down to the painting
    wall: [at(27), at(28.5)],                               // the far wall develops into the Last Supper
    beams: [at(29), at(30)],                                // light runs down the painted beams to the point
    meet: at(30),                                           // ...and meets there
    line1: at(29), line2: at(31), linesOut: [at(35), at(36)],
    title: [at(36), at(39)],                                // the title lands on the glass
  };

  /* ---------- the Last Supper and the hall in front of it ----------
     World units are pixels of the painting's photograph (2560 x 1422, the game's tourism photo). The camera looks
     straight down the axis of the hall, and the axis goes through the painting's vanishing point, so every line that
     runs along the hall meets at that point on the screen, from the first frame to the last.
     VP: where the lines of the painted ceiling meet (found from the photograph: the beams, traced and intersected;
     the museum's own text puts it at Christ's right temple). */
  const PAINT = { w: 2560, h: 1422, vx: 1280, vy: 718 };
  const SX = 360, SY = 520, FOCAL = 900;                   // where the point is on the screen; focal length (px)
  const HALL = { l: -PAINT.vx, r: PAINT.w - PAINT.vx, top: PAINT.vy, bot: -(PAINT.h - PAINT.vy) };   // the hall is as wide and as high as the painting
  /* the painted beams of the ceiling, where they cross the painting's top edge (painting px; traced at y = 200 and
     carried up along the line to the vanishing point): the threads of the hall's ceiling continue them */
  const BEAMS_AT_200 = [916, 1089, 1280, 1439, 1629];
  const BEAMS = BEAMS_AT_200.map(bx => PAINT.vx + (bx - PAINT.vx) * PAINT.vy / (PAINT.vy - 200));

  /* ---------- the camera: its depth along the hall is the integral of its speed ---------- */
  const V = 1500, CREEP0 = 60, CREEP1 = 26;                 // speed in the hall; drift before setting off and at the end
  const speed = t => {
    if (t < S.fly[0]) return CREEP0;
    if (t < S.brake[0]) return lerp(CREEP0, V, smooth(span(t, S.fly[0], S.fly[1])));
    return lerp(V, CREEP1, smooth(span(t, S.brake[0], S.brake[1])));
  };
  const ZT = (() => { const n = Math.ceil(DUR * 1200) + 2, a = new Float64Array(n); for (let i = 1; i < n; i++) a[i] = a[i - 1] + speed((i - 0.5) / 1200) / 1200; return a; })();
  const camZ = t => { const f = clamp(t, 0, DUR) * 1200, i = Math.floor(f), u = f - i; return lerp(ZT[i], ZT[Math.min(i + 1, ZT.length - 1)], u); };
  const PASS = 1050;                                        // how far ahead a print hangs when it is seen best (2 eighths after it develops)
  const DFIN = 1800;                                        // how far the painting is when the camera has stopped
  const ZP = camZ(S.brake[1]) + DFIN;                       // the far wall: the painting
  /* a gentle sideways sway while flying; none at rest, so at the end the lines lie exactly on the painted beams */
  const camXY = t => { const u = span(t, S.fly[0], S.brake[1]), e = Math.sin(Math.PI * u); return [70 * Math.sin(2 * Math.PI * u) * e, -34 * Math.sin(Math.PI * 3 * u) * e]; };
  function cam(t) { const [x, y] = camXY(t); return { x, y, z: camZ(t) }; }
  const NEAR = 40;
  const proj = (c, x, y, z) => { const d = z - c.z; if (d < NEAR) return null; const k = FOCAL / d; return [SX + (x - c.x) * k, SY - (y - c.y) * k, k, d]; };

  /* ---------- photographs (src/photos; prepare_photos.py makes them). A missing file is drawn as a grey card ---------- */
  const PHOTOS = {
    duomo:    { file: "photos/duomo.jpg",    aspect: 3 / 2 },
    galleria: { file: "photos/galleria.jpg", aspect: 4 / 3 },
    scala:    { file: "photos/la_scala.jpg", aspect: 3 / 2 },
    castello: { file: "photos/castello.jpg", aspect: 3 / 2 },
    satiro:   { file: "photos/san_satiro.jpg", aspect: 4 / 3 },
    navigli:  { file: "photos/navigli.jpg",  aspect: 3 / 2 },
    supper:   { file: "photos/last_supper.jpg", aspect: PAINT.w / PAINT.h },
  };
  /* prints: [photo, caption, where it hangs across the hall (world x, y of its centre), width, tilt (deg)];
     the n-th develops on S.develop[n] and hangs PASS ahead of where the camera will be 2 eighths later */
  const PRINTS = [
    { id: "duomo",    cap: "ドゥオモ",           x: -125, y: -120, w: 600, rot: -3 },
    { id: "galleria", cap: "ガッレリア",         x: 130,  y: -230, w: 580, rot: 3 },
    { id: "scala",    cap: "スカラ座",           x: -130, y: -250, w: 600, rot: -2 },
    { id: "castello", cap: "スフォルツェスコ城", x: 125,  y: -110, w: 600, rot: 4 },
    { id: "satiro",   cap: "サン・サティロ教会", x: -125, y: -190, w: 560, rot: -4 },
    { id: "navigli",  cap: "ナヴィリオ",         x: 125,  y: -230, w: 600, rot: 2 },
  ];
  PRINTS.forEach((P, i) => { P.dev = S.develop[i]; P.z = camZ(P.dev + 2 * EIGHTH) + PASS; });

  /* the frosted background follows the print in front: [time it is fully in, photo] (each crossfade takes 0.5 s) */
  const BACKDROP = [...PRINTS.map(P => [P.dev + 0.5, P.id]), [S.wall[1], "supper"]];
  const BACKDROP_FADE = 0.5;

  /* ---------- drawing helpers ---------- */
  const canvas = document.getElementById("stage"), ctx = canvas.getContext("2d");
  const FONT_SANS = '"Noto Sans JP"', FONT_HAND = '"Klee One"';
  const GREY_CARD = "#7d7d7d", GREY_BACK = "#3a3a3a";      // placeholders before a photo arrives (docs/14: grey)
  const mk = (w, h) => { const c = document.createElement("canvas"); c.width = w; c.height = h; return c; };
  const cover = (iw, ih, w, h) => { const k = Math.max(w / iw, h / ih); return { k, x: (w - iw * k) / 2, y: (h - ih * k) / 2 }; };
  const white = a => `rgba(255,255,255,${a})`;
  const hash = n => { const x = Math.sin(n * 127.1 + 311.7) * 43758.5453; return x - Math.floor(x); };

  const IMG = {}, BLUR = {}, CARD = {};
  function loadImage(src) { return new Promise(res => { const im = new Image(); im.onload = () => res(im); im.onerror = () => res(null); im.src = src; }); }

  /* the frosted backdrop of a photo: blurred at quarter size, a little larger than the frame */
  function makeBackdrop(id) {
    const c = mk(W / 4, H / 4), g = c.getContext("2d"), im = IMG[id];
    if (!im) { g.fillStyle = GREY_BACK; g.fillRect(0, 0, c.width, c.height); return c; }
    const f = cover(im.naturalWidth, im.naturalHeight, c.width * 1.1, c.height * 1.1);
    g.filter = "blur(7px)";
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
    ctx.fillStyle = "#0c0c0c"; ctx.fillRect(0, 0, W, H);
    let cur = null, prev = null;
    for (const [tt, id] of BACKDROP) if (t >= tt - BACKDROP_FADE) { prev = cur; cur = { id, u: clamp((t - (tt - BACKDROP_FADE)) / BACKDROP_FADE) }; }
    if (cur) {
      const put = (id, a) => { ctx.globalAlpha = a; ctx.drawImage(BLUR[id], -W * 0.05, -H * 0.05, W * 1.1, H * 1.1); };
      if (prev && cur.u < 1) put(prev.id, 1);
      put(cur.id, ioSine(cur.u));
      ctx.globalAlpha = 1;
      ctx.fillStyle = "rgba(10,10,10,0.62)"; ctx.fillRect(0, 0, W, H);           // smoked glass, dark enough for the threads
    }
    const glow = ctx.createRadialGradient(SX, SY, 0, SX, SY, H * 0.7);           // the hall is lit from its far end
    glow.addColorStop(0, white(0.07)); glow.addColorStop(1, white(0));
    ctx.fillStyle = glow; ctx.fillRect(0, 0, W, H);
    const v = ctx.createRadialGradient(SX, SY, H * 0.3, SX, SY, H * 0.8);
    v.addColorStop(0, "rgba(0,0,0,0)"); v.addColorStop(1, "rgba(0,0,0,0.5)");
    ctx.fillStyle = v; ctx.fillRect(0, 0, W, H);
  }

  /* ---------- the threads: the lines that run along the hall ----------
     Each is [world x, world y] across the hall (the line runs from the camera to the far wall at that place), drawn
     from the point outward: on the far wall (until it becomes the painting) and then along the hall. n: eighths after
     S.threads at which it shoots out. Four corners first, then the beams of the ceiling (the painted beams' lines),
     the floor, the walls. */
  const THREADS = [
    ...[[HALL.l, HALL.top], [HALL.r, HALL.top], [HALL.l, HALL.bot], [HALL.r, HALL.bot]].map(p => ({ p, n: 0, w: 1.6 })),
    ...BEAMS.map((bx, i) => ({ p: [bx - PAINT.vx, HALL.top], n: 1 + (i % 2), w: 1.1, beam: bx })),
    ...[-1000, -600, -200, 200, 600, 1000].map((x, i) => ({ p: [x, HALL.bot], n: 3 + (i % 2), w: 1.1 })),
    ...[[HALL.l, 320], [HALL.r, 320], [HALL.l, -180], [HALL.r, -180]].map((p, i) => ({ p, n: 5 + (i >> 1), w: 1.1 })),
  ];
  const GROW = 0.3;                                         // how long a thread takes to reach the edge of the frame

  /* a polyline on the screen, drawn up to a share u of its length */
  function partial(pts, u) {
    const L = []; let total = 0;
    for (let i = 1; i < pts.length; i++) { const l = Math.hypot(pts[i][0] - pts[i - 1][0], pts[i][1] - pts[i - 1][1]); L.push(l); total += l; }
    let left = clamp(u) * total; const out = [pts[0]];
    for (let i = 1; i < pts.length && left > 0; i++) {
      if (left >= L[i - 1]) { out.push(pts[i]); left -= L[i - 1]; }
      else { const k = left / L[i - 1]; out.push([lerp(pts[i - 1][0], pts[i][0], k), lerp(pts[i - 1][1], pts[i][1], k)]); left = 0; }
    }
    return out;
  }
  /* the screen points of a thread: the point, where it meets the far wall, and where it leaves the frame */
  function threadPts(c, T, wallShare) {
    const [x, y] = T.p, far = proj(c, x, y, ZP);
    const near = proj(c, x, y, c.z + NEAR + 1);
    const vp = [SX + (0 - c.x) * FOCAL / (ZP - c.z), SY - (0 - c.y) * FOCAL / (ZP - c.z)];   // the vanishing point drawn on the far wall
    const pts = [];
    if (wallShare > 0) pts.push([lerp(far[0], vp[0], wallShare), lerp(far[1], vp[1], wallShare)]);
    pts.push([far[0], far[1]]);
    // carry the line out to well beyond the frame (the near end is far outside it)
    const dx = near[0] - far[0], dy = near[1] - far[1], len = Math.hypot(dx, dy), reach = Math.min(len, 2600);
    pts.push([far[0] + dx / len * reach, far[1] + dy / len * reach]);
    return pts;
  }
  function drawThreads(t, c) {
    const onWall = 1 - span(t, S.wall[0], S.wall[1]);      // the part on the far wall goes as the painting comes
    ctx.save(); ctx.lineCap = "round"; ctx.lineJoin = "round"; ctx.shadowColor = white(0.9);
    for (const T of THREADS) {
      const t0 = S.threads + T.n * EIGHTH; if (t < t0) continue;
      const g = span(t, t0, t0 + GROW), pts = threadPts(c, T, 1);
      // the part on the far wall fades out with the wall; the rest stays
      const wallPart = [pts[0], pts[1]], hallPart = [pts[1], pts[2]];
      const lw = T.w, total = Math.hypot(pts[1][0] - pts[0][0], pts[1][1] - pts[0][1]) + Math.hypot(pts[2][0] - pts[1][0], pts[2][1] - pts[1][1]);
      const share = Math.hypot(pts[1][0] - pts[0][0], pts[1][1] - pts[0][1]) / total;
      const flare = 1 - span(t, t0 + GROW, t0 + GROW + 0.5);   // bright while it shoots out
      ctx.lineWidth = lw + 1.2 * flare; ctx.shadowBlur = 6 + 14 * flare;
      if (onWall > 0) { ctx.strokeStyle = white(0.55 * onWall); stroke(partial(wallPart, g / share)); }
      if (g > share) { ctx.strokeStyle = white(0.62 + 0.3 * flare); stroke(partial(hallPart, (g - share) / (1 - share))); }
      if (g < 1) {                                          // a bright head runs out along it
        const head = partial(pts, g), hp = head[head.length - 1];
        ctx.globalCompositeOperation = "lighter"; ctx.fillStyle = white(0.9); ctx.shadowBlur = 18;
        ctx.beginPath(); ctx.arc(hp[0], hp[1], 3.2, 0, 7); ctx.fill(); ctx.globalCompositeOperation = "source-over";
      }
    }
    ctx.restore();
  }
  function stroke(pts) { if (pts.length < 2) return; ctx.beginPath(); ctx.moveTo(pts[0][0], pts[0][1]); for (let i = 1; i < pts.length; i++) ctx.lineTo(pts[i][0], pts[i][1]); ctx.stroke(); }

  /* ---------- the cross lines: beams of the ceiling and the floor every STEP, frames of the walls every 4 STEP ---------- */
  const STEP = 350;
  function segment(c, a, b) {                              // a straight line in the hall, cut where it passes the near plane
    let pa = [a[0] - c.x, a[1] - c.y, a[2] - c.z], pb = [b[0] - c.x, b[1] - c.y, b[2] - c.z];
    if (pa[2] < NEAR && pb[2] < NEAR) return;
    if (pa[2] < NEAR) { const u = (NEAR - pa[2]) / (pb[2] - pa[2]); pa = pa.map((v, j) => v + (pb[j] - v) * u); }
    if (pb[2] < NEAR) { const u = (NEAR - pb[2]) / (pa[2] - pb[2]); pb = pb.map((v, j) => v + (pa[j] - v) * u); }
    const A = [SX + pa[0] * FOCAL / pa[2], SY - pa[1] * FOCAL / pa[2]], B = [SX + pb[0] * FOCAL / pb[2], SY - pb[1] * FOCAL / pb[2]];
    ctx.moveTo(A[0], A[1]); ctx.lineTo(B[0], B[1]);
  }
  function drawCross(t, c) {
    const first = Math.ceil((c.z + 200) / STEP), last = Math.floor((ZP - 1) / STEP);
    ctx.save(); ctx.lineCap = "round";
    for (let i = last; i >= first; i--) {
      const z = i * STEP, d = z - c.z;
      // they come in from far to near over S.cross (by their place in the hall, so the first are the far ones)
      const show = span(t, lerp(S.cross[0], S.cross[1] - 0.25, clamp(1 - z / ZP)), lerp(S.cross[0], S.cross[1] - 0.25, clamp(1 - z / ZP)) + 0.25);
      const fade = show * span(d, 260, 700) * (1 - span(d, 7000, 13000)); if (fade <= 0) continue;
      const frame = i % 4 === 0;
      ctx.strokeStyle = white((frame ? 0.5 : 0.28) * fade); ctx.lineWidth = clamp((frame ? 1.6 : 1.1) * FOCAL / d * 1.6, 0.7, frame ? 2.6 : 1.8);
      ctx.beginPath();
      segment(c, [HALL.l, HALL.top, z], [HALL.r, HALL.top, z]);           // a beam of the ceiling
      segment(c, [HALL.l, HALL.bot, z], [HALL.r, HALL.bot, z]);           // a line of the floor
      if (frame) { segment(c, [HALL.l, HALL.bot, z], [HALL.l, HALL.top, z]); segment(c, [HALL.r, HALL.bot, z], [HALL.r, HALL.top, z]); }
      ctx.stroke();
    }
    ctx.restore();
  }

  /* ---------- dust in the light of the hall ---------- */
  const MOTES = (() => {
    let seed = 0x2F6B1C3D;
    const rnd = () => { seed = (seed + 0x6D2B79F5) | 0; let x = Math.imul(seed ^ (seed >>> 15), 1 | seed); x = (x + Math.imul(x ^ (x >>> 7), 61 | x)) ^ x; return ((x ^ (x >>> 14)) >>> 0) / 4294967296; };
    return Array.from({ length: 520 }, () => ({ x: lerp(HALL.l, HALL.r, rnd()) * 0.8, y: lerp(HALL.bot, HALL.top, rnd()) * 0.9, z: rnd() * ZP, r: 0.6 + rnd() * 1.4, b: 0.25 + 0.75 * rnd() * rnd(), ph: rnd() * 6.283 }));
  })();
  const SPOT = (() => { const cv = mk(32, 32), g = cv.getContext("2d"), r = g.createRadialGradient(16, 16, 0, 16, 16, 16); r.addColorStop(0, white(1)); r.addColorStop(0.25, white(0.6)); r.addColorStop(1, white(0)); g.fillStyle = r; g.fillRect(0, 0, 32, 32); return cv; })();
  function drawMotes(t, c) {
    const a = span(t, S.cross[0], S.fly[1]); if (a <= 0) return;
    ctx.save(); ctx.globalCompositeOperation = "lighter";
    for (const M of MOTES) {
      const p = proj(c, M.x, M.y + 8 * Math.sin(t * 0.7 + M.ph), M.z); if (!p) continue;
      let d = M.r * p[2] * 3.2; if (p[0] < -d || p[0] > W + d || p[1] < -d || p[1] > H + d) continue;
      let al = a * M.b * span(p[3], 150, 500) * (1 - span(p[3], 6000, 11000)) * (0.7 + 0.3 * Math.sin(t * 3 + M.ph));
      if (d > 6) { al *= 6 / d; d = Math.min(d, 40); }                         // near motes go soft and wide
      ctx.globalAlpha = Math.min(1, al); d = Math.max(d, 0.8); ctx.drawImage(SPOT, p[0] - d, p[1] - d, 2 * d, 2 * d);
    }
    ctx.restore();
  }

  /* ---------- the far wall and the painting ---------- */
  function wallRect(c) { const a = proj(c, HALL.l, HALL.top, ZP), b = proj(c, HALL.r, HALL.bot, ZP); return { x: a[0], y: a[1], w: b[0] - a[0], h: b[1] - a[1], k: a[2] }; }
  function drawWall(t, c) {
    const R = wallRect(c), dev = span(t, S.wall[0], S.wall[1]);
    ctx.save();
    ctx.fillStyle = "rgba(14,14,14,0.9)"; ctx.fillRect(R.x, R.y, R.w, R.h);   // the wall, dark until it develops
    if (dev > 0) {
      const im = IMG.supper;
      ctx.globalAlpha = ioSine(clamp(dev * 1.25));
      if (im) ctx.drawImage(im, R.x, R.y, R.w, R.h); else { ctx.fillStyle = GREY_CARD; ctx.fillRect(R.x, R.y, R.w, R.h); }
      const flash = Math.sin(Math.PI * clamp(dev * 1.6)) * (1 - dev * 0.5);   // it develops through white, like a print
      ctx.globalAlpha = 1; ctx.globalCompositeOperation = "lighter"; ctx.fillStyle = white(0.85 * flash * flash); ctx.fillRect(R.x, R.y, R.w, R.h);
    }
    ctx.restore();
    ctx.strokeStyle = white(0.35 * (1 - dev) + 0.12); ctx.lineWidth = 1; ctx.strokeRect(R.x + 0.5, R.y + 0.5, R.w - 1, R.h - 1);
  }
  /* light runs down the painted beams to the point, and the point flashes where they meet */
  function drawBeams(t, c) {
    const u = span(t, S.beams[0], S.beams[1]), after = 1 - span(t, S.meet, S.meet + 0.9);
    if (u <= 0 || after <= 0) return;
    const R = wallRect(c), k = R.w / PAINT.w, vp = [R.x + PAINT.vx * k, R.y + PAINT.vy * k];
    ctx.save(); ctx.lineCap = "round"; ctx.shadowColor = white(1); ctx.shadowBlur = 14; ctx.globalCompositeOperation = "lighter";
    for (const bx of BEAMS) {
      const top = [R.x + bx * k, R.y], e = ioCubic(u);
      const head = [lerp(top[0], vp[0], e), lerp(top[1], vp[1], e)];
      const g = ctx.createLinearGradient(top[0], top[1], head[0], head[1]);
      g.addColorStop(0, white(0.12 * after)); g.addColorStop(1, white(0.8 * after));
      ctx.strokeStyle = g; ctx.lineWidth = 1.8; ctx.beginPath(); ctx.moveTo(top[0], top[1]); ctx.lineTo(head[0], head[1]); ctx.stroke();
    }
    ctx.restore();
  }

  /* ---------- the point: where it all begins and ends ---------- */
  function drawPoint(t, c) {
    const a = span(t, S.point, S.point + 0.25); if (a <= 0) return;
    const R = wallRect(c), k = R.w / PAINT.w, x = R.x + PAINT.vx * k, y = R.y + PAINT.vy * k;
    const beat = t < S.fly[0] ? Math.pow(1 - ((t - T0) / EIGHTH - Math.floor((t - T0) / EIGHTH)), 3) : 0;   // it pulses on the eighth notes until the flight
    // it steps back while the painting develops, and lights again where the painted beams meet
    const vis = a * (t < S.meet ? 1 - 0.85 * span(t, S.wall[0], S.wall[0] + 0.5) : 1 - span(t, S.meet + 0.2, S.meet + 1.2));
    if (vis > 0) {
      ctx.save(); ctx.globalCompositeOperation = "lighter";
      // over the painting it is kept small and soft, so the face stays seen
      const met = t >= S.meet, r = met ? lerp(40, 150, outCubic(span(t, S.meet, S.meet + 0.6))) : 60 + 30 * beat, peak = met ? 0.55 : 0.9;
      const g = ctx.createRadialGradient(x, y, 0, x, y, r); g.addColorStop(0, white(peak * vis)); g.addColorStop(0.12, white(peak * 0.5 * vis)); g.addColorStop(1, white(0));
      ctx.fillStyle = g; ctx.fillRect(x - r, y - r, 2 * r, 2 * r);
      ctx.globalAlpha = vis * (met ? 0.7 : 1); ctx.drawImage(SPOT, x - 7 - 3 * beat, y - 7 - 3 * beat, 14 + 6 * beat, 14 + 6 * beat);
      ctx.restore();
    }
    ring(x, y, t, S.point, 120, 2.5);
    ring(x, y, t, S.meet, 150, 3); ring(x, y, t, S.meet + 0.12, 260, 2);
  }
  function ring(x, y, t, t0, r1, width) {                 // a ring of light leaving a point
    const u = span(t, t0, t0 + 0.8); if (u <= 0 || u >= 1) return;
    ctx.save(); ctx.globalCompositeOperation = "lighter"; ctx.strokeStyle = white(0.9 * (1 - u) * (1 - u)); ctx.lineWidth = width * (1 - 0.6 * u);
    ctx.shadowColor = white(1); ctx.shadowBlur = 16; ctx.beginPath(); ctx.arc(x, y, r1 * outCubic(u), 0, 7); ctx.stroke(); ctx.restore();
  }

  /* ---------- prints hanging in the hall ---------- */
  function printPose(P, t, c) {
    if (t < P.dev) return null;
    // as it comes near it swings out to its side, like a curtain drawn back, and fades before it would fill the frame
    const d0 = P.z - c.z, out = 1 + 1.4 * Math.pow(1 - span(d0, 350, PASS), 2);
    const p = proj(c, P.x * out, P.y, P.z); if (!p) return null;
    const alpha = outCubic(span(t, P.dev, P.dev + 0.25)) * span(p[3], 380, 640);
    if (alpha <= 0) return null;
    return { x: p[0], y: p[1], s: p[2], d: p[3], alpha, dev: span(t, P.dev, P.dev + 0.45) };
  }
  function drawPrints(t, c) {
    const live = PRINTS.map(P => ({ P, pose: printPose(P, t, c) })).filter(o => o.pose).sort((a, b) => b.pose.d - a.pose.d);
    for (const { P, pose } of live) {
      const card = CARD[P.id], top = -card.h / 2;
      // two threads from its top corners up to the ceiling
      const ceil = proj(c, P.x, HALL.top, P.z);   // (only its height is used)
      ctx.save(); ctx.globalAlpha = pose.alpha * 0.6; ctx.strokeStyle = white(0.8); ctx.lineWidth = clamp(pose.s * 1.4, 0.6, 2);
      const rot = P.rot * Math.PI / 180;
      for (const sx of [-0.36, 0.36]) {
        const lx = sx * card.w, ax = pose.x + (lx * Math.cos(rot) - top * Math.sin(rot)) * pose.s, ay = pose.y + (lx * Math.sin(rot) + top * Math.cos(rot)) * pose.s;
        ctx.beginPath(); ctx.moveTo(ax, ay); ctx.lineTo(ax, ceil ? ceil[1] : -10); ctx.stroke();
      }
      ctx.restore();
      ctx.save();
      ctx.translate(pose.x, pose.y); ctx.rotate(rot); ctx.scale(pose.s, pose.s);
      ctx.globalAlpha = pose.alpha;
      ctx.shadowColor = "rgba(0,0,0,0.5)"; ctx.shadowBlur = 30; ctx.shadowOffsetY = 14;
      ctx.drawImage(card.c, -card.w / 2, top, card.w, card.h);
      ctx.shadowColor = "transparent";
      const fl = 1 - pose.dev;                              // it develops out of white, like a print just exposed
      if (fl > 0) { ctx.globalCompositeOperation = "lighter"; ctx.globalAlpha = pose.alpha * fl * fl; ctx.fillStyle = "#fff"; ctx.fillRect(-card.w / 2, top, card.w, card.h); }
      ctx.restore();
    }
  }

  /* ---------- words ---------- */
  const LINE1 = "すべての線は、ひとつの点へ。", LINE2 = "『最後の晩餐』の消失点は、キリストの右のこめかみ";
  function drawLines(t) {
    const out = 1 - ioSine(span(t, S.linesOut[0], S.linesOut[1]));
    const a1 = outCubic(span(t, S.line1, S.line1 + 0.5)) * out, a2 = outCubic(span(t, S.line2, S.line2 + 0.5)) * out;
    if (a1 <= 0) return;
    ctx.save(); ctx.textAlign = "center"; ctx.textBaseline = "alphabetic";
    ctx.shadowColor = "rgba(0,0,0,0.8)"; ctx.shadowBlur = 12;
    ctx.globalAlpha = a1; ctx.fillStyle = "#ffffff"; ctx.font = `500 30px ${FONT_SANS}`; ctx.letterSpacing = "2px";
    ctx.fillText(LINE1, W / 2, 1000 + 8 * (1 - a1));
    ctx.globalAlpha = a2; ctx.fillStyle = white(0.78); ctx.font = `500 19px ${FONT_SANS}`; ctx.letterSpacing = "1px";
    ctx.fillText(LINE2, W / 2, 1050 + 8 * (1 - a2));
    ctx.restore(); ctx.letterSpacing = "0px";
  }

  /* the title on a pane of frosted glass */
  const TITLE = { x: 80, y: 930, w: 560, h: 250, r: 20 };
  function drawTitle(t) {
    const u = span(t, S.title[0], S.title[0] + 0.8); if (u <= 0) return;
    const a = ioSine(u), { x, w, h, r } = TITLE, y = TITLE.y + (1 - outCubic(u)) * 24;
    ctx.save();
    ctx.save(); ctx.beginPath(); ctx.roundRect(x, y, w, h, r); ctx.clip();       // frosted: what lies behind, blurred
    ctx.globalAlpha = a; ctx.filter = "blur(14px)"; ctx.drawImage(canvas, x - 30, y - 30, w + 60, h + 60, x - 30, y - 30, w + 60, h + 60); ctx.filter = "none";
    ctx.fillStyle = white(0.12); ctx.fillRect(x, y, w, h);
    ctx.restore();
    ctx.globalAlpha = a;
    ctx.strokeStyle = white(0.45); ctx.lineWidth = 1; ctx.beginPath(); ctx.roundRect(x + 0.5, y + 0.5, w - 1, h - 1, r); ctx.stroke();
    ctx.textAlign = "center"; ctx.textBaseline = "alphabetic";
    ctx.shadowColor = white(0.9); ctx.shadowBlur = 8 + 24 * (1 - span(t, S.title[1], S.title[1] + 0.8)); ctx.fillStyle = "#ffffff";
    ctx.font = `500 54px ${FONT_SANS}`; ctx.letterSpacing = `${lerp(10, 2, outCubic(u))}px`; ctx.fillText("Dreamscape", W / 2, y + 72);
    ctx.shadowBlur = 0; ctx.shadowColor = "transparent";
    ctx.fillStyle = white(0.8); ctx.font = `500 16px ${FONT_SANS}`; ctx.letterSpacing = "9px"; ctx.fillText("旅の余白", W / 2 + 4.5, y + 102);
    ctx.fillStyle = white(0.5); ctx.fillRect(W / 2 - 120 * a, y + 124, 240 * a, 1);
    ctx.fillStyle = white(0.82); ctx.font = `500 20px ${FONT_SANS}`; ctx.letterSpacing = "4px"; ctx.fillText("芸術と天才の街", W / 2 + 2, y + 164);
    ctx.fillStyle = "#ffffff"; ctx.font = `700 46px ${FONT_SANS}`; ctx.letterSpacing = "6px"; ctx.fillText("ミラノ編", W / 2 + 3, y + 220);
    const gl = span(t, S.title[1] - 0.1, S.title[1] + 0.75);   // a glint runs across the glass
    if (gl > 0 && gl < 1) {
      ctx.beginPath(); ctx.roundRect(x, y, w, h, r); ctx.clip(); ctx.globalCompositeOperation = "lighter";
      const gx = x - 200 + (w + 400) * ioSine(gl), g = ctx.createLinearGradient(gx - 90, 0, gx + 90, 0);
      g.addColorStop(0, white(0)); g.addColorStop(0.5, white(0.4 * Math.sin(Math.PI * gl))); g.addColorStop(1, white(0));
      ctx.setTransform(1, 0, -0.5, 1, 0.5 * (y + h / 2), 0); ctx.fillStyle = g; ctx.fillRect(x - 300, y, w + 600, h);
    }
    ctx.restore(); ctx.letterSpacing = "0px";
  }

  function drawFlash(t) {                                  // a soft white hit on the bar line where the lines meet
    const v = 1 - span(t, S.meet, S.meet + 0.35);
    if (t >= S.meet && v > 0) { ctx.fillStyle = white(0.22 * v * v); ctx.fillRect(0, 0, W, H); }
  }

  /* ---------- one frame ---------- */
  function renderAt(t) {
    t = clamp(t, 0, DUR);
    ctx.setTransform(1, 0, 0, 1, 0, 0); ctx.globalAlpha = 1; ctx.filter = "none"; ctx.globalCompositeOperation = "source-over";
    const c = cam(t);
    drawBackdrop(t);
    drawWall(t, c);
    drawCross(t, c);
    drawThreads(t, c);
    drawBeams(t, c);
    drawMotes(t, c);
    drawPoint(t, c);
    drawPrints(t, c);
    drawLines(t);
    drawTitle(t);
    drawFlash(t);
    const fade = 1 - span(t, S.fadeIn[0], S.fadeIn[1]);
    if (fade > 0) { ctx.fillStyle = `rgba(0,0,0,${fade})`; ctx.fillRect(0, 0, W, H); }
  }

  /* how far anything on screen travels between t and t + dt (px): render.mjs blends more captures when it is large */
  function probe(t) {
    const c = cam(t), pts = [];
    for (const P of PRINTS) { const p = printPose(P, t, c); pts.push(p && p.d < 3000 ? [p.x, p.y] : null, p && p.d < 3000 ? [p.x + p.s * P.w / 2, p.y] : null); }
    // the nearest cross lines still on the screen, on the ceiling and on the floor
    for (const [yy, dmin] of [[HALL.top, 1240], [HALL.bot, 850]]) {
      const i = Math.ceil((c.z + dmin) / STEP), q = proj(c, 0, yy, i * STEP);
      pts.push(q && span(t, S.cross[0], S.cross[1]) > 0 ? [q[0], q[1]] : null);
    }
    const R = wallRect(c); pts.push([R.x, R.y], [R.x + R.w, R.y + R.h]);
    return pts;
  }
  function motionPx(t, dt) {
    const a = probe(t), b = probe(t + dt); let m = 0;
    for (let i = 0; i < Math.min(a.length, b.length); i++) if (a[i] && b[i]) m = Math.max(m, Math.hypot(a[i][0] - b[i][0], a[i][1] - b[i][1]));
    return m;
  }

  /* ---------- load ---------- */
  const ready = (async () => {
    await Promise.all([`500 16px ${FONT_SANS}`, `700 16px ${FONT_SANS}`, `600 16px ${FONT_HAND}`].map(f => document.fonts.load(f, "ミラノDreamscape")));
    await Promise.all(Object.entries(PHOTOS).map(async ([id, p]) => { IMG[id] = await loadImage(p.file); }));
    for (const id of Object.keys(PHOTOS)) BLUR[id] = makeBackdrop(id);
    for (const P of PRINTS) CARD[P.id] = makeCard(P);
    window.GT_MISSING = Object.keys(PHOTOS).filter(id => !IMG[id]);
  })();
  ready.then(() => { window.GT_READY = true; }, e => { window.GT_ERROR = String(e && e.stack || e); });

  window.GT = { W, H, FPS, FRAMES, DUR, at, S, motionPx, ready, ZP, camZ };
  window.renderAt = renderAt;
})();
