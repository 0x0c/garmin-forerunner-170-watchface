#!/usr/bin/env python3
"""全部の文字盤で使う、心拍数、歩数、電池、曜日、天気のアイコンを書き出す。

使い方: python3 tools/make_data_icons.py   (Pillowが必要)

天気のアイコンは tools/weather に置いた画像をそのまま使う。
曜日は、時計の書体に頼ると日本語だけ細くなるので、画像にする。
書体は、アプリに入れて配れるものを tools/fonts に置いて使う(どちらも SIL Open Font License)。
日本語の書体は、曜日の7文字だけを抜き出してある。
日本語は common/resources-jpn/data、ほかの言語は common/resources/data に置く。

今の天気を見せる文字盤(squall、okta、celsius)だけが使うアイコンは、common/resources-weather/data に置く。
天気のアイコンは、元の画像から大きいものを起こす。
"""
import math
import os

from PIL import Image, ImageChops, ImageDraw, ImageFont

import make_digits as base
from make_digits import SS

FONTS = os.path.join(os.path.dirname(os.path.abspath(__file__)), "fonts")
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "common")
DAYS = ("Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday")
HEIGHT = 24
WEATHER = ("Sun", "Partly", "Cloud", "Rain", "Snow", "Sleet", "Thunder", "Fog", "Wind", "Drop")
STYLES = {
    # フォルダー: 文字、書体、文字の大きさ、画像の幅
    "resources": (("SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"),
                  "BebasNeue-Regular.ttf", 24, 34),
    "resources-jpn": (tuple("日月火水木金土"),
                      "NotoSansJP-Bold-weekdays.ttf", 20, 24),
}


def weekday(text, path, points, width):
    image = Image.new("L", (width * SS, HEIGHT * SS))
    font = ImageFont.truetype(os.path.join(FONTS, path), points * SS)
    x0, y0, x1, y1 = font.getbbox(text)
    if len(text) > 1:
        origin = ((width * SS - x0 - x1) / 2, (HEIGHT * SS - y0 - y1) / 2)
        ImageDraw.Draw(image).text(origin, text, font=font, fill=255)
    else:  # 漢字は字ごとに枠いっぱいではないので、字の枠で中央に置く。この書体は1画素下がるので、上げる
        ImageDraw.Draw(image).text((width * SS / 2, (HEIGHT / 2 - 1) * SS), text, font=font, fill=255, anchor="mm")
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


NOW_SIZE = 22  # 値のアイコンの一辺
NOW_SCALE = 0.95
BIG = 1.3  # 天気のアイコンを大きくする割合
CLOUD_GAP = 1.9  # 雲と三日月の間。元の絵の、雲と太陽の間に合わせる


def arc(x, y, r, start, end, ry=None):
    """円弧の点。右が0度で、時計回り。"""
    return [(x + r * math.cos(math.radians(start + (end - start) * k / 48)),
             y + (ry or r) * math.sin(math.radians(start + (end - start) * k / 48))) for k in range(49)]


