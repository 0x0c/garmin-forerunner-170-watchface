#!/usr/bin/env python3
"""文字盤「デイブレイク」(day/)の数字、外周の目盛り、アイコンの画像を書き出す。

使い方: python3 tools/make_digits.py   (PillowとNumPyが必要)

Connect IQのフォントは縁の濃淡が4段しかなく、ぎざぎざに見える。
そのため、透明度を持つ画像にする。画像の番号の一覧も day/source/Digits.mc に書き出す。

数字は、数字の形に穴を開けた黒い板(Plate)にする。先に置いたグラデーションの画像(Sky)や
白い四角の上に重ねると、色のついた数字になる。常時表示の輪郭(Line)は、そのまま置く。

画像は1つ増えるごとに、時計のメモリーをおよそ50バイト使う。数を減らすため、続きの数字を
横に並べて1つの画像にし、描くときに1文字分だけを見せる。

標準の数字は横線2本の切れ込みで形を作る。傾けるときは12度で、右の桁が上にずれるが、
形は同じなので、画像は1種類で足りる。ずれは DayView.mc が足す。

筆の字のナガレは、輪郭の計算ではなく tools/nagare/ の画像から作る。傾きありだけで、隣の字の枠と
重なるので、板にすると隣の字を消してしまう。白い字(Ink)のまま使い、時の色は DayView.mc が
細い帯ごとに付ける。画像を置く場所は Digits.mc の BRUSH に書き出す。

外周の目盛りは、時計の drawLine だと端の座標が整数に丸められ、1本ごとに角度が
ばらつく。そこで、小数の座標のまま描いた画像にする。昼用と夜用の2種類を1周分ずつ
作り、中が空いているので、左右それぞれ RING_BANDS 段の長方形に切り分ける。
"""
import itertools
import json
import math
import os
import re
from concurrent.futures import ProcessPoolExecutor

from PIL import Image, ImageChops, ImageColor, ImageDraw, ImageFilter

import digit_shapes
from palettes import PALETTES

HERE = os.path.dirname(os.path.abspath(__file__))
FACE = os.path.join(HERE, "..", "day")
IMAGES = os.path.join(FACE, "resources", "digits")
BRUSH = os.path.join(HERE, "nagare")  # 採用した筆の字の画像
SS = 16  # 縁をなめらかにするため、16倍で描いて縮める
SKEW = math.tan(math.radians(12))
PAD = 1
# 縁の濃さの補正。画面は濃さ50%の点を、半分よりずっと暗く光らせる。補正しないと、
# 斜めの縁の中間の点が沈んで段に見える。画面どおりなら2.2だが、線が太るので控える
EDGE_GAMMA = 1.8

# 大きさごとの1文字の幅と高さ。DayView.mc の WIDTHS と HEIGHTS と同じにする
SIZES = {"Small": (68, 81), "Medium": (84, 100), "Large": (96, 114)}
# 太さごとの、切れ込みの高さと縦の線の幅。数字の高さと幅に対する比。
# 横の線は太字で高さの0.26、中字で0.165、細字で0.085になる。並びは Digits.Weight になる
WEIGHTS = {
    "Light": ((1 - 3 * 0.085) / 2, 0.115),
    "Regular": ((1 - 3 * 0.165) / 2, 0.235),
    "Bold": (0.105, 31 / 84),
}
# 数字の形。並びは common/source/DigitSettings.mc の Shape と同じにする
SHAPES = ("Standard", *digit_shapes.SHAPES)
CRISP = ("Pixel", "Halftone")  # 点の間が狭いので、縁をぼかす幅を1画素にとどめる
SLANTS = {"Slanted": SKEW, "Upright": 0}  # 並びは DigitSettings.mc の Slant と同じにする
# 1つの画像に並べる数字の数。常時表示は1分に1度しか読まないので、読み込みより数の少なさを取る
PER_IMAGE = {"Plate": 2, "Line": 5}
# 時のグラデーション。上、中、下の色。並びは Sun.mc の Sky と同じにする
SKIES = {
    "Dawn": ("#5b4be0", "#ff6f7d", "#ffc65c"),
    "Day": ("#2f7df6", "#6fc4ff", "#fff1c9"),
    "Dusk": ("#7a3fd0", "#ff4f6a", "#ffb03a"),
    "Night": ("#3a4fd8", "#7f8cf5", "#dfe3ff"),
}
SKY_HEIGHT = 1.1  # グラデーションの高さ。数字の高さに対する比
SKY_LEAD = 20  # その上に足す、上の色だけの行数。DayView.mc と同じにする
OUTLINE = 1.5  # 常時表示の線の太さ

