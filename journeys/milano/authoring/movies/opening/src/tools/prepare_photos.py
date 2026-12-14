#!/usr/bin/env python3
"""Cuts the photos of the movie and writes them to src/photos/.

Run (from the repository root):
    python3 -I journeys/milano/authoring/movies/opening/src/tools/prepare_photos.py

Reads the original files from photos/ beside src/ (not kept in Git; where each comes from is in sources.json and
in the table below), crops them, scales them and writes JPEG (quality 88, sRGB) to src/photos/<name>.jpg.
A photo whose original is not in photos/ is skipped: the movie then draws a grey card in its place.
Needs Pillow.
"""
import io
from pathlib import Path

from PIL import Image, ImageCms

ROOT = Path(__file__).resolve().parent.parent.parent
SRC = ROOT / "photos"
OUT = ROOT / "src" / "photos"

# name in the movie: (original file in photos/, crop box as shares of the original (left, top, right, bottom), width)
PHOTOS = {
    # the game's photos (journeys/milano/content/cities/milano/photos/tourism/milano/, served at assets/tourism/milano/), CC0, CC BY and public domain
    "galleria":    ("galleria.webp", (0.06, 0.0, 0.94, 0.885), 1000),        # 4:3, the shop names at both edges left out
    "la_scala":    ("la_scala.webp", (0.02, 0.0, 0.98, 1.0), 1000),          # 3:2
    "last_supper": ("last_supper.webp", (0.0, 0.0, 1.0, 1.0), 2000),         # whole, as it is the far wall of the hall
    # Wikimedia Commons, the 1920px versions (sources.json)
    "duomo":       ("duomo_facade.jpg", (0.0, 0.0, 1.0, 0.9916), 1000),      # 3:2
    "castello":    ("castello.jpg", (0.0, 0.06, 1.0, 0.9489), 1000),         # 3:2
    "san_satiro":  ("san_satiro_interior.jpg", (0.0, 0.0, 1.0, 1.0), 1000),  # 4:3
    "navigli":     ("navigli.jpg", (0.0, 0.0, 1.0, 0.9346), 1000),      # 3:2, the bottom of the water cut
}
SRGB = ImageCms.createProfile("sRGB")


def to_srgb(im):
    icc = im.info.get("icc_profile")
    im = im.convert("RGB")
    if icc:
        src = ImageCms.ImageCmsProfile(io.BytesIO(icc))
        if "sRGB" not in (ImageCms.getProfileDescription(src) or ""):
            im = ImageCms.profileToProfile(im, src, SRGB, outputMode="RGB")
    return im


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    for name, (file, (l, t, r, b), width) in PHOTOS.items():
        path = SRC / file
        if not path.exists():
            print(f"skip  {name}: {path.relative_to(ROOT)} is not there (the movie draws a grey card)")
            continue
        im = to_srgb(Image.open(path))
        w, h = im.size
        im = im.crop((round(l * w), round(t * h), round(r * w), round(b * h)))
        if im.width > width:
            im = im.resize((width, round(im.height * width / im.width)), Image.LANCZOS)
        out = OUT / f"{name}.jpg"
        im.save(out, quality=88, optimize=True, progressive=False)
        print(f"wrote {out.relative_to(ROOT)}  {im.width}x{im.height}  {out.stat().st_size} bytes")


if __name__ == "__main__":
    main()
