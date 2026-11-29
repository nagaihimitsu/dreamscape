"""Bring the heroine's drawings to twice the rig's pixels with an anime upscaler (2026-11-29; LIVE_PORTRAIT_GUIDE.md 1.).

Her pictures are drawn and made at the rig's pixels (1024 x 1536: the outfit picture, add-costume.py, the face scripts),
and kept and served at twice those (2048 x 3072): a phone at 3x shows her about 2,900 px tall in a talk, and 1536 px
stretched that far looked soft. This makes the finer copies in place, with waifu2x (nagadomi/nunif, MIT; the
swin_unet/art 2x model as ONNX from huggingface.co/deepghs/waifu2x_onnx, downloaded once into ~/.cache/dreamscape/waifu2x
and checked by its SHA-256). A plain resize adds no detail; the upscaler redraws the lines sharp at the new size.

A file is upscaled only while it is still at the rig's pixels (its rectangle in layers.json / sprites.json, or the whole
canvas), so running this again does nothing to what is already done. It works on the lossless originals (PNG), which
lie below authoring/ at the served paths (public/assets/X -> authoring/X); npm run images:optimize -- --write then makes
the served WebP from them:
  --originals DIR   every PNG in DIR at the rig's canvas size (an outfit's still pictures, authoring/…/standing_01/)
  --avatar DIR      a moving picture's served folder (public/assets/…/avatar/): the originals of built/base and its eye
                    layers (by built/layers.json), and of its own face drawings (by built/sprites/sprites.json) if it
                    has them. hairmask.png, served as it is, stays: it is never drawn.
  --face DIR        a shared face folder as served (its sprites.json), e.g. public/assets/characters/heroine/face/standing_01/
The JSON files are not changed: the rig, the rectangles and the meshes stay at the rig's pixels (mesh-avatar
0.8.0-dreamscape.4 draws the finer pictures over them).

  uv run --with pillow --with numpy --with onnxruntime python \\
    authoring/characters/heroine/default_01/mesh_avatar/upscale-2x.py --originals <dir> --avatar <dir> --face <dir>

On a CPU a standing picture takes about 40 s (only the parts of it that are not transparent are run).
"""
import argparse, hashlib, json, os, sys, urllib.request
from pathlib import Path
import numpy as np
from PIL import Image
import onnxruntime as ort

sys.path.insert(0, str(Path(__file__).resolve().parent))
from rig_pixels import RIG  # noqa: E402

ROOT = Path(__file__).resolve().parents[5]  # the repository (this file is authoring/characters/heroine/default_01/mesh_avatar/)


def original_of(served):
    """The lossless original of a served drawing: public/assets/X.webp -> authoring/X.png."""
    relative = served.resolve().relative_to(ROOT / 'public/assets')
    return (ROOT / 'authoring' / relative).with_suffix('.png')

MODEL_BASE = 'https://huggingface.co/deepghs/waifu2x_onnx/resolve/main/20250502/onnx_models/'
MODELS = {
    'swin_unet/art/scale2x.onnx': '581a69575295f5e082531b1ce6974dc27977576601b1d15c4c89d69b48c6ebef',
    'utils/alpha_border_padding.onnx': 'a484c5ecb9072e8732262ed40b77ab45d5c5d393b77694111d0fe1c30dc7e2a2',
}
CACHE = Path(os.environ.get('XDG_CACHE_HOME', Path.home() / '.cache')) / 'dreamscape/waifu2x/20250502'
TILE = 256          # the model's input tile, its border included
BORDER = 8          # input pixels the model uses up on each side of a tile
STEP = TILE - 2 * BORDER


def model(name):
    """The ONNX model `name`, downloaded once and checked."""
    file = CACHE / name
    if not file.exists():
        file.parent.mkdir(parents=True, exist_ok=True)
        print(f'downloading {name}', flush=True)
        with urllib.request.urlopen(MODEL_BASE + name) as response:
            data = response.read()
        file.write_bytes(data)
    if hashlib.sha256(file.read_bytes()).hexdigest() != MODELS[name]:
        file.unlink()
        raise SystemExit(f'{name}: the downloaded model is not the expected one (SHA-256); run again or check {MODEL_BASE}')
    options = ort.SessionOptions()
    return ort.InferenceSession(str(file), options, providers=['CPUExecutionProvider'])


