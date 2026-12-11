"""Clean the chroma-key fringe off a standing picture whose background was already removed.

usage: python3 -I clean_edges.py <key: green|magenta> <in.png> <out.png>

The pictures were made on a solid magenta (#FF00FF) or chartreuse (#7FFF00) background and cut out before they
reached us; a rim of the key colour stays on the hair, fingers and hems, and between the strands of hair or the awns
of wheat it goes a few pixels deeper. Only the edge is touched:
- within RIM px of a transparent pixel, half-transparent pixels and opaque ones that lean to the key colour;
- within DEEP px, pixels that lean to the key colour clearly more than the colour inside them (so the pink between
  the awns goes, while a pink stripe on a white cloth stays);
take the colour of the nearest clean opaque pixels (defringe; a loose hair takes the colour of the head it came from).
A rim pixel that is mostly key colour also fades out. A pixel farther than SPREAD px from any clean pixel only has the
key colour pulled out (despill, as in the India journey's minigame-parts/cut_sheet.py). Deeper inside the figure
nothing changes, so a red scarf on green or a green apron on magenta stays as drawn.
"""
import sys

import numpy as np
from PIL import Image

RIM, DEEP = 3, 8
# tint: how far the pixel leans to the key colour against the mean of the other two channels (it catches a mix with
# the key colour: magenta over wheat turns pink, chartreuse over black hair turns olive). An opaque rim pixel above
# TINTED is recoloured; a deeper edge pixel is recoloured when its tint is over the tint of the colour inside it by
# more than CLEARER.
TINTED, CLEARER = 20.0, 40.0
# keyness: how far the pixel leans to the key colour against the nearer other channel (only a strong key colour
# scores high, so a red sleeve on magenta stays); at or below LO a rim pixel keeps its alpha, at or above HI it is
# cleared.
LO, HI = 40.0, 140.0
# How far (px) the clean colours spread, across gaps too (a loose hair).
SPREAD = 48


def erode(mask: np.ndarray, steps: int) -> np.ndarray:
    """Shrink the mask by one pixel per step (4-neighbour); outside the picture counts as empty."""
    for _ in range(steps):
        padded = np.pad(mask, 1, constant_values=False)
        mask = mask & padded[:-2, 1:-1] & padded[2:, 1:-1] & padded[1:-1, :-2] & padded[1:-1, 2:]
    return mask


def spread(rgb: np.ndarray, known: np.ndarray, wanted: np.ndarray, steps: int) -> tuple[np.ndarray, np.ndarray]:
    """Grow the known colours outward one pixel per step (mean of the known 8 neighbours) until every wanted pixel has
    one or the steps run out; returns the grown colours and which pixels have one."""
    rgb, known = rgb.copy(), known.copy()
    height, width = known.shape
    for _ in range(steps):
        if not (wanted & ~known).any():
            break
        padded_rgb = np.pad(rgb * known[..., None], ((1, 1), (1, 1), (0, 0)))
        padded_known = np.pad(known, 1, constant_values=False).astype(np.float32)
        total = np.zeros_like(rgb)
        count = np.zeros(known.shape, np.float32)
        for dy in (0, 1, 2):
            for dx in (0, 1, 2):
                if dy == 1 and dx == 1:
                    continue
                total += padded_rgb[dy:dy + height, dx:dx + width]
                count += padded_known[dy:dy + height, dx:dx + width]
        filled = ~known & (count > 0)
        rgb[filled] = total[filled] / count[filled][:, None]
        known = known | filled
    return rgb, known


def tint_of(rgb: np.ndarray, key: str) -> np.ndarray:
    r, g, b = rgb[..., 0], rgb[..., 1], rgb[..., 2]
    return g - (r + b) / 2 if key == "green" else (r + b) / 2 - g


key, source, target = sys.argv[1], sys.argv[2], sys.argv[3]
if key not in ("green", "magenta"):
    sys.exit("key must be green or magenta")

rgba = np.asarray(Image.open(source).convert("RGBA")).astype(np.float32)
rgb, a = rgba[..., :3], rgba[..., 3]
r, g, b = rgb[..., 0], rgb[..., 1], rgb[..., 2]
tint = tint_of(rgb, key)
keyness = g - np.maximum(r, b) if key == "green" else np.minimum(r, b) - g

seen = a >= 8
rim = seen & ~erode(seen, RIM)
edge = seen & ~erode(seen, DEEP)
faint = (a > 0) & ~seen

# The colour inside: grown from the pixels deeper than the edge band.
inside, _ = spread(rgb, seen & ~edge, edge, SPREAD)
wanted = faint | (rim & ((a < 250) | (tint > TINTED))) | (edge & (tint - tint_of(inside, key) > CLEARER))
clean = (a >= 250) & ~wanted

grown, reached = spread(rgb, clean, wanted & seen, SPREAD)
out_rgb = np.where((wanted & reached)[..., None], grown, rgb)
left = wanted & ~reached
if key == "green":
    out_rgb[..., 1] = np.where(left, np.minimum(g, np.maximum(r, b)), out_rgb[..., 1])
else:
    pull = np.clip(np.minimum(r, b) - g, 0.0, None)
    out_rgb[..., 0] = np.where(left, r - pull, out_rgb[..., 0])
    out_rgb[..., 2] = np.where(left, b - pull, out_rgb[..., 2])

fade = np.clip((HI - keyness) / (HI - LO), 0.0, 1.0)
out_a = np.where(rim, a * fade, a)

out = np.dstack([out_rgb, out_a])
Image.fromarray(np.clip(np.rint(out), 0, 255).astype(np.uint8), "RGBA").save(target, optimize=True)