SCREEN = 390
TICKS = 96  # 15分ごと
TICK_OUTER = 191
TICK_WIDTH = 2.6
TICK_LENGTHS = {"Day": 13, "Night": 7}
NIGHT_TICK = "#4d55a8"
DAY_TICKS = ("#ff9f4a", "#ffe08a", "#ff6a5a")  # 日の出、正午、日の入りの色
DAY_TICK_HOURS = (5, 19)  # この間で色を変える。季節で少しずれても見た目は変わらない
RING_BANDS = 5

HEART = "M0 9C-12 1-10-8-4.5-8-2-8-.5-6.5 0-5 .5-6.5 2-8 4.5-8 10-8 12 1 0 9Z"
STEPS = (
    "M-6-9C-2.500-9-1.500-5-2.200-1.500L-2.600 1H-8.200L-8.800-2C-9.500-6-9-9-6-9Z"
    "M-8 3H-2.800C-2.500 8-8 8-8 3ZM6-5C9-5 9.500-2 8.800 2L8.200 5H2.600L2.200 2.500"
    "C1.500-1 2.500-5 6-5ZM2.800 7H8C8 12 2.500 12 2.800 7Z"
)


DIGITS_HEAD = """// tools/make_digits.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    enum Weight {
        LIGHT,
        REGULAR,
        BOLD
    }

    // PLATEは数字の形に穴の開いた黒い板(ナガレでは白い字)、LINEは常時表示の輪郭
    enum Kind {
        PLATE,
        LINE
    }

    // 1つの画像に並んでいる数字の数。Kindの順
    const PER_IMAGE = [PER_IMAGE_VALUES];

    // 0から9の数字を並べた画像。起動を遅くしないよう、一覧を全部は作らず、使う組だけを返す
    function images(shape as Number, slant as Number, size as Number, weight as Weight,
                    kind as Kind) as Array<ResourceId> {
        var all = Rez.Drawables; // 毎回 Rez から書くより、一覧のコードがずっと短くなる
        switch ((((shape * 2 + slant) * 3 + size) * 3 + weight) * 2 + kind) {
"""


def rounded(x0, y0, x1, y1, radii):
    """角ごとに半径の違う四角形。radiiは左上、右上、右下、左下の順。"""
    limit = min(x1 - x0, y1 - y0) * 0.49
    points = []
    corners = ((x0, y0, 180), (x1, y0, 270), (x1, y1, 0), (x0, y1, 90))
    for (cx, cy, start), radius in zip(corners, radii):
        q = min(radius, limit)
        ox = cx + (q if cx == x0 else -q)
        oy = cy + (q if cy == y0 else -q)
        for turn in range(0, 91, 5) if q else (0,):
            a = math.radians(start + turn)
            points.append((ox + q * math.cos(a), oy + q * math.sin(a)))
    return points


