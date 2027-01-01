"""README の docs/images/digits.png を作る。数字の形ごとに、0から9を全部並べた一覧。

デイブレイクの、大、太字、傾きなしの画像をそのまま使う。ナガレには傾きありしかない。
形を増やしたり直したりしたときは、実行し直す。

    python3 tools/make_digit_table.py
"""

from PIL import Image, ImageChops, ImageDraw, ImageFont

import make_variations as screens

OUTPUT = screens.ROOT / "docs/images/digits.png"
FONT = "/System/Library/Fonts/Supplemental/Arial Bold.ttf"

PITCH_X, PITCH_Y = 116, 150
LEFT, MARGIN = 190, 28
INK = (226, 229, 234)


def main():
    shapes = screens.SHAPES
    sheet = Image.new("RGB", (LEFT + 10 * PITCH_X + MARGIN, len(shapes) * PITCH_Y + 2 * MARGIN),
                      screens.BACKGROUND)
    pen = ImageDraw.Draw(sheet)
    font = ImageFont.truetype(FONT, 26)
    for r, shape in enumerate(shapes):
        middle = MARGIN + r * PITCH_Y + PITCH_Y // 2
        pen.text((MARGIN, middle), shape, INK, font, "lm")
        brush = shape == "Nagare"
        for n in range(10):
            face = screens.Day("day", f"0{n}:00", None, "Large", "Bold", (), shape,
                               "Slanted" if brush else "Upright")
            image = face.digit(0, 1)
            # 筆の字は字そのもの、ほかは字の形に穴の開いた板
            mask = image.getchannel("A") if brush else ImageChops.invert(image.getchannel("A"))
            top, bottom = mask.getbbox()[1], mask.getbbox()[3]
            stops = [screens.rgb(c) for c in face.digits.SKY_STOPS[2]]
            color = Image.new("RGB", mask.size)
            for y in range(mask.height):
                t = min(max((y - top) / (bottom - 1 - top), 0), 1) * 2
                i = int(t >= 1)
                color.paste(tuple(round(a + (b - a) * (t - i))
                                  for a, b in zip(stops[i], stops[i + 1])), (0, y, mask.width, y + 1))
            x = LEFT + n * PITCH_X + PITCH_X // 2
            sheet.paste(color, (x - mask.width // 2, middle - mask.height // 2), mask)
    sheet.save(OUTPUT, optimize=True)
    print(f"{OUTPUT.relative_to(screens.ROOT)} {sheet.width}x{sheet.height}")


if __name__ == "__main__":
    main()
