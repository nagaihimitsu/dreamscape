#!/usr/bin/env python3
"""Cuts the photos of the movie and writes them to src/photos/.

Run (from the repository root):
    python3 -I authoring/journeys/egypt/movies/opening/src/tools/prepare_photos.py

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
    # NASA ISS025-E-9858 (4256x2913): the Nile at night; a 9:16 cut of the valley and the delta, the frame of the window left out
    "iss_nile_night":         ("ISS025-E-9858.JPG", (1362 / 4256, 681 / 2913, 2547 / 4256, 2788 / 2913), 1185),
    # the game's photos (content/journeys/egypt/public/assets/tourism/egypt/), CC BY
    "cairo_nile":             ("cairo_tower.webp", (0.0, 0.0, 1.0, 1.0), 1000),
    "cairo_ibn_tulun":        ("cairo_ibn_tulun.webp", (0.0, 0.0, 1.0, 1.0), 1000),
    "luxor_hatshepsut":       ("luxor_hatshepsut.webp", (0.0, 0.0, 1.0, 1.0), 1000),
    # Wikimedia Commons, the 1920px versions (sources.json)
    "giza_pyramids":          ("giza_pyramids.jpg", (0.0, 0.111, 1.0, 1.0), 1000),            # the sky cut down to 3:2
    "giza_sphinx":            ("giza_sphinx.jpg", (0.0, 0.0, 0.93, 1.0), 1000),               # 3:2, the Sphinx's face kept on the left
    "luxor_west_bank_sunset": ("luxor_west_bank_sunset.jpg", (0.0, 0.0, 1.0, 1.0), 1000),
    "luxor_temple_night":     ("luxor_temple_night.jpg", (0.0, 0.0, 0.86, 0.86), 1000),     # a visitor's silhouette at the right edge left out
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
