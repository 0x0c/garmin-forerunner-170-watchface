"""README の設定画面の画像 docs/images/settings.png を作る。

文字盤は make_variations.py と同じものを使い、まわりの案内は common/source/Preview.mc と同じ位置に描く。
Preview.mc の見た目を変えたら、ここも直して実行し直す。

    python3 tools/make_settings.py

Pillow が要る。選択肢の名前は、時計の Roboto の代わりに Arial で書く。
"""

import math

from PIL import Image, ImageDraw, ImageFont

from make_variations import (BACKGROUND, BLACK, CENTER, FACES, GAP, MARGIN, RIM, ROOT, SCREEN, SIDES, WHITE, Canvas,
                             Digits)

OUTPUT = ROOT / "docs/images/settings.png"
FONT = "/System/Library/Fonts/Supplemental/Arial.ttf"

# 左から、配色、形、日付の場所を選んでいるところ。(文字盤, 選択肢の数, 今の選択肢, 名前)
SCREENS = [
    (("afterglow", "10:08", "RedPink", "Large", "Regular", SIDES), 12, 10, "Red Pink"),
    (("day", "10:08", None, "Medium", "Bold hour", SIDES, "Chamfer"), 7, 1, "Chamfer"),
    (("afterglow", "10:08", None, "Large", "Regular", (*SIDES, "date")), 5, 2, None),
]

# Preview.mc の値
SCALE = 0.7
ANGLES = {"up": 180, "down": 209, "start": 29, "back": 331}
GUIDE_RADIUS = 165
START_COLOR = 0x4BE07A
DOT_STEP = 6.3
DARK, LIGHT = 0x555555, 0xAAAAAA


def point_at(degrees, radius):
    angle = math.radians(degrees)
    return CENTER + radius * math.cos(angle), CENTER - radius * math.sin(angle)


def arc(canvas, x, y, radius, start, end, width, color):
    """start から end まで、反時計回りの弧。半径は線の中央。"""
    outer = radius + width / 2
    canvas.draw(lambda d, k: d.arc([(x - outer) * k, (y - outer) * k, (x + outer) * k, (y + outer) * k],
                                   -end, -start, fill=255, width=round(width * k)), color)


def lines(canvas, x, y, flat, color):
    points = [(x + flat[i], y + flat[i + 1]) for i in range(0, len(flat), 2)]
    canvas.draw(lambda d, k: d.line([(px * k, py * k) for px, py in points], fill=255, width=4 * k), color)
    for px, py in points:
        canvas.circle(px, py, 2, color)


def button(canvas, name):
    angle = ANGLES[name]
    color = START_COLOR if name == "start" else WHITE
    arc(canvas, CENTER, CENTER, 191, angle - 11, angle + 11, 5, color)
    x, y = point_at(angle, GUIDE_RADIUS)
    if name == "up":
        lines(canvas, x, y, [-11, 6, 0, -6, 11, 6], color)
    elif name == "down":
        lines(canvas, x, y, [-11, -6, 0, 6, 11, -6], color)
    elif name == "start":
        lines(canvas, x, y, [-11, 1, -3, 9, 12, -8], color)
    else:
        lines(canvas, x, y, [-4, -11, -11, -4, -4, 3], color)
        lines(canvas, x, y, [-11, -4, 5, -4], color)
        arc(canvas, x + 5, y + 2.5, 6.5, -90, 90, 4, color)
        lines(canvas, x, y, [5, 9, -3, 9], color)


def dots(canvas, count, chosen, colors):
    for i in range(count):
        x, y = point_at(90 + ((count - 1) / 2 - i) * DOT_STEP, GUIDE_RADIUS + 2)
        is_chosen = i == chosen
        if colors is None:
            canvas.circle(x, y, 7 if is_chosen else 5, WHITE if is_chosen else DARK)
            continue
        if is_chosen:
            canvas.circle(x, y, 11, WHITE)
            canvas.circle(x, y, 9, BLACK)
        radius = 7 if is_chosen else 6
        if i == 0:
            arc(canvas, x, y, radius - 1, 0, 360, 2, LIGHT)
        else:
            canvas.circle(x, y, radius, colors[i - 1])


