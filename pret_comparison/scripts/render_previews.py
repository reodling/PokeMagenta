import os, re
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
PREVIEW_DIR = ROOT / "pret_comparison" / "previews"
PREVIEW_DIR.mkdir(parents=True, exist_ok=True)
os.chdir(ROOT)

# 1. Parse map dimensions (WIDTH, HEIGHT) from constants/map_constants.asm
dims = {}
mc = Path("constants/map_constants.asm").read_text()
for m in re.finditer(r"map_const\s+([A-Z0-9_]+),\s*(\d+),\s*(\d+)", mc):
    dims[m.group(1)] = (int(m.group(2)), int(m.group(3))) # (w, h) in blocks

# 2. Parse tileset names -> gfx/bst paths from data/tilesets/tileset_headers.asm
tsets = {}
th = Path("data/tilesets/tileset_headers.asm").read_text()
for m in re.finditer(
    r"tileset\s+([A-Za-z0-9_]+),\s*([A-Za-z0-9_]+)", th
):
    name, gfx = m.group(1).upper(), m.group(2)
    # Match snake_case filenames in gfx/tilesets/ and gfx/blocksets/
    snake = re.sub(r"(?<!^)(?=[A-Z])", "_", gfx).lower()
    tsets[name] = snake

# 3. Render each map header in data/maps/headers/
for hdr in sorted(Path("data/maps/headers").glob("*.asm")):
    txt = hdr.read_text()
    m = re.search(
        r"map_header\s+([A-Za-z0-9_]+),\s*([A-Z0-9_]+),\s*([A-Z0-9_]+)", txt
    )
    if not m:
        continue
    name, const, ts = m.group(1), m.group(2), m.group(3)
    blk_f = Path(f"maps/{name}.blk")
    if const not in dims or not blk_f.exists():
        continue

    # Resolve tileset files (fallback to lowercase constant name)
    base = tsets.get(ts, ts.lower())
    bst_f = Path(f"gfx/blocksets/{base}.bst")
    png_f = Path(f"gfx/tilesets/{base}.png")
    if not (bst_f.exists() and png_f.exists()):
        continue

    w, h = dims[const]
    blk = blk_f.read_bytes()
    bst = bst_f.read_bytes()
    sheet = Image.open(png_f).convert("RGB")
    cols = sheet.width // 8

    out = Image.new("RGB", (w * 32, h * 32))
    for i, b_idx in enumerate(blk[: w * h]):
        bx, by = (i % w) * 32, (i // w) * 32
        off = b_idx * 16
        if off + 16 > len(bst):
            continue
        for t in range(16):
            tid = bst[off + t]
            sx, sy = (tid % cols) * 8, (tid // cols) * 8
            tile = sheet.crop((sx, sy, sx + 8, sy + 8))
            out.paste(tile, (bx + (t % 4) * 8, by + (t // 4) * 8))

    out.save(PREVIEW_DIR / f"{name}.png")

print(f"Rendered {len(list(PREVIEW_DIR.glob('*.png')))} maps.")
