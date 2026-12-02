"""Cut a chroma-key sprite sheet (solid green or magenta background) into separate transparent parts.

usage: python3 -I cut_sheet.py <sheet> <out_dir> <key: green|magenta> [min_area]
Writes part_<n>.png (n in reading order: rows top to bottom, left to right) and a preview contact sheet.
"""
import sys
from pathlib import Path

import numpy as np
from PIL import Image
from scipy import ndimage

sheet, out_dir, key = sys.argv[1], Path(sys.argv[2]), sys.argv[3]
min_area = int(sys.argv[4]) if len(sys.argv) > 4 else 4000
out_dir.mkdir(parents=True, exist_ok=True)

rgb = np.asarray(Image.open(sheet).convert("RGB")).astype(np.float32)
r, g, b = rgb[..., 0], rgb[..., 1], rgb[..., 2]
if key == "green":
    keyness = g - np.maximum(r, b)          # how much greener than the other channels
else:
    keyness = np.minimum(r, b) - g          # magenta: red and blue over green

# Soft alpha: fully background above HI, fully object below LO.
LO, HI = 40.0, 120.0
alpha = np.clip((HI - keyness) / (HI - LO), 0.0, 1.0)

# Despill: pull the key colour out of the edge pixels.
out = rgb.copy()
if key == "green":
    limit = np.maximum(r, b)
    out[..., 1] = np.where(g > limit, limit + (g - limit) * 0.15, g)
else:
    spill = np.minimum(r, b) > g
    out[..., 0] = np.where(spill, np.minimum(r, g + (r - g) * 0.6), r)
    out[..., 2] = np.where(spill, np.minimum(b, g + (b - g) * 0.6), b)

solid = alpha > 0.5
# Inside a part (away from its edge) nothing is keyed out: a purple pigeon's neck on magenta, a green leaf on green.
# A hole of the pure key colour (the gap between an arm and the body) stays a hole.
holes = ndimage.binary_fill_holes(solid) & ~solid
solid = solid | (holes & (keyness < 150))
inside = ndimage.binary_erosion(solid, iterations=4)
alpha = np.where(inside, 1.0, alpha)
out = np.where(inside[..., None], rgb, out)
# Join close pieces of one part (a ponytail, a strap) before labelling.
joined = ndimage.binary_dilation(solid, iterations=12)
labels, count = ndimage.label(joined)
parts = []
for index, box in enumerate(ndimage.find_objects(labels), start=1):
    area = int((solid[box] & (labels[box] == index)).sum())
    if area < min_area:
        continue
    parts.append((box, index, area))

# Reading order: group into rows by vertical centre, then left to right.
parts.sort(key=lambda p: (p[0][0].start + p[0][0].stop) / 2)
rows, current = [], []
for part in parts:
    cy = (part[0][0].start + part[0][0].stop) / 2
    if current and cy - np.mean([(q[0][0].start + q[0][0].stop) / 2 for q in current]) > 220:
        rows.append(current)
        current = []
    current.append(part)
if current:
    rows.append(current)
ordered = [p for row in rows for p in sorted(row, key=lambda q: q[0][1].start)]

rgba = np.dstack([np.clip(out, 0, 255), alpha * 255]).astype(np.uint8)
PAD = 8
thumbs = []
for n, (box, index, area) in enumerate(ordered, start=1):
    ys, xs = box
    y0, y1 = max(ys.start - PAD, 0), min(ys.stop + PAD, rgba.shape[0])
    x0, x1 = max(xs.start - PAD, 0), min(xs.stop + PAD, rgba.shape[1])
    piece = rgba[y0:y1, x0:x1].copy()
    mine = labels[y0:y1, x0:x1] == index
    piece[..., 3] = np.where(mine, piece[..., 3], 0)
    image = Image.fromarray(piece, "RGBA")
    image = image.crop(image.getbbox())
    image.save(out_dir / f"part_{n:02d}.png")
    thumbs.append(image)
    print(f"part_{n:02d}: {image.size[0]}x{image.size[1]} at ({x0},{y0}) area {area}")

# Contact sheet on a checker so the cut edges show.
W = sum(t.width // 3 + 10 for t in thumbs) + 10
H = max(t.height // 3 for t in thumbs) + 20
board = Image.new("RGBA", (W, H), (255, 255, 255, 255))
cell = 16
for yy in range(0, H, cell):
    for xx in range(0, W, cell):
        if (xx // cell + yy // cell) % 2:
            board.paste((205, 205, 205, 255), (xx, yy, xx + cell, yy + cell))
x = 10
for t in thumbs:
    small = t.resize((t.width // 3, t.height // 3), Image.LANCZOS)
    board.alpha_composite(small, (x, 10))
    x += small.width + 10
board.convert("RGB").save(out_dir / "preview.png")
