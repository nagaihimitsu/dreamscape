#!/usr/bin/env python3
"""Subsets the three fonts the movie draws with, keeping only the characters js/movie.js uses.

Run (from the repository root):
    python3 -I journeys/milano/authoring/movies/opening/src/tools/make_fonts.py <folder with the @fontsource files>

The folder must hold the files/ folders of the npm packages, unchanged (`npm pack @fontsource/noto-sans-jp@5.3.1`
and `npm pack @fontsource/klee-one@5.3.1`): all noto-sans-jp-*-500-normal.woff2, noto-sans-jp-*-700-normal.woff2 and
klee-one-*-600-normal.woff2. The packages cut each font into many pieces by character; the tool takes, for each
character, the first piece that has it (the latin and japanese pieces first), and merges those pieces into one file.
Writes src/fonts/noto-sans-jp-500-subset.woff2, noto-sans-jp-700-subset.woff2 and klee-one-600-subset.woff2.
Needs fontTools and brotli (pip install fonttools brotli). The fonts stay under the SIL Open Font License 1.1.
"""
import re
import sys
from pathlib import Path

from fontTools import subset
from fontTools.merge import Merger
from fontTools.ttLib import TTFont

SRC = Path(__file__).resolve().parent.parent
OUT = SRC / "fonts"


def used_chars():
    text = (SRC / "js" / "movie.js").read_text(encoding="utf-8")
    strings = re.findall(r'"([^"\n]*)"', text)
    chars = set("".join(strings)) | set("0123456789°N ")
    return "".join(sorted(c for c in chars if c.isprintable()))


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
    print(f"{out.name}: {out.stat().st_size} bytes, {len(chars)} characters from {len(tmp)} pieces")


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    src = Path(sys.argv[1])
    chars = used_chars()
    build(list(src.glob("noto-sans-jp-*-500-normal.woff2")), OUT / "noto-sans-jp-500-subset.woff2", chars)
    build(list(src.glob("noto-sans-jp-*-700-normal.woff2")), OUT / "noto-sans-jp-700-subset.woff2", chars)
    build(list(src.glob("klee-one-*-600-normal.woff2")), OUT / "klee-one-600-subset.woff2", chars)


if __name__ == "__main__":
    main()
