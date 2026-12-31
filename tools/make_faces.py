#!/usr/bin/env python3
"""デイブレイク以外の文字盤の画像と、その一覧(Digits.mc)を書き出す。

使い方: python3 tools/make_faces.py [文字盤のフォルダー名 ...]   (PillowとNumPyが必要)

数字の形と縁の処理は make_digits.py、選べる配色は palettes.py のものを使う。
数字は、形に穴を開けた黒い板(Plate)を色の画像(Color)に重ねて色をつける。
白い数字は Fill、常時表示の輪郭は Line。どれも大きさ3つ、太さ3つの分を作る。
"""
import math
import os
import random
import shutil
import sys

import numpy as np
from PIL import Image, ImageChops, ImageColor, ImageDraw, ImageFilter

import make_digits as base
from make_digits import PAD, SCREEN, SS
from palettes import PALETTES

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
C = SCREEN / 2
WEIGHTS = ("Light", "Regular", "Bold")
SIZES = ("Small", "Medium", "Large")
SLANT = math.tan(math.radians(12))
LIGHT = base.WEIGHTS["Light"]
REGULAR = base.WEIGHTS["Regular"]
SKIES = list(base.SKIES.values())

# 数字の寸法(小、中、大)。元の絵の大きさは、大きい文字盤では「大」、ほかでは「中」に当たる
BIG = ((68, 81), (84, 100))


class Face:
    """1つの文字盤の作り方。design は元の絵の数字の幅と高さ、bold は太字の切れ込みと縦線の比。"""

    def __init__(self, sizes, design, bold, skew=0.0, gap=(6, 8, 8), row_gap=None,
                 kinds=("Plate", "Fill", "Line")):
        self.sizes = sizes
        self.design = design
        self.weights = {"Light": LIGHT, "Regular": REGULAR, "Bold": bold}
        self.skew = skew
        self.gap = gap
        self.row_gap = row_gap or gap
        self.kinds = kinds

    def left(self, i, column):
        return SCREEN // 2 + (self.gap[i] // 2 if column else -self.gap[i] // 2 - self.sizes[i][0])

    def top(self, i, row, column):
        W, H = self.sizes[i]
        half = self.row_gap[i] // 2
        y = SCREEN // 2 + (half if row else -half - H)
        return math.floor(y - (self.left(i, column) + W - C) * self.skew + 0.5) - PAD

    def cell_height(self, i):
        W, H = self.sizes[i]
        return H + math.ceil(W * self.skew) + 2 * PAD

    def block(self, i, rows):
        """数字全体を覆う長方形 (x0, y0, x1, y1)。rows=1なら時だけ。"""
        W = self.sizes[i][0]
        return (self.left(i, 0) - PAD, self.top(i, 0, 1),
                self.left(i, 1) + W + PAD, self.top(i, rows - 1, 0) + self.cell_height(i))

    def scale(self, i):
        return self.sizes[i][1] / self.design[1]


# ---- 画像の部品 ----

def rgb(color):
    return np.array(ImageColor.getrgb(color), float)


def gradient(colors, t, at=None):
    """0から1のtを色にする。atは色の位置。"""
    at = at or [i / (len(colors) - 1) for i in range(len(colors))]
    stops = np.array([rgb(c) for c in colors])
    return np.stack([np.interp(t, at, stops[:, k]) for k in range(3)], -1)


def dither(pixels):
    """画面の色(赤と青が32段、緑が64段)に合わせ、段の間は点を混ぜる。"""
    h, w = pixels.shape[:2]
    bayer = (np.array(base.BAYER)[np.arange(h)[:, None] % 4, np.arange(w) % 4] + 0.5) / 16
    top = np.array((31, 63, 31))
    steps = np.floor(np.clip(pixels, 0, 255) / 255 * top + bayer[..., None])
    return Image.fromarray(np.round(np.minimum(steps, top) * 255 / top).astype(np.uint8))


def render(box, paint, fine=4):
    """画面の座標の範囲boxを、色を返す関数paint(x, y)で塗る。1画素をfine×fineに分けて平均する。"""
    x0, y0, x1, y1 = box
    xs = x0 + (np.arange((x1 - x0) * fine) + 0.5) / fine
    ys = y0 + (np.arange((y1 - y0) * fine) + 0.5) / fine
    pixels = paint(*np.meshgrid(xs, ys))
    pixels = pixels.reshape(y1 - y0, fine, x1 - x0, fine, 3).mean((1, 3))
    return dither(pixels)


def correct(coverage):
    """縁の濃さの補正。0から1を0から255にする。"""
    return Image.fromarray(
        np.round(255 * np.clip(coverage, 0, 1) ** (1 / base.EDGE_GAMMA)).astype(np.uint8))


def shape(box, inside, fine=8):
    """inside(x, y)が真の所を塗った、縁のなめらかな濃淡。"""
    x0, y0, x1, y1 = box
    xs = x0 + (np.arange((x1 - x0) * fine) + 0.5) / fine
    ys = y0 + (np.arange((y1 - y0) * fine) + 0.5) / fine
    mask = inside(*np.meshgrid(xs, ys)).astype(float)
    return correct(mask.reshape(y1 - y0, fine, x1 - x0, fine).mean((1, 3)))


def segment(x, y, x0, y0, x1, y1, width):
    """端の丸い線の内側か。"""
    dx, dy = x1 - x0, y1 - y0
    t = np.clip(((x - x0) * dx + (y - y0) * dy) / (dx * dx + dy * dy), 0, 1)
    return np.hypot(x - x0 - t * dx, y - y0 - t * dy) <= width / 2


def polar(angle, radius):
    """真上が0度で時計回りの角度を、画面の座標にする。"""
    a = math.radians(angle)
    return C + radius * math.sin(a), C - radius * math.cos(a)


def turn(x, y):
    """画面の座標を、真上が0度で時計回りの角度(0から360)と半径にする。"""
    return np.degrees(np.arctan2(x - C, C - y)) % 360, np.hypot(x - C, y - C)