def digit(n, W, H, weight):
    """数字nを (足すか, 多角形) の並びで返す。左上が原点で、まだ傾けていない。"""
    bold = weight == "Bold"
    c, s = H * WEIGHTS[weight][0], W * WEIGHTS[weight][1]
    b = (H - 2 * c) / 3
    R, r = W * 0.27, W * 0.05
    y1, y2 = b, 2 * b + c
    e = min(c * 0.45, max(c * 0.45 if bold else 2, R - s))

    def slit(x0, x1, y):
        left, right = (e if x0 > 0 else 0), (e if x1 < W else 0)
        return (0, rounded(x0, y, x1, y + c, (left, right, right, left)))

    def body(*radii):
        return (1, rounded(0, 0, W, H, radii))

    if n == 0:
        inner = max(R * 0.3, 0 if bold else R - s)
        return [body(R, R, R, R), (0, rounded(s, b, W - s, H - b, (inner,) * 4))]
    if n == 1:
        a = W * 0.5 - s * 0.5
        return [
            (1, rounded(a, 0, a + s * 1.05, H, (0, r, 0, 0))),
            (1, rounded(W * 0.06, 0, a + 2, b, (r, 0, 0, r))),
            (1, rounded(W * 0.06, H - b, W * 0.98, H, (r,) * 4)),
        ]
    if n == 4:
        return [
            body(r, r, r, 0),
            (0, rounded(s, -1, W - s * 1.05, b + c, (0, 0, e, e))),
            (0, rounded(-1, 2 * b + c, W - s * 1.05, H + 1, (0,) * 4)),
        ]
    if n == 7:
        d = min(c, H * 0.12)
        foot = W * 0.62
        return [
            (1, rounded(0, 0, W, b, (r, r, 0, r))),
            (1, [(W, b - 1), (W, b + d), (foot, H), (foot - s * 1.12, H),
                 (W - s * 1.12, b + d * 0.6), (W - s * 1.12, b - 1)]),
        ]
    return {
        2: [body(R, R, r, R * 0.6), slit(-1, W - s, y1), slit(s, W + 1, y2)],
        3: [body(r, R, R, r), slit(-1, W - s, y1), slit(-1, W - s, y2)],
        5: [body(r, r, R, r), slit(s, W + 1, y1), slit(-1, W - s, y2)],
        6: [body(R, r, R, R), slit(s, W + 1, y1), slit(s, W - s, y2)],
        8: [body(R, R, R, R), slit(s, W - s, y1), slit(s, W - s, y2)],
        9: [body(R, R, R, r), slit(s, W - s, y1), slit(-1, W - s, y2)],
    }[n]


def smooth(image, size, crisp=False):
    """縮めて縁をなめらかにする。2画素にまたがる重みで平均し、濃さを補正する。"""
    small = image.resize(size, Image.BOX if crisp else Image.BILINEAR)
    return correct_edges(small)


def correct_edges(image):
    return image.point([round(255 * (i / 255) ** (1 / EDGE_GAMMA)) for i in range(256)])


def outline(mask):
    """形の内側に沿った線だけを残す。"""
    inner = mask
    distance = OUTLINE * SS
    for i in range(48):
        a = math.tau * i / 48
        dx, dy = round(distance * math.cos(a)), round(distance * math.sin(a))
        # offsetは端で折り返すが、周りの余白が線より広いので影響しない
        inner = ImageChops.darker(inner, ImageChops.offset(mask, dx, dy))
    return ImageChops.subtract(mask, inner)


def solid_digit(n, W, H, weight, shape, skew, margin):
    """1文字を、SS倍の大きさの白黒で返す。"""
    size = (W + 2 * margin, H + math.ceil(W * skew) + 2 * margin)
    if shape == "Standard":
        image = Image.new("L", (size[0] * SS, size[1] * SS))
        pen = ImageDraw.Draw(image)
        for add, points in digit(n, W, H, weight):
            pen.polygon(
                # Pillowは端の画素まで塗るので、半画素ずらして太りを打ち消す
                [((x + margin) * SS - 0.5, (y + (W - x) * skew + margin) * SS - 0.5) for x, y in points],
                fill=255 if add else 0,
            )
        return image
    return digit_shapes.mask(shape, n, W, H, weight, margin).transform(
        (size[0] * SS, size[1] * SS), Image.AFFINE,
        (1, 0, 0, skew, 1, -(W + margin) * SS * skew))