def name_below(canvas, text):
    """下の縁に沿って、1文字ずつ回して置く。"""
    k = 4
    font = ImageFont.truetype(FONT, 24 * k)
    total = font.getlength(text)
    layer = Image.new("RGBA", (SCREEN * k, SCREEN * k))
    at = -total / 2
    for i, letter in enumerate(text):
        end = font.getlength(text[:i + 1]) - total / 2
        angle = (at + end) / 2 / (GUIDE_RADIUS * k)
        at = end
        tile = Image.new("RGBA", layer.size)
        ImageDraw.Draw(tile).text((CENTER * k, (CENTER + GUIDE_RADIUS) * k), letter, font=font, fill="white",
                                  anchor="mm" if letter == " " else "ms")
        layer.alpha_composite(tile.rotate(math.degrees(angle), Image.BICUBIC, center=(CENTER * k, CENTER * k)))
    canvas.merge(layer.resize((SCREEN, SCREEN), Image.LANCZOS))


def frames(canvas, face, chosen):
    """FaceData の drawSide と drawRow が置く枠。左、右、上、下の順。"""
    distance = face.digits.DATA_DISTANCES[face.layout]
    places = [(46, CENTER, 66, 114), (344, CENTER, 66, 114),
              (CENTER, CENTER - distance, 188, 32), (CENTER, CENTER + distance, 188, 32)]
    for i, (x, y, width, height) in enumerate(places):
        left, top = (CENTER + (at - size / 2 - CENTER) * SCALE for at, size in ((x, width), (y, height)))
        box = (left, top, left + width * SCALE, top + height * SCALE)
        canvas.draw(lambda d, k: d.rounded_rectangle([v * k for v in box], 6 * k, outline=255,
                                                     width=(4 if i == chosen else 1) * k),
                    WHITE if i == chosen else LIGHT)


def screen(tile, count, chosen, name):
    face = FACES[tile[0]](*tile)
    size = round(SCREEN * SCALE)
    small = face.draw().resize((size, size), Image.LANCZOS)
    mask = Image.new("L", (size * 4, size * 4))
    ImageDraw.Draw(mask).ellipse([0, 0, size * 4 - 1, size * 4 - 1], fill=255)
    canvas = Canvas()
    canvas.image.paste(small, ((SCREEN - size) // 2,) * 2, mask.resize((size, size), Image.LANCZOS))
    arc(canvas, CENTER, CENTER, CENTER * SCALE + 3, 0, 360, 1, DARK)
    if name:
        name_below(canvas, name)
    else:
        frames(canvas, face, chosen)
    dots(canvas, count, chosen, Digits(tile[0]).PALETTE_COLORS if count == 11 else None)
    for key in ANGLES:
        button(canvas, key)
    return canvas.image


def main():
    pitch = SCREEN + GAP
    sheet = Image.new("RGB", (len(SCREENS) * pitch - GAP + 2 * MARGIN, SCREEN + 2 * MARGIN), BACKGROUND)
    big = Image.new("L", (SCREEN * 4, SCREEN * 4))
    ImageDraw.Draw(big).ellipse([0, 0, SCREEN * 4 - 1, SCREEN * 4 - 1], fill=255)
    for i, spec in enumerate(SCREENS):
        at = (MARGIN + i * pitch, MARGIN)
        sheet.paste(RIM, (at[0] - 3, at[1] - 3), big.resize((SCREEN + 6, SCREEN + 6), Image.LANCZOS))
        sheet.paste(screen(*spec).convert("RGB"), at, big.resize((SCREEN, SCREEN), Image.LANCZOS))
    sheet.save(OUTPUT, optimize=True)
    print(f"{OUTPUT.relative_to(ROOT)} {sheet.width}x{sheet.height}")


if __name__ == "__main__":
    main()