def tint(alpha, color):
    image = Image.new("RGBA", alpha.size, tuple(int(v) for v in rgb(color)) + (0,))
    image.putalpha(alpha)
    return image


# ---- 書き出し ----

class Output:
    def __init__(self, folder):
        self.folder = os.path.join(ROOT, folder)
        self.images = os.path.join(self.folder, "resources", "digits")
        shutil.rmtree(self.images, ignore_errors=True)
        os.makedirs(self.images)
        self.names = []
        self.code = []

    def save(self, name, image, small=False):
        image.save(os.path.join(self.images, name + ".png"), optimize=True)
        # 透明度のない画像は、読み込みが最も速い形式にする。この形式は透明度を持てない。
        # ただし圧縮が効かないので、枚数の多い絵はsmallでpngにする
        how = 'packingFormat="png"' if small or image.mode == "RGBA" else 'packingFormat="default" dithering="none"'
        self.names.append((name, how))
        return name

    def white(self, name, alpha, color=255):
        return self.save(name, tint(alpha, "#%02x%02x%02x" % ((color,) * 3)))

    def const(self, name, value, kind, note):
        self.code.append(f"    // {note}\n    const {name} = {value}{kind};\n")

    def table(self, name, rows, note):
        body = "".join("        [" + ", ".join(str(v) for v in row) + "],\n" for row in rows)
        self.code.append(f"    // {note}\n    const {name} = [\n{body}    ] as Array<Array<Number>>;\n")

    def picker(self, function, names, note):
        """番号から画像を選ぶ関数。起動を遅くしないよう、一覧は全部を一度に作らない。"""
        out = [f"    // {note}\n    function {function}(i as Number) as ResourceId {{\n        switch (i / 10) {{\n"]
        for k in range(0, len(names), 10):
            row = ",\n                        ".join(
                ", ".join(f"Rez.Drawables.{n}" for n in names[j:j + 5]) for j in range(k, min(k + 10, len(names)), 5))
            head = f"            case {k // 10}:\n" if k + 10 < len(names) else "            default:\n"
            out.append(f"{head}                return ([{row}] as Array<ResourceId>)[i % 10];\n")
        out.append("        }\n    }\n")
        self.code.append("".join(out))

    def close(self):
        write_accents(self)
        with open(os.path.join(self.images, "digits.xml"), "w") as f:
            f.write("<!-- tools/make_faces.py が書き出す。直接は編集しない -->\n<drawables>\n")
            for name, how in self.names:
                f.write(f'    <bitmap id="{name}" filename="{name}.png" {how}/>\n')
            f.write("</drawables>\n")
        with open(os.path.join(self.folder, "source", "Digits.mc"), "w") as f:
            f.write("// tools/make_faces.py が書き出す。直接は編集しない\nimport Toybox.Lang;\n\nmodule Digits {\n")
            f.write("\n".join(self.code) + "}\n")


def open_corners(face, i, image):
    """傾いた数字の上下にできる三角の余白を、板から除く。残すと、隣の段の数字の端を隠す。"""
    W, H = face.sizes[i]
    reach = face.row_gap[i] - 1  # 数字の端からここまでは黒く残し、段の間をどちらかの板で必ず覆う

    def outside(x, y):
        flat = y - PAD - (W - (x - PAD)) * face.skew
        return (flat < -reach) | (flat > H + reach)
    return ImageChops.lighter(image, shape((0, 0, *image.size), outside))


def write_digits(out, face, draw):
    """数字の画像と寸法。draw(n, 大きさの番号, 太さ, 輪郭か) は濃淡を返す。"""
    names = []
    for i, size in enumerate(SIZES):
        for weight in WEIGHTS:
            for kind in face.kinds:
                for n in range(10):
                    image = draw(n, i, weight, kind == "Line")
                    name = f"{kind}{weight}{size}{n}"
                    if kind == "Plate":
                        if face.skew and "Fill" not in face.kinds:
                            image = open_corners(face, i, image)
                        names.append(out.white(name, ImageChops.invert(image), 0))
                    else:
                        names.append(out.white(name, image, 0x9A if kind == "Line" else 255))
    numbers = " as Array<Number>"
    out.const("WIDTHS", [w for w, _ in face.sizes], numbers, "数字の幅。大きさ(小、中、大)の順")
    out.const("HEIGHTS", [h for _, h in face.sizes], numbers, "数字の高さ")
    out.const("GAPS", list(face.gap), numbers, "左右の数字の間")
    out.const("ROW_GAPS", list(face.row_gap), numbers, "時と分の間")
    out.const("SKEW", f"{face.skew:.5f}", "", "傾き。右へ1画素進むと上がる量")
    kinds = len(face.kinds)
    out.const("KINDS", kinds, "", "画像の種類の数")
    out.const("HOUR_KIND", face.kinds.index("Plate") if "Plate" in face.kinds else 0, "", "時に使う種類")
    out.const("MINUTE_KIND", face.kinds.index("Fill") if "Fill" in face.kinds else 0, "", "分に使う種類")
    out.const("MINUTE_COLORED", "false" if "Fill" in face.kinds else "true", "", "分にも色の画像を使うか")
    out.const("LINE_KIND", face.kinds.index("Line"), "", "常時表示の輪郭の種類")
    out.picker("digit", names, "((大きさ * 3 + 太さ) * KINDS + 種類) * 10 + 数字")


def block_digit(face, lanes=False):
    def draw(n, i, weight, line):
        base.SKEW, base.WEIGHTS = face.skew, face.weights
        W, H = face.sizes[i]
        if lanes and not line:
            return lane_digit(n, W, H, weight, face.scale(i))
        return base.draw_digit(n, W, H, weight, line, skew=face.skew)
    return draw