class Upscaler:
    def __init__(self):
        self.net = model('swin_unet/art/scale2x.onnx')
        self.padder = model('utils/alpha_border_padding.onnx')

    def tiles(self, planes, wanted):
        """planes (3, H, W) in 0..1 at 2x, run only on the tiles near `wanted` (H, W bool)."""
        _, h, w = planes.shape
        ph, pw = (-h) % STEP, (-w) % STEP
        mode = 'reflect' if min(h, w) > BORDER + 1 else 'edge'
        padded = np.pad(planes, ((0, 0), (BORDER, BORDER + ph), (BORDER, BORDER + pw)), mode=mode)
        wanted = np.pad(wanted, ((0, ph), (0, pw)))
        out = np.zeros((3, 2 * (h + ph), 2 * (w + pw)), np.float32)
        name = self.net.get_inputs()[0].name
        for y in range(0, h + ph, STEP):
            for x in range(0, w + pw, STEP):
                if not wanted[max(0, y - BORDER):y + STEP + BORDER, max(0, x - BORDER):x + STEP + BORDER].any():
                    continue
                tile = padded[:, y:y + TILE, x:x + TILE][None]
                out[:, 2 * y:2 * (y + STEP), 2 * x:2 * (x + STEP)] = self.net.run(None, {name: tile})[0][0]
        return np.clip(out[:, :2 * h, :2 * w], 0, 1)

    def image(self, image):
        """`image` (RGBA) at twice its size. The colours under transparent pixels are first carried out from the edge
        of the drawing (so no dark fringe comes in); the alpha is upscaled by the same model, so edges stay sharp."""
        if min(image.size) < 8:
            return image.resize((image.width * 2, image.height * 2), Image.NEAREST)
        rgba = np.asarray(image.convert('RGBA'), np.float32) / 255
        rgb, alpha = np.ascontiguousarray(rgba[..., :3].transpose(2, 0, 1)), rgba[..., 3]
        visible = alpha > 0
        if alpha.min() < 1:
            rgb = self.padder.run(None, {'rgb': rgb, 'alpha': alpha[None], 'offset': np.array(32, np.int64)})[0].astype(np.float32)
        colour = self.tiles(rgb, visible)
        alpha2 = self.tiles(np.stack([alpha] * 3), visible).mean(0) if alpha.min() < 1 else np.ones(colour.shape[1:], np.float32)
        alpha2[alpha2 < 1.5 / 255] = 0
        pixels = np.dstack([np.round(colour.transpose(1, 2, 0) * 255), np.round(alpha2 * 255)]).astype(np.uint8)
        return Image.fromarray(pixels, 'RGBA')

    def file(self, path, size):
        """Upscale the PNG at `path` in place if it is still `size` (its rig-pixel size); True if it did."""
        image = Image.open(path)
        if image.size == (2 * size[0], 2 * size[1]):
            return False
        if image.size != tuple(size):
            raise SystemExit(f'{path}: {image.width} x {image.height}; expected {size[0]} x {size[1]} (or twice that)')
        finer = self.image(image)
        temporary = path.with_suffix('.upscaling.png')
        finer.save(temporary, optimize=True)
        temporary.replace(path)
        print(f'{path}: {size[0]} x {size[1]} -> {finer.width} x {finer.height}', flush=True)
        return True


def sheet(folder, file):
    """The rectangles of a sprites.json / layers.json: {name: (w, h)}."""
    layers = json.loads((folder / file).read_text())['layers']
    return {name: (rect[2], rect[3]) for name, rect in layers.items()}


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--originals', action='append', default=[], type=Path, help='a folder of still pictures (PNG)')
    ap.add_argument('--avatar', action='append', default=[], type=Path, help="a moving picture's folder")
    ap.add_argument('--face', action='append', default=[], type=Path, help='a shared face folder')
    args = ap.parse_args()
    if not (args.originals or args.avatar or args.face):
        ap.error('give --originals, --avatar or --face')
    jobs = []
    for folder in args.originals:
        jobs += [(file, RIG) for file in sorted(folder.glob('*.png'))]
    for folder in args.avatar:
        built = folder / 'built'
        jobs.append((original_of(built / 'base.webp'), RIG))
        jobs += [(original_of(built / f'{name}.webp'), size) for name, size in sheet(built, 'layers.json').items()]
        if (built / 'sprites/sprites.json').exists():
            jobs += [(original_of(built / 'sprites' / f'{name}.webp'), size) for name, size in sheet(built / 'sprites', 'sprites.json').items()]
    for folder in args.face:
        jobs += [(original_of(folder / f'{name}.webp'), size) for name, size in sheet(folder, 'sprites.json').items()]
    upscaler = Upscaler()
    done = sum(upscaler.file(path, size) for path, size in jobs)
    print(f'{done} of {len(jobs)} pictures upscaled (the rest were already at twice the rig\'s pixels)')


if __name__ == '__main__':
    main()
