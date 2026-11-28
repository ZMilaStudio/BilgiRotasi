"""Create a review PDF from unmodified Journey proof PNGs."""
from pathlib import Path
import sys

from PIL import Image, ImageDraw, ImageFont

MAP_ROWS = (
    ("Fener", (1, 20, 50, 75, 100, 101)),
    ("Forest", (150, 200, 1000)),
    ("Sky / Highlands", (250, 300)),
    ("Night / coastal transition", (350, 400, 500)),
    ("High ordinals", (2500, 5000, 10000, 15000)),
)


def render_page(directory: Path, viewport: str) -> Image.Image:
    rows = [
        (title, [(f"L{level}", f"journey_{viewport}_L{level}.png")
                 for level in levels])
        for title, levels in MAP_ROWS
    ]
    stem = f"fener_gameplay_{viewport}"
    rows.append(("Gameplay", [
        ("L1 · Normal", f"{stem}.png"),
        ("L1 · Selected", f"{stem}_selected.png"),
        ("L1 · Found", f"{stem}_found.png"),
        ("L1 · Completion ready", f"{stem}_finish_ready.png"),
    ]))
    width, height = 220, 490
    margin, gutter, heading = 28, 16, 66
    page = Image.new("RGB", (
        margin * 2 + 6 * width + 5 * gutter,
        100 + len(rows) * (height + heading) + margin,
    ), "#111924")
    draw = ImageDraw.Draw(page)
    title_font = ImageFont.load_default(size=30)
    label_font = ImageFont.load_default(size=18)
    draw.text((margin, 26), f"Kelime Avi / Journey / {viewport}",
              fill="#fff2d8", font=title_font)
    for i, (title, shots) in enumerate(rows):
        y = 88 + i * (height + heading)
        draw.text((margin, y), title, fill="#ead8b6", font=title_font)
        for j, (label, name) in enumerate(shots):
            x = margin + j * (width + gutter)
            draw.text((x, y + 36), label, fill="white", font=label_font)
            with Image.open(directory / name) as source:
                actual = f"{source.width}x{source.height}"
                if actual != viewport:
                    raise ValueError(f"{name}: expected {viewport}, found {actual}")
                preview = source.convert("RGB")
                preview.thumbnail((width, height), Image.Resampling.LANCZOS)
                page.paste(preview, (x, y + heading))
    return page


if __name__ == "__main__":
    proof = Path(sys.argv[1])
    pages = [render_page(proof, size) for size in ("360x800", "412x915")]
    pages[0].save(proof / "Journey-Owner-Contact-Sheet.pdf",
                  save_all=True, append_images=pages[1:], resolution=125)