def write_colors(out, face, rows, variants, colors, paint, palette_variants=1):
    """数字の下に敷く色の画像。

    paint(x, y, variant, colors) は元の絵の大きさの座標で色を返す。variants は元の色での種類の数、
    colors はその色(種類の番号を渡すと返す関数でもよい)。そのあとに、選べる配色の分を
    palette_variants 種類ずつ足す。
    """
    names, corners = [], []
    for i, size in enumerate(SIZES):
        box = face.block(i, rows)
        f = face.scale(i)
        corners.append(box[:2])
        half = (face.sizes[i][1] + face.row_gap[i] / 2 + 1) if rows == 2 else 0

        def save(name, v, stops):
            def inside(x, y):
                pixels = paint((x - C) / f + C, (y - C) / f + C, v, stops)
                if face.skew and half:
                    # 板で覆われない、数字全体の上下の三角は黒くしておく
                    pixels[np.abs(y - C + (x - C) * face.skew) > half] = 0
                return pixels
            names.append(out.save(name, render(box, inside)))
        for v in range(variants):
            save(f"Color{size}{v}", v, colors(v) if callable(colors) else colors)
        for palette, (stops, _) in PALETTES.items():
            for v in range(palette_variants):
                save(f"Color{palette}{size}{v}", v, stops)
    out.const("COLORS", len(names) // 3, "", "1つの大きさの、色の画像の数")
    out.const("OWN_COLORS", variants, "", "そのうち、元の色の数。残りは選べる配色で、1つにつき PALETTE_VARIANTS 枚")
    out.const("PALETTE_VARIANTS", palette_variants, "", "選べる配色1つの、色の画像の数")
    out.table("COLOR_AT", corners, "色の画像の左上。大きさの順")
    out.picker("color", names, "大きさ * COLORS + 種類")


def write_accents(out):
    """選べる配色ごとの、アイコンなどの色。"""
    colors = ", ".join("0x" + icon[1:].upper() for _, icon in PALETTES.values())
    out.const("PALETTE_COLORS", f"[{colors}]", " as Array<Number>", "選べる配色ごとの、アイコンの色")


def write_ring(out, image):
    """1周分の動かない絵。左右対称の範囲に分け、中の空いた所は持たない。"""
    names, places = [], []
    for y0, y1, x0, x1 in base.ring_bands(image):
        for side, a, b in (("Left", x0, x1), ("Right", SCREEN - x1, SCREEN - x0)):
            names.append(out.save(f"Ring{side}{y0}", image.crop((a, y0, b, y1))))
            places.append((a, y0))
    out.table("RING_AT", places, "外周の絵の左上")
    out.picker("ring", names, "外周の絵。RING_AT の順")


def write_launcher(folder, face, colors, accent):
    s = 54
    big = Image.new("RGB", (s * 4, s * 4))
    pen = ImageDraw.Draw(big)
    pen.ellipse((0, 0, s * 4 - 1, s * 4 - 1), fill="#111")
    pen.arc((14, 14, s * 4 - 15, s * 4 - 15), 0, 360, fill=accent, width=8)
    big = big.resize((s, s), Image.LANCZOS)
    base.SKEW, base.WEIGHTS = face.skew, face.weights
    six = base.draw_digit(6, 24, 28, "Bold", False, skew=face.skew)
    ys = (np.arange(six.height) + 0.5) / six.height
    fill = Image.fromarray(np.repeat(gradient(colors, ys)[:, None], six.width, 1).astype(np.uint8))
    big.paste(fill, ((s - six.width) // 2, (s - six.height) // 2), six)
    target = os.path.join(ROOT, folder, "resources", "drawables")
    os.makedirs(target, exist_ok=True)
    big.save(os.path.join(target, "launcher_icon.png"))


# ---- 文字盤 ----

def heartbeat(folder):
    """分の位置を頂点に、外周の目盛りが波打つ。"""
    face = Face(((66, 80), (80, 96), (90, 108)), (80, 96), (0.105, 29 / 80))
    colors = ("#ff4b3a", "#ff8a4c", "#ffe3b8")
    out = Output(folder)
    write_digits(out, face, block_digit(face))
    write_colors(out, face, 1, 1, colors, lambda x, y, v, c: gradient(c, (y - 95) / 96))

    def ticks(minute, near, box, colors=colors):
        image = Image.new("RGB", (box[2] - box[0], box[3] - box[1]))
        for i in range(60):
            distance = abs((i - minute + 30) % 60 - 30) if near else 99
            e = math.exp(-(distance / 4.2) ** 2)
            color = gradient(colors, (1 - e) * 0.8) if e > 0.04 else rgb("#8d8a86")
            ends = (*polar(i * 6, 191), *polar(i * 6, 184 - 34 * e))
            part = [math.floor(min(ends[k], ends[k + 2])) - 4 for k in (0, 1)]
            part += [math.ceil(max(ends[k], ends[k + 2])) + 4 for k in (0, 1)]
            if part[0] >= box[2] or part[2] <= box[0] or part[1] >= box[3] or part[3] <= box[1]:
                continue
            mask = shape(part, lambda x, y: segment(x, y, *ends, 2 + 3 * e))
            solid = Image.new("RGB", mask.size, tuple(int(round(v)) for v in color))
            image.paste(solid, (part[0] - box[0], part[1] - box[1]), mask)
        return image

    write_ring(out, ticks(0, False, (0, 0, SCREEN, SCREEN)))
    names, places = [], []
    for palette, minute in [(p, m) for p in ("", *PALETTES) for m in range(60)]:
        points = [polar((minute + k) * 6, r) for k in range(-9, 10) for r in (194, 184 - 34 * math.exp(-(k / 4.2) ** 2) - 4)]
        box = [max(0, math.floor(min(p[k] for p in points))) for k in (0, 1)]
        box += [min(SCREEN, math.ceil(max(p[k] for p in points))) for k in (0, 1)]
        stops = PALETTES[palette][0] if palette else colors
        names.append(out.save(f"Wave{palette}{minute}", ticks(minute, True, box, stops), True))
        if not palette:
            places.append(box[:2])
    out.table("WAVE_AT", places, "波の絵の左上。分の順")
    out.picker("wave", names, "波の絵。その範囲の外周の目盛りも含む。配色 * 60 + 分")
    out.close()
    write_launcher(folder, face, colors, colors[0])


def afterglow(folder):
    """数字に斜めの切れ目が走り、外周は分に合わせて1周する。"""
    face = Face((*BIG, (94, 112)), (94, 112), (15 / 112, 33 / 94), SLANT, kinds=("Plate", "Line"))
    colors = ("#ffd34d", "#ff7a3c", "#f0386b", "#8b2fc9")

    def paint(x, y, v, colors):
        pixels = gradient(colors, (y - 75) / 240)
        flat = y + (x - C) * SLANT
        for i in range(11):
            pixels[np.abs(flat - 112 - i * 19.5) < (1 + i * 0.12) / 2] = 0
        return pixels

    out = Output(folder)
    write_digits(out, face, block_digit(face))
    write_colors(out, face, 2, 1, colors, paint)
    names, places = [], []
    for palette, sector in [(p, k) for p in ("", *PALETTES) for k in range(12)]:
        stops = PALETTES[palette][0] if palette else colors
        points = [polar(sector * 30 + a, r) for a in range(-1, 32) for r in (185, 193)]
        box = [math.floor(min(p[k] for p in points)) for k in (0, 1)]
        box += [math.ceil(max(p[k] for p in points)) for k in (0, 1)]
        if not palette:
            places.append(box[:2])
        for filled in range(6):  # 塗った分の数
            def arc(x, y, a0, a1, width):
                angle, radius = turn(x, y)
                angle = (angle - sector * 30 + 180) % 360 - 180
                return (angle >= a0) & (angle < a1) & (np.abs(radius - 189) <= width / 2)
            # 隣の絵との境目に隙間が見えないよう、両端を少し延ばす
            lit = shape(box, lambda x, y: arc(x, y, -0.3, filled * 6 + (0.3 if filled == 5 else 0), 7) & (filled > 0))
            track = shape(box, lambda x, y: arc(x, y, filled * 6 - (0.3 if filled == 0 else 0), 30.3, 3) & (filled < 5))
            ys = np.arange(box[1], box[3]) + 0.5
            row = gradient(stops, (ys - 75) / 240)[:, None]
            pixels = np.repeat(row, box[2] - box[0], 1)
            a = np.asarray(lit)[..., None] > np.asarray(track)[..., None]
            pixels = np.where(a, pixels, rgb("#3a3a3d"))
            image = Image.fromarray(np.round(pixels).astype(np.uint8)).convert("RGBA")
            image.putalpha(ImageChops.lighter(lit, track))
            names.append(out.save(f"Sector{palette}{sector}x{filled}", image))
    out.table("SECTOR_AT", places, "外周を12に分けた絵の左上")
    out.picker("sector", names, "(配色 * 12 + 何番目か) * 6 + 塗った分の数")
    out.close()
    write_launcher(folder, face, colors, colors[2])


TILE = (144, 152)  # 光の絵を分ける大きさ。点の混ぜ方がつながるよう4の倍数にする


def luminous(folder):
    """分の位置から光が広がり、数字を照らす。"""
    face = Face((*BIG, (96, 112)), (96, 112), (0.105, 35 / 96), kinds=("Plate", "Line"))
    colors = ("#f4fff0", "#7df5c0", "#1fa7c4", "#3558d8", "#4a35b0")
    out = Output(folder)
    write_digits(out, face, block_digit(face))
    x0, y0, x1, y1 = face.block(2, 2)
    # 光の中心は半径176の円を回る。中心から見た数字の範囲を全部覆う1枚を作り、分けて持つ
    half = (177 + (x1 - x0) // 2, 177 + (y1 - y0) // 2)
    nx, ny = (math.ceil(2 * h / t) for h, t in zip(half, TILE))
    names = []
    for palette in ("", *PALETTES):
        stops = colors
        if palette:  # 光の中心ほど明るくする
            dark, middle, light = (rgb(c) for c in PALETTES[palette][0])
            stops = ["#%02x%02x%02x" % tuple(int(v) for v in c)
                     for c in (light * 0.4 + 153, light, middle, dark, dark * 0.8)]
        whole = render((0, 0, nx * TILE[0], ny * TILE[1]), lambda x, y: gradient(
            stops, np.hypot(x - half[0], y - half[1]) / 330, (0, 0.22, 0.5, 0.8, 1)), 1)
        for j in range(ny):
            for i in range(nx):
                left, top = i * TILE[0], j * TILE[1]
                # 1分に1回しか使わないので、選べる配色は小さくなる形式にする
                names.append(out.save(f"Glow{palette}{j}x{i}", whole.crop(
                    (left, top, left + TILE[0], top + TILE[1])), bool(palette)))
    out.const("GLOW_CENTER", list(half), " as Array<Number>", "光の絵の中での、光の中心")
    out.const("GLOW_TILE", list(TILE), " as Array<Number>", "分けた1枚の大きさ")
    out.const("GLOW_COLUMNS", nx, "", "横に並ぶ数")
    out.const("GLOW_ROWS", ny, "", "縦に並ぶ数")
    out.picker("glow", names, "光の絵。配色ごとに、左上から横に並ぶ")

    full = (0, 0, SCREEN, SCREEN)
    circle = shape(full, lambda x, y: np.abs(np.hypot(x - C, y - C) - 190) <= 1, 4)
    ring = Image.new("RGB", circle.size)
    ring.paste(Image.new("RGB", circle.size, "#2f3336"), (0, 0), circle)
    write_ring(out, ring)
    lights = ", ".join("0x" + stops[2][1:].upper() for stops, _ in PALETTES.values())
    out.const("PALETTE_LIGHTS", f"[{lights}]", " as Array<Number>", "選べる配色ごとの、分を示す弧の色")
    names, places = [], []
    for minute in range(60):
        points = [polar(minute * 6 + a, r) for a in range(-11, 12) for r in (183, 193)]
        box = [math.floor(min(p[k] for p in points)) for k in (0, 1)]
        box += [math.ceil(max(p[k] for p in points)) for k in (0, 1)]

        def beam(x, y):
            angle, radius = turn(x, y)
            near = np.abs((angle - minute * 6 + 180) % 360 - 180) <= 9
            inside = near & (np.abs(radius - 188) <= 4)
            for side in (-9, 9):
                px, py = polar(minute * 6 + side, 188)
                inside |= np.hypot(x - px, y - py) <= 4
            return inside
        names.append(out.white(f"Beam{minute}", shape(box, beam)))
        places.append(box[:2])
    out.table("BEAM_AT", places, "分を示す弧の左上。分の順")
    out.picker("beam", names, "分を示す弧")
    out.close()
    write_launcher(folder, face, colors[1:], "#eafff2")


def terrain(seed):
    """元の絵と同じ乱数で作る起伏。高さと傾きの大きさを返す関数と、線を引く高さを返す。"""
    rs = np.random.RandomState(seed)
    hills = []
    for _ in range(16):
        cx, cy = rs.uniform(20, 370, 2)
        s = rs.uniform(38, 80)
        hills.append((cx, cy, s, rs.uniform(-1, 1.3)))

    def height(x, y):
        z, gx, gy = 0, 0, 0
        for cx, cy, s, a in hills:
            part = a * np.exp(-((x - cx) ** 2 + (y - cy) ** 2) / 2 / s / s)
            z, gx, gy = z + part, gx - part * (x - cx) / s / s, gy - part * (y - cy) / s / s
        return z, np.hypot(gx, gy)
    grid = np.linspace(0, SCREEN, 131)
    z = height(*np.meshgrid(grid, grid))[0]
    return height, np.linspace(z.min(), z.max(), 11)[1:-1]


def contour(folder):
    """等高線を刻んだ数字。地形は1時間ごとに変わる。"""
    face = Face((*BIG, (98, 114)), (98, 114), (17 / 114, 34 / 98), kinds=("Plate", "Line"))
    colors = ("#d9f27a", "#3ecf8e", "#138a9c", "#2a4fb8")
    out = Output(folder)
    write_digits(out, face, block_digit(face))
    write_colors(out, face, 2, 1, colors, lambda x, y, v, c: gradient(
        c if c is colors else c[::-1], ((x - 110) * 170 + (y - 80) * 230) / (170 ** 2 + 230 ** 2)))
    box = face.block(2, 2)
    names = []
    for hour in range(24):
        height, levels = terrain(hour + 3)

        def lines(x, y):
            z, slope = height(x, y)
            gap = np.min([np.abs(z - v) for v in levels], 0)
            return gap <= 0.9 * np.maximum(slope, 1e-9)
        names.append(out.white(f"Terrain{hour}", shape(box, lines, 4), 0))
    out.const("TERRAIN_AT", list(box[:2]), " as Array<Number>", "等高線の左上")
    out.picker("terrain", names, "等高線。時の順")
    out.close()
    write_launcher(folder, face, colors, colors[1])


def erode(mask, distance):
    """形を内側へ縮める。少しずつ縮めて、狭い切れ込みを飛び越えないようにする。"""
    steps = math.ceil(distance / (1.5 * SS))
    r = distance / steps
    for _ in range(steps):
        inner = mask
        for i in range(32):
            a = math.tau * i / 32
            inner = ImageChops.darker(inner, ImageChops.offset(mask, round(r * math.cos(a)), round(r * math.sin(a))))
        mask = inner
    return mask


def lane_digit(n, W, H, weight, scale):
    """縁に沿って内側へ並ぶ、トラックのレーンのような線で描いた数字。"""
    margin = 4
    size = (W + 2 * margin, H + math.ceil(W * base.SKEW) + 2 * margin)
    solid = Image.new("L", (size[0] * SS, size[1] * SS))
    pen = ImageDraw.Draw(solid)
    for add, points in base.digit(n, W, H, weight):
        pen.polygon([((x + margin) * SS - 0.5, (y + (W - x) * base.SKEW + margin) * SS - 0.5)
                     for x, y in points], fill=255 if add else 0)
    lanes = Image.new("L", solid.size)
    # 小さくしても線と隙間が潰れないよう、間隔は少しだけ縮める
    pitch, width = 4.9 * max(scale, 0.86), 3.1 * max(scale, 0.86)
    outer = solid
    for _ in range(4):
        inner = erode(outer, width * SS)
        lanes = ImageChops.lighter(lanes, ImageChops.subtract(outer, inner))
        outer = erode(inner, (pitch - width) * SS)
        if not outer.getbbox():
            break
    image = base.smooth(lanes, size)
    cut = margin - PAD
    return image.crop((cut, cut, size[0] - cut, size[1] - cut))


def tracklane(folder):
    """数字がトラックのレーンになる。"""
    face = Face((*BIG, (94, 112)), (94, 112), (12 / 112, 33 / 94), SLANT, kinds=("Plate", "Line"))
    colors = ("#ff9f45", "#ff5d6c", "#c04bd6")
    out = Output(folder)
    write_digits(out, face, block_digit(face, lanes=True))
    write_colors(out, face, 2, 1, colors, lambda x, y, v, c: gradient(c, (y - 80) / 230))
    out.close()
    write_launcher(folder, face, colors, colors[1])


ECHOES = (9, 19, 31, 45, 61)  # 数字から輪郭線までの距離


def distances(face, i, n, fine=2):
    """数字nの外側の、数字までの距離。穴の中は0。左上は数字の枠から余白Mだけ外。"""
    M = 92
    W, H = face.sizes[i]
    ss = 8
    size = (W + 8, H + math.ceil(W * face.skew) + 8)
    image = Image.new("L", (size[0] * ss, size[1] * ss))
    pen = ImageDraw.Draw(image)
    base.WEIGHTS = face.weights
    for add, points in base.digit(n, W, H, "Bold"):
        pen.polygon([((x + 4) * ss - 0.5, (y + (W - x) * face.skew + 4) * ss - 0.5) for x, y in points],
                    fill=255 if add else 0)
    ImageDraw.floodfill(image, (0, 0), 128)
    solid = np.asarray(image) != 128
    edge = solid & ~(np.roll(solid, 1, 0) & np.roll(solid, -1, 0) & np.roll(solid, 1, 1) & np.roll(solid, -1, 1))
    ey, ex = np.nonzero(edge)
    ex, ey = (ex + 0.5) / ss - 4 + PAD, (ey + 0.5) / ss - 4 + PAD
    w, h = (W + 2 * PAD + 2 * M) * fine, (face.cell_height(i) + 2 * M) * fine
    xs, ys = (np.arange(w) + 0.5) / fine - M, (np.arange(h) + 0.5) / fine - M
    result = np.empty((h, w), np.float32)
    for r, y in enumerate(ys):
        result[r] = np.sqrt(((xs[:, None] - ex) ** 2 + (y - ey) ** 2).min(1))
    px = np.clip(((xs - PAD + 4) * ss).astype(int), 0, solid.shape[1] - 1)
    py = np.clip(((ys - PAD + 4) * ss).astype(int), 0, solid.shape[0] - 1)
    result[solid[py][:, px]] = 0
    return M, result


def echoes(face, i, fields, digits, fine=2):
    """4つの数字(時の十、一、分の十、一)を囲む輪郭線。線の濃さと、外ほど薄くする割合を返す。"""
    N = SCREEN * fine
    field = np.full((N, N), 999, np.float32)
    for k, n in enumerate(digits):
        M, part = fields[n]
        x, y = (face.left(i, k % 2) - PAD - M) * fine, (face.top(i, k // 2, k % 2) - M) * fine
        a, b = max(0, -y), max(0, -x)
        c, d = min(part.shape[0], N - y), min(part.shape[1], N - x)
        view = field[y + a:y + c, x + b:x + d]
        np.minimum(view, part[a:c, b:d], out=view)
    # へこみの角を丸め、「1」の脇のような細い隙間は塞ぐ。塞がないと、隙間の中で線が重なる
    closing = 12 * face.scale(i)
    r = closing * fine
    field = np.pad(field, math.ceil(r) + 8, mode="edge")  # np.rollで反対の端が混ざるのを防ぐ
    smooth = field.copy()
    for k in range(64):
        a = math.tau * k / 64
        dy, dx = round(r * math.sin(a)), round(r * math.cos(a))
        np.maximum(smooth, np.roll(field, (dy, dx), (0, 1)), out=smooth)
    # ずらす量を整数に丸めたための、細かいぎざぎざをならす
    for axis in (0, 1):
        for reach in (1, 2, 3):
            smooth = (np.roll(smooth, reach, axis) + 2 * smooth + np.roll(smooth, -reach, axis)) / 4
    edge = math.ceil(r) + 8
    smooth = smooth[edge:-edge, edge:-edge] - closing
    # 塞いだ隙間の口では値の変わり方が緩い。傾きで割って、線までの距離に直す
    slope = np.clip(np.hypot(*np.gradient(smooth)) * fine * 1.15, 0.05, 1)
    alpha = np.zeros((SCREEN, SCREEN))
    fade = np.zeros((SCREEN, SCREEN))
    for k, distance in enumerate(ECHOES):
        width = 3 - 0.3 * k
        # 数字の間に閉じ込められた線は描かない。外から届く所だけを残す
        coarse = smooth[3::6, 3::6] > distance
        reach = np.zeros_like(coarse)
        reach[0], reach[-1], reach[:, 0], reach[:, -1] = coarse[0], coarse[-1], coarse[:, 0], coarse[:, -1]
        while True:
            grown = reach.copy()
            grown[1:] |= reach[:-1]
            grown[:-1] |= reach[1:]
            grown[:, 1:] |= reach[:, :-1]
            grown[:, :-1] |= reach[:, 1:]
            grown &= coarse
            if (grown == reach).all():
                break
            reach = grown
        near = reach.copy()
        for _ in range(2):
            wide = near.copy()
            wide[1:] |= near[:-1]
            wide[:-1] |= near[1:]
            wide[:, 1:] |= near[:, :-1]
            wide[:, :-1] |= near[:, 1:]
            near = wide
        near = np.repeat(np.repeat(near, 6, 0), 6, 1)[:N, :N]
        line = np.clip((width / 2 - np.abs(smooth - distance) / slope) * fine + 0.5, 0, 1) * near
        line = line.reshape(SCREEN, fine, SCREEN, fine).mean((1, 3))
        fade[line > alpha] = np.interp(k / 4, (0, 0.5, 1), (1, 0.66, 0.31))
        alpha = np.maximum(alpha, line)
    return alpha, fade


def echo_image(alpha, fade, box):
    """白い線。色は時計がつける。"""
    x0, y0, x1, y1 = box
    # 枚数が多いので、濃淡を16段に減らして小さくする。画面の色の段より細かい
    levels = np.asarray(correct(alpha[y0:y1, x0:x1])) * fade[y0:y1, x0:x1]
    return Image.fromarray((np.round(levels / 17) * 17).astype(np.uint8))


def echo_boxes(face, i):
    """上、下、左、右の範囲。上は時の2桁、下は分の2桁、左は十の位、右は一の位だけで決まる。"""
    # 下の境は、分の「4」の足元の隙間より上に置く。そこの線は十の位の形でも変わる
    top = SCREEN // 2 - round(78 * face.scale(i))
    bottom = SCREEN // 2 + round(40 * face.scale(i))
    return ((0, 0, SCREEN, top), (0, bottom, SCREEN, SCREEN),
            (0, top, SCREEN // 2, bottom), (SCREEN // 2, top, SCREEN, bottom))


def ridgeline(folder):
    """数字の輪郭が、外へ向かって薄れながら広がる。"""
    face = Face(((66, 80), (78, 94), (88, 106)), (78, 94), (0.105, 29 / 78), SLANT)
    colors = ("#4cc9ff", "#8fe3ff", "#fff4d6")
    out = Output(folder)
    write_digits(out, face, block_digit(face))
    write_colors(out, face, 1, 1, colors, lambda x, y, v, c: gradient(c, (y - 85) / 110))
    names, places = [], []
    for i, size in enumerate(SIZES):
        # 線の形は太字の数字から作り、どの太さでも同じものを使う。細い数字は太字の内側に収まる
        fields = [distances(face, i, n) for n in range(10)]
        boxes = echo_boxes(face, i)
        cases = [(f"Top{v}", 0, (v // 10, v % 10, 0, 0)) for v in range(24)]
        cases += [(f"Bottom{v}", 1, (0, 0, v // 10, v % 10)) for v in range(60)]
        cases += [(f"Left{h}{m}", 2, (h, 0, m, 0)) for h in range(3) for m in range(6)]
        cases += [(f"Right{h}{m}", 3, (0, h, 0, m)) for h in range(10) for m in range(10)]
        for name, side, digits in cases:
            alpha, fade = echoes(face, i, fields, digits)
            x0, y0, x1, y1 = boxes[side]
            ys, xs = np.nonzero(alpha[y0:y1, x0:x1] > 0.004)
            box = (x0 + int(xs.min()), y0 + int(ys.min()), x0 + int(xs.max()) + 1, y0 + int(ys.max()) + 1)
            names.append(out.white(f"{name}{size}", echo_image(alpha, fade, box)))
            places.append(box[:2])
    out.const("ECHO_SET", len(names) // 3, "", "1つの大きさの輪郭線の数")
    out.const("ECHO_START", [0, 24, 84, 102], " as Array<Number>", "上、下、左、右の最初の番号")
    out.picker("echo", names, "輪郭線。大きさごとに、上(時)、下(分)、左(時の十*6+分の十)、右(時の一*10+分の一)")
    # 番号ごとの位置は配列にすると重いので、1つの数にまとめて文字列で持つ
    out.const("ECHO_AT", '"' + "".join(f"{x:03d}{y:03d}" for x, y in places) + '"', "",
              "輪郭線の左上。xとyを3桁ずつ並べる")
    out.close()
    write_launcher(folder, face, colors, colors[0])


HORIZON_TILT = math.tan(math.radians(6))
HORIZONS = (150, 161)  # 時が太字のとき、それ以外のときの、地平線の高さ


def horizon(folder):
    """地平線が時の数字を横切る。上は空の色、下は白。"""
    face = Face((*BIG, (98, 116)), (98, 116), (0.105, 36 / 98))

    def paint(x, y, v, colors):
        level = HORIZONS[v % 2]
        pixels = gradient(colors, (y - 74) / (level + 5 - 74))
        below = (y - level + (x - C) * HORIZON_TILT) * math.cos(math.radians(6))
        pixels[below > -3] = 0
        pixels[below >= 3] = 255
        return pixels

    out = Output(folder)
    write_digits(out, face, block_digit(face))
    write_colors(out, face, 1, 8, lambda v: SKIES[v // 2], paint, 2)
    names, places = [], []
    for i, size in enumerate(SIZES):
        inner = 109 * face.scale(i)
        for side, x0, x1 in (("Left", 0, C - inner), ("Right", C + inner, SCREEN)):
            ys = [-(x - C) * HORIZON_TILT for x in (x0, x1)]
            box = (math.floor(x0), math.floor(min(ys)) - 3, math.ceil(x1), math.ceil(max(ys)) + 3)
            names.append(out.white(f"Edge{side}{size}", shape(box, lambda x, y: (
                np.abs(y + (x - C) * HORIZON_TILT) * math.cos(math.radians(6)) <= 1.5) & (x >= x0) & (x <= x1))))
            places.append(box[:2])
    out.table("EDGE_AT", places, "数字の外に出る地平線の左上。yは地平線の高さとの差。大きさごとに左、右")
    out.picker("edge", names, "数字の外に出る地平線")
    out.table("LEVELS", [[round(C + (h - C) * face.scale(i)) for h in HORIZONS] for i in range(3)],
              "地平線の高さ。大きさごとに、時が太字のとき、それ以外のとき")
    lines = ", ".join("0x" + stops[2][1:].upper() for stops, _ in PALETTES.values())
    out.const("PALETTE_LINES", f"[{lines}]", " as Array<Number>", "選べる配色ごとの、地平線の色")
    out.close()
    write_launcher(folder, face, SKIES[0], SKIES[0][2])


def summit(folder):
    """時の数字の中に、空と山並みが見える。"""
    face = Face((*BIG, (98, 116)), (98, 116), (15 / 116, 35 / 98))

    def ridge(y, amp, seed, step=26):
        r = random.Random(seed)
        points, x, k = [], 0, 0
        while x <= 400:
            points.append((x, y + (amp if k % 2 else -amp) * r.uniform(0.3, 1)))
            x += step * r.uniform(0.7, 1.3)
            k += 1
        return list(zip(*points))
    ridges = [ridge(132, 13, 3), ridge(155, 12, 8), ridge(176, 10, 5, 20)]

    def paint(x, y, v, colors):
        pixels = gradient(colors, (y - 75) / 75)
        for (xs, ys), white in zip(ridges, (0, 0.3, 0.62)):
            pixels[y >= np.interp(x, xs, ys)] = gradient((colors[0], "#ffffff"), white)
        return pixels

    out = Output(folder)
    write_digits(out, face, block_digit(face))
    write_colors(out, face, 1, 4, lambda v: SKIES[v], paint)
    out.close()
    write_launcher(folder, face, SKIES[0], SKIES[0][0])


def skeleton(n, x, y, W, H, r):
    """1本の線で書く数字。線の中心の (点の並び, 閉じているか) を返す。"""
    R, B, m = x + W, y + H, y + H / 2

    def path(*parts):
        points = []
        for part in parts:
            if len(part) == 2:
                points.append(part)
            else:
                (ax, ay), (bx, by), (cx, cy) = points[-1], part[:2], part[2:]
                for k in range(1, 17):
                    t = k / 16
                    points.append(((1 - t) ** 2 * ax + 2 * t * (1 - t) * bx + t * t * cx,
                                   (1 - t) ** 2 * ay + 2 * t * (1 - t) * by + t * t * cy))
        return points
    oval = path((x + r, y), (R - r, y), (R, y, R, y + r), (R, B - r), (R, B, R - r, B),
                (x + r, B), (x, B, x, B - r), (x, y + r), (x, y, x + r, y))
    return {
        0: [(oval, True)],
        1: [(path((x + W * .12, y + H * .2), (x + W * .6, y), (x + W * .6, B)), False)],
        2: [(path((x, y + r), (x, y, x + r, y), (R - r, y), (R, y, R, y + r), (R, m - r), (R, m, R - r, m),
                  (x + r, m), (x, m, x, m + r), (x, B), (R, B)), False)],
        3: [(path((x, y), (R - r, y), (R, y, R, y + r), (R, m - r), (R, m, R - r, m), (x + W * .3, m)), False),
            (path((R - r, m), (R, m, R, m + r), (R, B - r), (R, B, R - r, B), (x, B)), False)],
        4: [(path((x + W * .62, y), (x, y + H * .7), (R, y + H * .7)), False),
            (path((x + W * .72, y + H * .42), (x + W * .72, B)), False)],
        5: [(path((R, y), (x, y), (x, m), (R - r, m), (R, m, R, m + r), (R, B - r), (R, B, R - r, B), (x, B)), False)],
        6: [(path((R - W * .06, y), (x + r, y), (x, y, x, y + r), (x, B - r), (x, B, x + r, B), (R - r, B),
                  (R, B, R, B - r), (R, m + r), (R, m, R - r, m), (x, m)), False)],
        7: [(path((x, y), (R, y), (x + W * .35, B)), False)],
        8: [(oval, True), ([(x, m), (R, m)], False)],
        9: [(path((x + W * .06, B), (R - r, B), (R, B, R, B - r), (R, y + r), (R, y, R - r, y), (x + r, y),
                  (x, y, x, y + r), (x, m - r), (x, m, x + r, m), (R, m)), False)],
    }[n]


STROKES = {"Light": 13, "Regular": 21, "Bold": 30}  # 線の太さ。元の絵は30


def solstice(folder):
    """日の出と日の入りを結ぶ線より上が昼。線をまたぐ数字は、色が入れ替わる。"""
    face = Face(((78, 109), (92, 129), (106, 148)), (106, 148), REGULAR, gap=(6, 8, 8), row_gap=(12, 14, 16),
                kinds=("Fill", "Line"))

    def draw(n, i, weight, line):
        W, H = face.sizes[i]
        width = STROKES[weight] * face.scale(i)
        margin = 4
        size = (W + 2 * margin, H + 2 * margin)
        image = Image.new("L", (size[0] * SS, size[1] * SS))
        pen = ImageDraw.Draw(image)
        half = width / 2
        # 外側の角の丸みは、太さによらず同じにする
        paths = skeleton(n, margin + half, margin + half, W - width, H - width, 37 * face.scale(i) - half)
        for points, closed in paths:
            for (ax, ay), (bx, by) in zip(points, points[1:]):
                length = math.hypot(bx - ax, by - ay)
                if length < 1e-6:
                    continue
                nx, ny = (by - ay) / length * half, (ax - bx) / length * half
                pen.polygon([(px * SS - 0.5, py * SS - 0.5) for px, py in
                             ((ax + nx, ay + ny), (bx + nx, by + ny), (bx - nx, by - ny), (ax - nx, ay - ny))], fill=255)
            corners = list(zip(points, points[1:], points[2:]))
            if closed:
                corners.append((points[-2], points[0], points[1]))
            for (ax, ay), (px, py), (bx, by) in corners:
                a0, a1 = math.atan2(py - ay, px - ax), math.atan2(by - py, bx - px)
                if abs((a1 - a0 + math.pi) % math.tau - math.pi) > 0.4:
                    pen.ellipse([(px - half) * SS - 0.5, (py - half) * SS - 0.5,
                                 (px + half) * SS - 0.5, (py + half) * SS - 0.5], fill=255)
                    continue
                # 曲線の途中は、線の隙間だけを埋める。円を置くと、線の端から丸くはみ出す
                for side in (half, -half):
                    pen.polygon([(vx * SS - 0.5, vy * SS - 0.5) for vx, vy in (
                        (px, py), (px + side * math.sin(a0), py - side * math.cos(a0)),
                        (px + side * math.sin(a1), py - side * math.cos(a1)))], fill=255)
        # 継ぎ目に残る細い隙間を塞ぐ。残すと、常時表示の輪郭に余計な線が出る
        image = image.filter(ImageFilter.MaxFilter(5)).filter(ImageFilter.MinFilter(5))
        if line:
            image = base.outline(image)
        image = base.smooth(image, size)
        cut = margin - PAD
        return image.crop((cut, cut, size[0] - cut, size[1] - cut))

    out = Output(folder)
    write_digits(out, face, draw)
    out.close()
    write_launcher(folder, Face(BIG, (84, 100), (0.105, 31 / 84)), ("#ffb000", "#ffb000"), "#ffb000")


FACES = (heartbeat, afterglow, luminous, contour, tracklane, ridgeline, horizon, summit, solstice)

if __name__ == "__main__":
    for make in FACES:
        if len(sys.argv) < 2 or make.__name__ in sys.argv[1:]:
            os.makedirs(os.path.join(ROOT, make.__name__, "source"), exist_ok=True)
            make(make.__name__)
            print(make.__name__)
