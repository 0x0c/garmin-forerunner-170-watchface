"""README の docs/images/face-shapes.png を作る。文字盤と数字の形の組み合わせの一覧。

時計に載せる画像を、make_variations.py と同じ方法で重ねる。大きさと太さは、その文字盤の
選ぶ前の値にする。文字盤が増えたときは FACES に足し、形や画像を変えたときは実行し直す。

    python3 tools/make_face_shapes.py
"""

import re

from PIL import Image, ImageDraw, ImageFont

import make_variations as screens

OUTPUT = screens.ROOT / "docs/images/face-shapes.png"
FONT = "/System/Library/Fonts/Supplemental/Arial Bold.ttf"
TIME = "10:26"

# 見出しの名前は、README の一覧の表と同じにする
FACES = {
    "heartbeat": "Heartbeat", "afterglow": "Afterglow", "luminous": "Luminous",
    "contour": "Contour", "horizon": "Horizon", "summit": "Summit", "solstice": "Solstice",
    "pulse": "Pulse", "isoline": "Isoline", "stride": "Stride",
    "ridgeline": "Ridgeline", "tracklane": "Track Lane",
}

TILE = 240
PITCH = 256
LEFT, TOP, MARGIN = 196, 76, 24
INK, FAINT = (226, 229, 234), (128, 135, 148)


def preset(folder):
    """選ぶ前の大きさと太さ。"""
    source = (screens.ROOT / folder / "source/Face.mc").read_text()
    size, weight = (re.search(rf"const {name} = DigitSettings\.(\w+)", source).group(1)
                    for name in ("SIZE", "WEIGHT"))
    return size.capitalize(), {"BOLD_LIGHT": "Bold hour"}.get(weight, weight.capitalize())


def main():
    # 昼と夜を分ける線が傾くように、日の出と日の入りを早める
    screens.SUNRISE, screens.SUNSET = 5.5, 17.5

    size = (LEFT + len(screens.SHAPES) * PITCH - (PITCH - TILE) + MARGIN,
            TOP + len(FACES) * PITCH - (PITCH - TILE) + MARGIN)
    sheet = Image.new("RGB", size, screens.BACKGROUND)
    pen = ImageDraw.Draw(sheet)
    font = ImageFont.truetype(FONT, 27)
    disc = Image.new("L", (TILE * 4, TILE * 4))
    ImageDraw.Draw(disc).ellipse([0, 0, TILE * 4 - 1, TILE * 4 - 1], fill=255)
    disc = disc.resize((TILE, TILE), Image.LANCZOS)

    for c, shape in enumerate(screens.SHAPES):
        pen.text((LEFT + c * PITCH + TILE // 2, TOP // 2), shape, INK, font, "mm")
    for r, (folder, name) in enumerate(FACES.items()):
        y = TOP + r * PITCH
        pen.text((MARGIN, y + TILE // 2), name, INK, font, "lm")
        last = screens.Digits(folder).LAST_SHAPE
        for c, shape in enumerate(screens.SHAPES):
            x = LEFT + c * PITCH
            if c > last:
                pen.text((x + TILE // 2, y + TILE // 2), "Not available", FAINT, font, "mm")
                continue
            face = screens.FACES[folder](folder, TIME, None, *preset(folder), (), shape)
            sheet.paste(face.draw().convert("RGB").resize((TILE, TILE), Image.LANCZOS), (x, y), disc)

    sheet.save(OUTPUT, optimize=True)
    print(f"{OUTPUT.relative_to(screens.ROOT)} {sheet.width}x{sheet.height}")


if __name__ == "__main__":
    main()
