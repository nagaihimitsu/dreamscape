#!/usr/bin/env python3
"""Subsets Noto Serif JP 700, keeping only the characters the movie draws with it (as in the Egypt and Milano movies).

Run (from the repository root):
    python3 -I journeys/golden_triangle/authoring/movies/opening/src/tools/make_fonts.py <folder with the @fontsource files>

The folder must hold the files/ folder of the npm package, unchanged (`npm pack @fontsource/noto-serif-jp@5.3.1`): all
noto-serif-jp-*-700-normal.woff2. The package cuts the font into many pieces by character; the tool takes, for each
character, the first piece that has it (the latin and japanese pieces first), and merges those pieces into one file.
The characters are those of "serif700" in make_glyphs.py, which holds the stamps' katakana too (js/stamp.js), so
make_glyphs.py can read its outlines from the subset. Writes src/fonts/noto-serif-jp-700-subset.woff2.
Needs fontTools and brotli (pip install fonttools brotli). The font stays under the SIL Open Font License 1.1.
"""
import sys
from pathlib import Path

from fontTools import subset
from fontTools.merge import Merger
from fontTools.ttLib import TTFont

TOOLS = Path(__file__).resolve().parent
SRC = TOOLS.parent
OUT = SRC / "fonts"
sys.path.insert(0, str(TOOLS))
from make_glyphs import FACES  # noqa: E402  (the characters each face shows)


def pick(files, chars):
    """the fewest pieces that hold every character (latin and japanese first, then the numbered pieces)"""
    order = sorted(files, key=lambda f: (0 if "-latin-" in f.name else 1 if "-japanese-" in f.name else 2, f.name))
    need = {ord(c) for c in chars if not c.isspace()}
    chosen = []
    for f in order:
        have = need & set(TTFont(f).getBestCmap())
        if have:
            chosen.append((f, "".join(chr(c) for c in sorted(have))))
            need -= have
        if not need:
            break
    if need:
        sys.exit(f"no glyph for {''.join(chr(c) for c in need)!r}")
    return chosen


def build(files, out, chars):
    tmp = []
    for i, (path, text) in enumerate(pick(files, chars)):
        f = TTFont(path)
        opts = subset.Options()
        opts.layout_features = ["*"]
        opts.name_IDs = ["*"]
        opts.notdef_outline = True
        s = subset.Subsetter(opts)
        s.populate(text=text + (" " if i == 0 else ""))
        s.subset(f)
        f.flavor = None
        t = OUT / f".tmp{i}.ttf"
        f.save(t)
        tmp.append(str(t))
    merged = Merger().merge(tmp) if len(tmp) > 1 else TTFont(tmp[0])
    merged.flavor = "woff2"
    merged.save(out)
    for p in tmp:
        Path(p).unlink()
    print(f"{out.name}: {out.stat().st_size} bytes, {len(set(chars))} characters from {len(tmp)} pieces")


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    src = Path(sys.argv[1])
    chars = "".join(sorted(set(FACES["serif700"][1])))
    build(list(src.glob("noto-serif-jp-*-700-normal.woff2")), OUT / "noto-serif-jp-700-subset.woff2", chars)


if __name__ == "__main__":
    main()
