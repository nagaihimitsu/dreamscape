/* Dreamscape Egypt opening: "up the Nile, one day of the sun" (15 s, 720x1280).
   Everything is drawn on one canvas from the time t alone: no timers, no CSS animation, no random numbers.
   window.renderAt(t) draws the moment t (seconds). render.mjs steps it at 30 fps and captures each frame.

   Story of the 15 seconds (bars of "Desert City", 86 BPM; one bar = 8 eighth notes = 2.79 s):
     bar 1  night: the Nile from the space station, a line of lights; the camera falls toward Cairo's light
     bar 2  morning at Giza: prints of the pyramids and the Sphinx land on frosted glass beside the Cairo mark
            then the Sphinx comes forward and one line of the Dream Stele is told (as the stele's claim)
     bar 3  noon in Cairo: the Nile from Cairo Tower, the court of Ibn Tulun; then the white line runs up the Nile
     bar 4  Luxor: sunset over the west bank, Luxor Temple at night, the morning at Deir el-Bahari
     bar 5  the line turns back north (the way home), the camera draws back to the whole river, the title lands
   Colours: white and greys only for everything drawn; the colour comes from the photographs (docs/14). */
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
    iss: { end: at(8.5), fade: [at(6.5), at(8.5)] },       // the photo from space gives way to the map
    map: [at(6.5), at(8)],
    dream: { focus: at(10), line1: at(10.5), line2: at(12.5), out: at(15.5) },
    travel: [at(19), at(24)],                                // the line runs up the Nile, Cairo to Luxor
    home: [at(29), at(32)],                                  // the line turns back north while the camera draws back
    title: [at(30.5), at(32)],
  };

  /* ---------- photographs (src/photos; prepare_photos.py makes them). A missing file is drawn as a grey card ---------- */
  const PHOTOS = {
    iss:       { file: "photos/iss_nile_night.jpg",      aspect: 1185 / 2107 },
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

  /* ---------- camera: screen = (world - c) * s + a ---------- */
  const VIEW = {
    cairo: { c: CITY.cairo.w, s: 3, a: [380, 250] },   // x >= 376: the photo from space still covers the right edge when it arrives here
    luxor: { c: CITY.luxor.w, s: 3, a: [430, 250] },
    whole: { c: [-17, 300], s: 1, a: [360, 470] },
  };
  const mixView = (A, B, u) => ({ c: [lerp(A.c[0], B.c[0], u), lerp(A.c[1], B.c[1], u)], s: Math.exp(lerp(Math.log(A.s), Math.log(B.s), u)), a: [lerp(A.a[0], B.a[0], u), lerp(A.a[1], B.a[1], u)] });
  const travelEase = u => ioCubic(u);
  function camera(t) {
    const drift = [0, 4 * Math.sin(t * 0.5)];             // a breath of movement while the camera waits
    if (t < S.travel[0]) { const v = VIEW.cairo; return { c: [v.c[0] + drift[0], v.c[1] + drift[1] + 3 * t], s: v.s, a: v.a }; }
    if (t < S.travel[1]) {
      const u = travelEase(span(t, S.travel[0], S.travel[1]));
      const head = pointAt(u), dip = Math.sin(Math.PI * u);
      return { c: head, s: 3 * (1 - 0.38 * dip), a: [lerp(VIEW.cairo.a[0], VIEW.luxor.a[0], u), 250 + 330 * dip] };
    }
    const lux = { c: [VIEW.luxor.c[0], VIEW.luxor.c[1] + drift[1] + 3 * (t - S.travel[1])], s: 3, a: VIEW.luxor.a };
    if (t < S.home[0]) return lux;
    return mixView(lux, VIEW.whole, ioCubic(span(t, S.home[0], S.home[1])));
  }
  const toScreen = (cam, w) => [(w[0] - cam.c[0]) * cam.s + cam.a[0], (w[1] - cam.c[1]) * cam.s + cam.a[1]];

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
    ctx.fillStyle = "rgba(12,12,12,0.42)"; ctx.fillRect(0, 0, W, H);            // smoked glass
    const v = ctx.createRadialGradient(W / 2, H * 0.46, H * 0.3, W / 2, H * 0.46, H * 0.78);
    v.addColorStop(0, "rgba(0,0,0,0)"); v.addColorStop(1, "rgba(0,0,0,0.45)");
    ctx.fillStyle = v; ctx.fillRect(0, 0, W, H);
  }

  const ISS_ZOOM = 1.7;                                    // the photo is grainy (a night shot from orbit): do not go closer
  function drawISS(t) {
    const im = IMG.iss; if (!im || t > S.iss.end) return;
    const a = 1 - ioSine(span(t, S.iss.fade[0], S.iss.fade[1])); if (a <= 0) return;
    const iw = im.naturalWidth, ih = im.naturalHeight, k0 = Math.max(W / iw, H / ih);
    const u = ioSine(span(t, 0, at(8))), k = k0 * Math.pow(ISS_ZOOM, u);
    const cairo = [iw * 0.719, ih * 0.406];                 // the brightest point of the crop: Cairo (prepare_photos.py)
    const P = [lerp(iw / 2, cairo[0], u), lerp(ih / 2, cairo[1], u)], Qs = [lerp(W / 2, VIEW.cairo.a[0], u), lerp(H / 2, VIEW.cairo.a[1], u)];
    ctx.globalAlpha = a;
    ctx.drawImage(im, Qs[0] - P[0] * k, Qs[1] - P[1] * k, iw * k, ih * k);
    ctx.globalAlpha = 1;
  }

  function strokePath(pts, cam) {
    ctx.beginPath();
    pts.forEach((p, i) => { const [x, y] = toScreen(cam, p); i ? ctx.lineTo(x, y) : ctx.moveTo(x, y); });
    ctx.stroke();
  }
  function pathTo(p) {                                     // the river from Cairo up to the share p
    const out = [NILE[0]]; let d = clamp(p) * LEN;
    for (let i = 0; i < SEG.length && d > 0; i++) { if (d >= SEG[i]) { out.push(NILE[i + 1]); d -= SEG[i]; } else { out.push(pointAt(p)); d = 0; } }
    return out;
  }
  function offsetPath(pts, cam, off) {                     // the same path in screen space, moved sideways by off px (the way home)
    const sp = pts.map(p => toScreen(cam, p));
    return sp.map((p, i) => {
      const a = sp[Math.max(0, i - 1)], b = sp[Math.min(sp.length - 1, i + 1)], dx = b[0] - a[0], dy = b[1] - a[1], l = Math.hypot(dx, dy) || 1;
      return [p[0] - dy / l * off, p[1] + dx / l * off];
    });
  }

  function drawMap(t, cam) {
    const a = ioSine(span(t, S.map[0], S.map[1])); if (a <= 0) return;
    ctx.save(); ctx.globalAlpha = a;
    // latitude lines with their degrees at the left edge
    ctx.font = `500 16px ${FONT_SANS}`; ctx.textBaseline = "bottom"; ctx.textAlign = "right";
    for (let lat = 31; lat >= 25; lat--) {
      const y = toScreen(cam, proj(lat, LON0))[1]; if (y < -20 || y > H + 20) continue;
      ctx.fillStyle = "rgba(255,255,255,0.10)"; ctx.fillRect(0, Math.round(y), W, 1);
      ctx.fillStyle = "rgba(255,255,255,0.42)"; ctx.fillText(`${lat}°N`, W - 22, y - 6);
    }
    // the whole river, faint and dotted: the way ahead
    ctx.lineCap = "round"; ctx.lineJoin = "round";
    ctx.setLineDash([2, 7]); ctx.strokeStyle = "rgba(255,255,255,0.32)"; ctx.lineWidth = 2; strokePath(NILE, cam); ctx.setLineDash([]);
    // the way travelled: a white line with a soft glow
    const p = ioCubic(span(t, S.travel[0], S.travel[1]));
    if (p > 0) {
      ctx.shadowColor = "rgba(255,255,255,0.7)"; ctx.shadowBlur = 10;
      ctx.strokeStyle = "#ffffff"; ctx.lineWidth = 3.2; strokePath(pathTo(p), cam); ctx.shadowBlur = 0;
      if (p < 1) { const [hx, hy] = toScreen(cam, pointAt(p)); ctx.fillStyle = "#fff"; ctx.beginPath(); ctx.arc(hx, hy, 5.5, 0, 7); ctx.fill(); }
    }
    // the way home: from Luxor back north, dashed, beside the first line
    const q = ioCubic(span(t, S.home[0] + 0.15, S.home[1]));
    if (q > 0) {
      const back = pathTo(1).slice().reverse(), lenBack = [];
      let acc = 0; for (let i = 0; i < back.length; i++) { if (i) acc += Math.hypot(back[i][0] - back[i - 1][0], back[i][1] - back[i - 1][1]); lenBack.push(acc); }
      const upto = q * acc, pts = [back[0]];
      for (let i = 1; i < back.length; i++) { if (lenBack[i] <= upto) pts.push(back[i]); else { const u = (upto - lenBack[i - 1]) / (lenBack[i] - lenBack[i - 1]); pts.push([lerp(back[i - 1][0], back[i][0], u), lerp(back[i - 1][1], back[i][1], u)]); break; } }
      const sp = offsetPath(pts, cam, 9);
      ctx.setLineDash([9, 7]); ctx.strokeStyle = "rgba(255,255,255,0.78)"; ctx.lineWidth = 2.2;
      ctx.beginPath(); sp.forEach(([x, y], i) => i ? ctx.lineTo(x, y) : ctx.moveTo(x, y)); ctx.stroke(); ctx.setLineDash([]);
    }
    // the two cities
    for (const key of ["cairo", "luxor"]) {
      const C = CITY[key], [x, y] = toScreen(cam, C.w);
      const reached = key === "cairo" ? 1 : clamp((p - 0.985) / 0.015);
      ctx.fillStyle = "rgba(255,255,255,0.18)"; ctx.beginPath(); ctx.arc(x, y, 15, 0, 7); ctx.fill();
      ctx.strokeStyle = "rgba(255,255,255,0.9)"; ctx.lineWidth = 2; ctx.beginPath(); ctx.arc(x, y, 9, 0, 7); ctx.stroke();
      ctx.fillStyle = `rgba(255,255,255,${0.35 + 0.65 * reached})`; ctx.beginPath(); ctx.arc(x, y, 5, 0, 7); ctx.fill();
      const lx = x + 24 * C.side, al = C.side > 0 ? "left" : "right";
      ctx.textAlign = al; ctx.textBaseline = "alphabetic";
      ctx.fillStyle = "rgba(255,255,255,0.95)"; ctx.font = `700 24px ${FONT_SANS}`; ctx.letterSpacing = "3px"; ctx.fillText(C.en, lx, y - 2);
      ctx.fillStyle = "rgba(255,255,255,0.72)"; ctx.font = `500 16px ${FONT_SANS}`; ctx.letterSpacing = "1px"; ctx.fillText(C.ja, lx, y + 22);
      ctx.letterSpacing = "0px";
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
      ctx.restore();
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
    ctx.strokeStyle = "rgba(255,255,255,0.38)"; ctx.lineWidth = 1; ctx.beginPath(); ctx.roundRect(x + 0.5, y + 0.5, w - 1, h - 1, r); ctx.stroke();
    ctx.textAlign = "center"; ctx.textBaseline = "alphabetic"; ctx.fillStyle = "#ffffff";
    ctx.font = `500 54px ${FONT_SANS}`; ctx.letterSpacing = `${lerp(10, 2, outCubic(u))}px`; ctx.fillText("Dreamscape", W / 2, y + 74);
    ctx.fillStyle = "rgba(255,255,255,0.72)"; ctx.font = `500 16px ${FONT_SANS}`; ctx.letterSpacing = "9px"; ctx.fillText("旅の余白", W / 2 + 4.5, y + 104);
    ctx.fillStyle = "rgba(255,255,255,0.45)"; ctx.fillRect(W / 2 - 120 * a, y + 126, 240 * a, 1);
    ctx.fillStyle = "rgba(255,255,255,0.82)"; ctx.font = `500 20px ${FONT_SANS}`; ctx.letterSpacing = "2px"; ctx.fillText("カイロ・ギザ ⇄ ルクソール", W / 2, y + 168);
    ctx.fillStyle = "#ffffff"; ctx.font = `700 46px ${FONT_SANS}`; ctx.letterSpacing = "6px"; ctx.fillText("エジプト編", W / 2 + 3, y + 226);
    ctx.restore(); ctx.letterSpacing = "0px";
  }

  /* ---------- one frame ---------- */
  function renderAt(t) {
    t = clamp(t, 0, DUR);
    const cam = camera(t);
    ctx.setTransform(1, 0, 0, 1, 0, 0); ctx.globalAlpha = 1; ctx.filter = "none";
    ctx.fillStyle = "#000"; ctx.fillRect(0, 0, W, H);
    drawBackdrop(t);
    drawMap(t, cam);
    drawISS(t);
    drawPrints(t);
    drawDream(t);
    drawTitle(t);
    const fade = 1 - span(t, S.fadeIn[0], S.fadeIn[1]);
    if (fade > 0) { ctx.fillStyle = `rgba(0,0,0,${fade})`; ctx.fillRect(0, 0, W, H); }
  }

  /* how far anything on screen travels between t and t + dt (px): render.mjs blends more captures when it is large */
  function probe(t) {
    const cam = camera(t), pts = [toScreen(cam, CITY.cairo.w), toScreen(cam, CITY.luxor.w), toScreen(cam, pointAt(ioCubic(span(t, S.travel[0], S.travel[1]))))];
    for (const P of PRINTS) { const p = printPose(P, t); if (p) pts.push([p.x, p.y], [p.x + Math.cos(p.rot * Math.PI / 180) * p.s * P.w / 2, p.y + Math.sin(p.rot * Math.PI / 180) * p.s * P.w / 2]); else pts.push(null); }
    if (t < S.iss.end) { const u = ioSine(span(t, 0, at(8))); pts.push([u * 300, Math.pow(ISS_ZOOM, u) * 300]); }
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
    for (const id of Object.keys(PHOTOS)) if (id !== "iss") BLUR[id] = makeBackdrop(id);
    for (const P of PRINTS) CARD[P.id] = makeCard(P);
    window.GT_MISSING = Object.keys(PHOTOS).filter(id => !IMG[id]);
  })();
  ready.then(() => { window.GT_READY = true; }, e => { window.GT_ERROR = String(e && e.stack || e); });

  window.GT = { W, H, FPS, FRAMES, DUR, at, S, motionPx, ready };
  window.renderAt = renderAt;
})();