def draw_digit(n, W, H, weight, line, shape="Standard", skew=SKEW):
    margin = 4
    size = (W + 2 * margin, H + math.ceil(W * skew) + 2 * margin)
    image = solid_digit(n, W, H, weight, shape, skew, margin)
    if line:
        image = outline(image)
    image = smooth(image, size, shape in CRISP)
    cut = margin - PAD
    return image.crop((cut, cut, size[0] - cut, size[1] - cut))


def brush_layout(size):
    """ナガレの1文字の枠と、時と分の4文字を置く左上。太さごとの枠を、全部が入る1つの枠にそろえる。"""
    with open(os.path.join(BRUSH, "layout.json")) as f:
        layout = json.load(f)
    sets = {weight: layout[f"{size[0]}_{weight[0].replace('R', 'M')}_slant"] for weight in WEIGHTS}
    left, top = (min(s["positions"][0][i] for s in sets.values()) for i in (0, 1))
    shifts = {weight: (s["positions"][0][0] - left, s["positions"][0][1] - top) for weight, s in sets.items()}
    places = {tuple((x - shifts[weight][0], y - shifts[weight][1]) for x, y in s["positions"])
              for weight, s in sets.items()}
    assert len(places) == 1, "太さによって字の間隔が違う"
    box = tuple(max(s["canvas"][i] + shifts[weight][i] for weight, s in sets.items()) for i in (0, 1))
    return box, places.pop(), shifts


def draw_brush(n, size, weight, line):
    box, _, shifts = brush_layout(size)
    margin = 4
    ink = Image.open(os.path.join(BRUSH, f"{size[0]}_{weight[0].replace('R', 'M')}_slant_{n}.png")).getchannel("A")
    image = Image.new("L", (box[0] + 2 * margin, box[1] + 2 * margin))
    image.paste(ink, (shifts[weight][0] + margin, shifts[weight][1] + margin))
    if line:
        # かすれの細いすき間を埋めてから縁を取る。埋めないと、細かい線が重なって読みにくい
        shape = image.resize((image.width * 4, image.height * 4), Image.BICUBIC)
        shape = shape.point(lambda v: 255 if v > 110 else 0)
        shape = shape.filter(ImageFilter.MaxFilter(9)).filter(ImageFilter.MinFilter(9))
        shape = shape.resize((image.width * SS, image.height * SS), Image.BICUBIC)
        image = smooth(outline(shape.point(lambda v: 255 if v > 127 else 0)), image.size)
    else:
        image = correct_edges(image)
    return image.crop((margin, margin, margin + box[0], margin + box[1]))


def draw_set(job):
    """1組の画像を書き出し、名前を返す。"""
    shape, slant, size, weight, kind = job
    W, H = SIZES[size]
    count = PER_IMAGE[kind]
    if shape == "Nagare" and kind == "Plate":
        job = (shape, slant, size, weight, "Ink")
    names = []
    for first in range(0, 10, count):
        digits = [draw_brush(n, size, weight, kind == "Line") if shape == "Nagare" else
                  draw_digit(n, W, H, weight, kind == "Line", shape, SLANTS[slant])
                  for n in range(first, first + count)]
        width, height = digits[0].size
        image = Image.new("L", (count * width, height))
        for i, one in enumerate(digits):
            image.paste(one, (i * width, 0))
        names.append("".join(job) + str(first))
        if job[-1] == "Ink":
            save_image(names[-1], image)
        elif kind == "Plate":
            save_image(names[-1], ImageChops.invert(image), 0)
        else:
            line_image(image).save(os.path.join(IMAGES, names[-1] + ".png"), optimize=True)
    return names