def now_icon(name):
    """値のアイコン。中心が0,0で、一辺およそ19の枠に収まる。"""
    image = Image.new("L", (NOW_SIZE * SS, NOW_SIZE * SS))
    pen = ImageDraw.Draw(image)

    def place(points):
        return [((x * NOW_SCALE + NOW_SIZE / 2) * SS, (y * NOW_SCALE + NOW_SIZE / 2) * SS) for x, y in points]

    def solid(points, fill=255):
        pen.polygon(place(points), fill=fill)

    def stroke(points, width):
        for x, y in points:
            solid(arc(x, y, width / 2, 0, 360))
        for (ax, ay), (bx, by) in zip(points, points[1:]):
            d = math.hypot(bx - ax, by - ay)
            nx, ny = (by - ay) / d * width / 2, (ax - bx) / d * width / 2
            solid([(ax + nx, ay + ny), (bx + nx, by + ny), (bx - nx, by - ny), (ax - nx, ay - ny)])
    if name == "Feels":
        solid(arc(0, -5, 4, 0, 360))
        solid([(-7.5, 9), *arc(-2, 6.5, 5.5, 180, 270), *arc(2, 6.5, 5.5, 270, 360), (7.5, 9)])
    elif name == "Temp":
        for r, bulb, y, fill in ((3.5, 5.3, 4.78, 255), (1.2, 2.8, 4.73, 0)):
            solid([(-r, y), *arc(0, -6, r, 180, 360), (r, y)], fill)
            solid(arc(0, y, bulb, 0, 360), fill)
    elif name == "Humidity":
        curve = [((1 - t) ** 3 * 0 + 3 * t * (1 - t) ** 2 * 3.5 + 3 * t * t * (1 - t) * 6.5 + t ** 3 * 6.5,
                  (1 - t) ** 3 * -9.5 + 3 * t * (1 - t) ** 2 * -5 + 3 * t * t * (1 - t) * -1.5 + t ** 3 * 2.5)
                 for t in (k / 24 for k in range(25))]
        solid([*curve, *arc(0, 2.5, 6.5, 0, 180), *((-x, y) for x, y in reversed(curve))])
    elif name == "Rain":
        solid(arc(0, 0, 9, 180, 360, 8.5))
        stroke([(0, -1), *arc(2.3, 6, 2.3, 180, 0)], 2.2)
    else:
        stroke(arc(0, 0, 9.475, 135, 405), 2.6)
        stroke([(-1.7, 1.7), (4.5, -4.5)], 2.6)
    return base.smooth(image, (NOW_SIZE, NOW_SIZE))


def enlarge(name):
    """28x26の画像の縁を引き直して大きくした、SS倍の白黒と、縮めたあとの大きさ。"""
    small = Image.open(os.path.join(os.path.dirname(__file__), "weather", f"Weather{name}.png")).getchannel("A")
    small = small.point([round(255 * (i / 255) ** base.EDGE_GAMMA) for i in range(256)])
    size = (round(small.width * BIG), round(small.height * BIG))
    large = small.resize((size[0] * SS, size[1] * SS), Image.BICUBIC)
    return large.point(lambda v: 255 if v > 127 else 0), size


def big_weather(name):
    return base.smooth(*enlarge(name))


def partly_night():
    """晴れ時々曇りの夜。元の絵の雲はそのままで、太陽の代わりに三日月を置く。"""
    image, size = enlarge("Partly")
    at = (round(10 * BIG * SS), round(18 * BIG * SS))  # 雲の中
    assert image.getpixel(at) == 255
    ImageDraw.floodfill(image, at, 128)
    cloud = image.point(lambda v: 255 if v == 128 else 0)
    unit = BIG * SS
    night = Image.new("L", image.size)
    pen = ImageDraw.Draw(night)
    for x, y, r, fill in ((20, 8.2, 7.6, 255), (23.8, 4.8, 6, 0)):
        pen.ellipse([v * unit for v in (x - r, y - r, x + r, y + r)], fill=fill)
    gap = Image.new("L", image.size)
    for k in range(48):  # 雲の周りを空ける
        a = math.tau * k / 48
        gap = ImageChops.lighter(gap, ImageChops.offset(cloud, round(CLOUD_GAP * unit * math.cos(a)),
                                                        round(CLOUD_GAP * unit * math.sin(a))))
    return base.smooth(ImageChops.lighter(ImageChops.subtract(night, gap), cloud), size)


def moon():
    size = (round(28 * BIG), round(26 * BIG))
    image = Image.new("L", (size[0] * SS, size[1] * SS))
    pen = ImageDraw.Draw(image)
    for x, y, r, fill in ((13.2, 13.6, 10.6, 255), (18, 10, 9, 0)):
        pen.ellipse([v * BIG * SS for v in (x - r, y - r, x + r, y + r)], fill=fill)
    return base.smooth(image, size)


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
    save("resources-weather", [("Now" + n, now_icon(n)) for n in ("Temp", "Feels", "Humidity", "Rain", "Pressure")]
         + [("Big" + w, big_weather(w)) for w in WEATHER if w != "Drop"] + [("BigMoon", moon()), ("BigPartlyNight", partly_night())])


if __name__ == "__main__":
    main()
