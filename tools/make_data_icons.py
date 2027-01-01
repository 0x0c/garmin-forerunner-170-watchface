#!/usr/bin/env python3
"""全部の文字盤で使う、心拍数、歩数、電池、曜日、天気のアイコンを書き出す。

使い方: python3 tools/make_data_icons.py   (Pillowと、macOSのフォントが必要)

天気のアイコンは tools/weather に置いた画像をそのまま使う。
曜日は、時計の書体に頼ると日本語だけ細くなるので、画像にする。
日本語は common/resources-jpn/data、ほかの言語は common/resources/data に置く。
"""
import os

from PIL import Image, ImageDraw, ImageFont

import make_digits as base
from make_digits import SS

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "common")
DAYS = ("Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday")
HEIGHT = 24
WEATHER = ("Sun", "Partly", "Cloud", "Rain", "Snow", "Sleet", "Thunder", "Fog", "Wind", "Drop")
STYLES = {
    # フォルダー: 文字、書体、文字の大きさ、画像の幅
    "resources": (("SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"),
                  "/System/Library/Fonts/Supplemental/DIN Condensed Bold.ttf", 23, 34),
    "resources-jpn": (tuple("日月火水木金土"),
                      "/System/Library/Fonts/ヒラギノ角ゴシック W6.ttc", 20, 24),
}


def weekday(text, path, points, width):
    image = Image.new("L", (width * SS, HEIGHT * SS))
    font = ImageFont.truetype(path, points * SS)
    x0, y0, x1, y1 = font.getbbox(text)
    if len(text) > 1:
        origin = ((width * SS - x0 - x1) / 2, (HEIGHT * SS - y0 - y1) / 2)
        ImageDraw.Draw(image).text(origin, text, font=font, fill=255)
    else:  # 漢字は字ごとに枠いっぱいではないので、字の枠で中央に置く
        ImageDraw.Draw(image).text((width * SS / 2, HEIGHT * SS / 2), text, font=font, fill=255, anchor="mm")
    return base.smooth(image, (width, HEIGHT))


def battery():
    image = Image.new("L", (HEIGHT * SS, HEIGHT * SS))
    pen = ImageDraw.Draw(image)

    def box(x0, y0, x1, y1, radius, fill):
        pen.rounded_rectangle((x0 * SS, y0 * SS, x1 * SS - 1, y1 * SS - 1), radius * SS, fill=fill)
    box(1, 6, 20.5, 18, 3, 255)
    box(3, 8, 18.5, 16, 1.4, 0)
    box(4.4, 9.4, 14, 14.6, 0.8, 255)
    box(21.5, 9.6, 23.4, 14.4, 0.9, 255)
    return base.smooth(image, (HEIGHT, HEIGHT))


def save(folder, images):
    folder = os.path.join(ROOT, folder, "data")
    os.makedirs(folder, exist_ok=True)
    lines = []
    for name, alpha in images:
        image = Image.new("RGBA", alpha.size, (255, 255, 255, 0))
        image.putalpha(alpha)
        image.save(os.path.join(folder, name + ".png"), optimize=True)
        lines.append(f'    <bitmap id="{name}" filename="{name}.png" packingFormat="png"/>\n')
    with open(os.path.join(folder, "data.xml"), "w") as f:
        f.write("<drawables>\n" + "".join(lines) + "</drawables>\n")


def main():
    for folder, (texts, path, points, width) in STYLES.items():
        images = [("Data" + d, weekday(t, path, points, width)) for d, t in zip(DAYS, texts)]
        if folder == "resources":
            images = [("DataHeart", base.icon(base.HEART)), ("DataSteps", base.icon(base.STEPS)),
                      ("DataBattery", battery())] + images
            images += [("Weather" + w, Image.open(os.path.join(os.path.dirname(__file__), "weather", f"Weather{w}.png"))
                        .getchannel("A")) for w in WEATHER]
        save(folder, images)


if __name__ == "__main__":
    main()