def icon(path):
    size = 24
    image = Image.new("L", (size * SS, size * SS))
    pen = ImageDraw.Draw(image)
    points = []
    for command, rest in re.findall(r"([MCLHVZ])([^MCLHVZ]*)", path):
        v = [float(t) for t in re.findall(r"-?(?:\d+\.\d+|\d+|\.\d+)", rest)]
        if command in "ML":
            points.append((v[0], v[1]))
        elif command == "H":
            points.append((v[0], points[-1][1]))
        elif command == "C":
            for i in range(0, len(v), 6):
                p = [points[-1], *zip(v[i:i + 6:2], v[i + 1:i + 6:2])]
                for k in range(1, 13):
                    t = k / 12
                    w = ((1 - t) ** 3, 3 * t * (1 - t) ** 2, 3 * t * t * (1 - t), t ** 3)
                    points.append(tuple(sum(a * q[j] for a, q in zip(w, p)) for j in (0, 1)))
        elif command == "Z":
            pen.polygon([((x + size / 2) * SS, (y + size / 2) * SS) for x, y in points], fill=255)
            points = []
    return smooth(image, (size, size))


BAYER = ((0, 8, 2, 10), (12, 4, 14, 6), (3, 11, 1, 9), (15, 7, 13, 5))


def sky(colors, W, H):
    """時の数字を覆うグラデーション。1桁分の幅で、下の色が画面の中央に来る。"""
    middle = round(H * SKY_HEIGHT)
    height = SKY_LEAD + middle + math.ceil(W * SKEW) + 2
    image = Image.new("RGB", (W + 2 * PAD, height))
    stops = [ImageColor.getrgb(c) for c in colors]
    for y in range(height):
        t = min(max((y - SKY_LEAD + 0.5) / middle, 0), 1) * 2
        i = min(int(t), 1)
        color = [a + (b - a) * (t - i) for a, b in zip(stops[i], stops[i + 1])]
        for x in range(image.width):
            # 画面は赤と青が32段、緑が64段。段の間は点を混ぜて、色の縞を目立たなくする
            threshold = (BAYER[y % 4][x % 4] + 0.5) / 16
            image.putpixel((x, y), tuple(
                round(int(c / 255 * top + threshold) * 255 / top)
                for c, top in zip(color, (31, 63, 31))))
    return image


def ring(kind):
    """1周分の目盛り。正午が真上で、時計回りに進む。"""
    image = Image.new("RGB", (SCREEN, SCREEN))
    stops = [ImageColor.getrgb(c) for c in DAY_TICKS]
    start, end = DAY_TICK_HOURS
    box = 24
    for i in range(TICKS):
        hour = i * 24 / TICKS
        angle = (hour - 12) * math.pi / 12
        ux, uy = math.sin(angle), -math.cos(angle)
        inner = TICK_OUTER - TICK_LENGTHS[kind]
        middle = (TICK_OUTER + inner) / 2
        # 目盛りの周りだけを大きく描いて縮める
        left = round(SCREEN / 2 + ux * middle) - box // 2
        top = round(SCREEN / 2 + uy * middle) - box // 2
        points = []
        for radius, side in ((TICK_OUTER, 1), (TICK_OUTER, -1), (inner, -1), (inner, 1)):
            x = SCREEN / 2 + ux * radius - uy * side * TICK_WIDTH / 2 - left
            y = SCREEN / 2 + uy * radius + ux * side * TICK_WIDTH / 2 - top
            points.append((x * SS - 0.5, y * SS - 0.5))
        mask = Image.new("L", (box * SS, box * SS))
        ImageDraw.Draw(mask).polygon(points, fill=255)
        color = ImageColor.getrgb(NIGHT_TICK)
        if kind == "Day":
            t = min(max((hour - start) / (end - start), 0), 1) * 2
            k = min(int(t), 1)
            color = tuple(round(a + (b - a) * (t - k)) for a, b in zip(stops[k], stops[k + 1]))
        image.paste(Image.new("RGB", (box, box), color), (left, top), smooth(mask, (box, box)))
    return image


