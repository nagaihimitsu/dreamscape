"""The heroine's drawings at the rig's pixels (2026-11-29; LIVE_PORTRAIT_GUIDE.md 1.).

Her still pictures (authoring/characters/heroine/<outfit>/standing_01/*.png) and the drawn layers of her moving picture
are kept and served at twice the pixels of the moving picture's rig (2048 x 3072 for a rig of 1024 x 1536), made by
upscale-2x.py. The rig, the layers' rectangles and the scripts in this folder stay at the rig's pixels: a script reads a
drawing through `at_rig` (or `at_size` for a part), which gives it at those pixels whichever size is on disk.
"""
from pathlib import Path
from PIL import Image

RIG = (1024, 1536)  # default_01's standing_01 rig (rig.json `image`)
# default_01's neutral picture as drawn at the rig's pixels (before the 2x upscale): the reference every outfit is lined
# up with and gets its head from (new-costume.py, add-costume.py). Not a downscale of the kept 2x picture: lining up
# with SIFT on so few points (about 10) moved with it (kurta_01: rotation 0.77 -> 0.97 deg), so outfits made again would
# not match the ones made before.
RIG_SOURCE = Path(__file__).resolve().parent / 'rig-source.png'


def at_size(path, size):
    """The picture at `path` as an image of `size` (width, height): as it is, or brought down from a finer drawing."""
    image = Image.open(path)
    if image.size == tuple(size):
        return image
    if image.width % size[0] or image.height % size[1] or image.width // size[0] != image.height // size[1]:
        raise SystemExit(f'{path}: {image.width} x {image.height} is not {size[0]} x {size[1]} or a whole multiple of it')
    return image.convert('RGBA').resize(tuple(size), Image.LANCZOS)


def at_rig(path):
    """A whole standing picture (the canvas of the pose) at the rig's pixels."""
    return at_size(path, RIG)


if __name__ == '__main__':
    # A copy of a standing picture at the rig's pixels, for the tools that work there (Mesh Avatar Studio's
    # new-project.py): uv run --with pillow python rig_pixels.py <picture.png> <copy.png>
    import sys
    if len(sys.argv) != 3:
        raise SystemExit('usage: rig_pixels.py <picture.png> <copy at the rig\'s pixels.png>')
    at_rig(sys.argv[1]).save(sys.argv[2], optimize=True)