def ring_bands(image):
    """左半分を横に切り分ける (上端, 下端, 左端, 右端) の並び。面積の和が最小になるように選ぶ。"""
    half = SCREEN // 2
    left = image.crop((0, 0, half, SCREEN)).convert("L").point(lambda v: 255 if v else 0)
    spans = []
    for y in range(SCREEN):
        box = left.crop((0, y, half, y + 1)).getbbox()
        spans.append((box[0], box[2]) if box else (half, 0))
    best = [{0: (0, [])}] + [{} for _ in range(RING_BANDS)]
    for n in range(RING_BANDS):
        for start, (area, bands) in best[n].items():
            x0, x1 = half, 0
            for end in range(start + 1, SCREEN + 1):
                x0, x1 = min(x0, spans[end - 1][0]), max(x1, spans[end - 1][1])
                total = area + max(x1 - x0, 0) * (end - start)
                if end not in best[n + 1] or total < best[n + 1][end][0]:
                    best[n + 1][end] = (total, bands + [(start, end, x0, x1)])
    return best[RING_BANDS][SCREEN][1]


def save_image(name, alpha, color=255):
    """1色で塗り、濃淡は透明度として保存する。"""
    image = Image.new("RGBA", alpha.size, (color, color, color, 0))
    image.putalpha(alpha)
    image.save(os.path.join(IMAGES, name + ".png"), optimize=True)


# 常時表示の輪郭の形式。画面が黒いので、濃淡は透明度ではなく灰色で持てる。
# この形式は、透明度のある画像のおよそ10分の1しか、時計の画像用のメモリーを使わない
LINE_FORMAT = 'packingFormat="default" dithering="none" compress="true"'


def line_image(alpha, color=0x9A):
    """輪郭の絵。16段の灰色にし、真っ黒な所だけを透明にする。"""
    gray = alpha.point(lambda v: round(v / 17) * 17 * color // 255)
    return Image.merge("RGBA", (gray, gray, gray, gray.point(lambda v: 255 if v else 0)))


def main():
    os.makedirs(IMAGES, exist_ok=True)
    for old in os.listdir(IMAGES):
        os.remove(os.path.join(IMAGES, old))
    jobs = list(itertools.product(SHAPES, SLANTS, SIZES, WEIGHTS, PER_IMAGE))
    jobs += itertools.product(("Nagare",), ("Slanted",), SIZES, WEIGHTS, PER_IMAGE)
    with ProcessPoolExecutor() as pool:
        lists = list(zip(jobs, pool.map(draw_set, jobs)))
    names = [name for _, digits in lists for name in digits]
    sky_lists = []
    for size, (W, H) in SIZES.items():
        gradients = {**SKIES, **{name: stops for name, (stops, _) in PALETTES.items()}}
        skies = [f"Sky{sky_name}{size}" for sky_name in gradients]
        for sky_image, colors in zip(skies, gradients.values()):
            sky(colors, W, H).save(os.path.join(IMAGES, sky_image + ".png"), optimize=True)
        names += skies
        sky_lists.append(skies)
    rings = {kind: ring(kind) for kind in TICK_LENGTHS}
    bands = ring_bands(ImageChops.lighter(*rings.values()))
    ring_names = {}
    for kind, image in rings.items():
        for side in ("Left", "Right"):
            ring_names[kind, side] = [f"Ring{kind}{side}{i}" for i in range(RING_BANDS)]
            for name, (y0, y1, x0, x1) in zip(ring_names[kind, side], bands):
                if side == "Right":
                    x0, x1 = SCREEN - x1, SCREEN - x0
                image.crop((x0, y0, x1, y1)).save(os.path.join(IMAGES, name + ".png"), optimize=True)
            names += ring_names[kind, side]
    lines = {name for job, digits in lists if job[-1] == "Line" for name in digits}
    with open(os.path.join(IMAGES, "digits.xml"), "w") as f:
        f.write("<!-- tools/make_digits.py が書き出す。直接は編集しない -->\n<drawables>\n")
        for name in names:
            # 透明度のない画像は、読み込みが最も速い形式にする。この形式は透明度を持てない
            opaque = name.startswith(("Ring", "Sky"))
            how = 'packingFormat="default" dithering="none"' if opaque else 'packingFormat="png"'
            if name in lines:
                how = LINE_FORMAT
            f.write(f'    <bitmap id="{name}" filename="{name}.png" {how}/>\n')
        f.write("</drawables>\n")

    with open(os.path.join(FACE, "source", "Digits.mc"), "w") as f:
        f.write(DIGITS_HEAD.replace("PER_IMAGE_VALUES", ", ".join(map(str, PER_IMAGE.values()))))
        for i, (job, digits) in enumerate(lists):
            f.write(f"            case {i}: // {' '.join(job)}\n                return [\n")
            for k in range(0, len(digits), 2):
                f.write("                    " + ", ".join(f"all.{d}" for d in digits[k:k + 2]))
                f.write(",\n" if k + 2 < len(digits) else "\n")
            f.write("                ] as Array<ResourceId>;\n")
        f.write("        }\n        return [];\n    }\n\n"
                "    // 時のグラデーション。大きさごとに、Sun.mc の Sky の順、続けて配色の順\n    const SKIES = [\n")
        for skies in sky_lists:
            f.write("        [" + ", ".join(f"Rez.Drawables.{s}" for s in skies) + "],\n")
        f.write("    ] as Array<Array<ResourceId>>;\n\n    // 配色ごとの、アイコンの色\n    const PALETTE_COLORS = ["
                + ", ".join("0x" + icon[1:].upper() for _, icon in PALETTES.values())
                + "] as Array<Number>;\n\n"
                "    // グラデーションの上、中、下の色。SKIES の中の順\n    const SKY_STOPS = [\n")
        for stops in (*SKIES.values(), *(stops for stops, _ in PALETTES.values())):
            f.write("        [" + ", ".join("0x" + c[1:].upper() for c in stops) + "],\n")
        f.write("    ] as Array<Array<Number>>;\n\n"
                "    // ナガレの1文字の幅と高さ、続けて、時の十の位、一の位、分の十の位、一の位の左上。大きさごと\n"
                "    const BRUSH = [\n")
        for size in SIZES:
            box, places, _ = brush_layout(size)
            f.write("        [" + ", ".join(map(str, itertools.chain(box, *places))) + "],\n")
        f.write("    ] as Array<Array<Number>>;\n\n"
                "    // 外周の目盛り。左の昼、左の夜、右の昼、右の夜の順に、上から並べる\n    const RINGS = [\n")
        for side in ("Left", "Right"):
            for kind in TICK_LENGTHS:
                f.write("        [" + ", ".join(f"Rez.Drawables.{n}" for n in ring_names[kind, side]) + "],\n")
        f.write("    ] as Array<Array<ResourceId>>;\n\n"
                "    // その長方形の上端、高さ、左半分での左端、右半分での左端\n    const RING_BANDS = [\n")
        for y0, y1, x0, x1 in bands:
            f.write(f"        [{y0}, {y1 - y0}, {x0}, {SCREEN - x1}],\n")
        f.write("    ] as Array<Array<Number>>;\n}\n")

    # 一覧に出るアイコン
    s = 54
    big = Image.new("RGB", (s * 4, s * 4))
    pen = ImageDraw.Draw(big)
    pen.ellipse((0, 0, s * 4 - 1, s * 4 - 1), fill="#111")
    pen.arc((14, 14, s * 4 - 15, s * 4 - 15), 195, 345, fill="#ffc65c", width=12)
    pen.arc((14, 14, s * 4 - 15, s * 4 - 15), 345, 195, fill="#4d55a8", width=12)
    big = big.resize((s, s), Image.LANCZOS)
    six = draw_digit(6, 24, 28, "Bold", False)
    big.paste(Image.new("RGB", six.size, "#ff6f7d"), ((s - six.width) // 2, (s - six.height) // 2), six)
    big.save(os.path.join(FACE, "resources", "drawables", "launcher_icon.png"))


if __name__ == "__main__":
    main()
