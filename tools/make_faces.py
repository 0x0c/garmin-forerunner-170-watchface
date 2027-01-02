#!/usr/bin/env python3
"""デイブレイク以外の文字盤の画像と、その一覧(Digits.mc)を書き出す。

使い方: python3 tools/make_faces.py [文字盤のフォルダー名 ...]   (PillowとNumPyが必要)

数字の形と縁の処理は make_digits.py、選べる配色は palettes.py のものを使う。
数字は、形に穴を開けた黒い板(Plate)を、色か白の上に重ねて作る。常時表示の輪郭は Line。
どれも、数字の形、傾き、大きさ、太さの組み合わせの分を作る。並びは make_digits.py と同じ。

板は、4つの数字で画面を平行四辺形に分け合う(class Cells)。自分の受け持ちの外は透明なので、
傾いた数字や筆の字のように枠が重なっても、隣の数字を消さない。4つの受け持ちの外に残る色は、
時計が黒い多角形で隠す。

色の画像(Color)は縦のグラデーションだけを持つ細い帯で、時計が横に並べる。切れ目や山並みは、
配色によらない別の画像を重ねる。
"""
import itertools
import json
import math
import multiprocessing
import os
import random
import re
import shutil
import sys

from xml.sax.saxutils import escape

import numpy as np
from PIL import Image, ImageChops, ImageColor, ImageDraw, ImageFilter

import make_digits as base
from make_digits import PAD, PER_IMAGE, SCREEN, SS
from palettes import PALETTES

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
C = SCREEN / 2
WEIGHTS = ("Light", "Regular", "Bold")
SIZES = ("Small", "Medium", "Large")
SLANT = math.tan(math.radians(12))
SHAPE_WEIGHTS = dict(base.WEIGHTS)  # 1本の線で書く文字盤でも、ほかの形の太さはこれにする
LIGHT = base.WEIGHTS["Light"]
REGULAR = base.WEIGHTS["Regular"]
SKIES = list(base.SKIES.values())

# 数字の寸法(小、中、大)。元の絵の大きさは、大きい文字盤では「大」、ほかでは「中」に当たる
BIG = ((68, 81), (84, 100))


class Face:
    """1つの文字盤の作り方。design は元の絵の数字の幅と高さ、bold は太字の切れ込みと縦線の比。

    shapes は選べる数字の形、slants は選べる傾き。1つずつなら、設定に出ない。skew は選ぶ前の傾き。
    brush はナガレの大きさ。デイブレイクに対する比。
    """

    def __init__(self, sizes, design, bold, skew=0.0, gap=(6, 8, 8), row_gap=None,
                 shapes=(*base.SHAPES, "Nagare"), slants=("Slanted", "Upright"), brush=1.0):
        self.sizes = sizes
        self.design = design
        self.weights = {"Light": LIGHT, "Regular": REGULAR, "Bold": bold}
        self.skew = skew
        self.gap = gap
        self.row_gap = row_gap or gap
        self.shapes = shapes
        self.slants = slants
        self.brush = brush
        self.known = {}

    def left(self, i, column):
        return SCREEN // 2 + (self.gap[i] // 2 if column else -self.gap[i] // 2 - self.sizes[i][0])

    def top(self, i, row, column, skew=None):
        W, H = self.sizes[i]
        half = self.row_gap[i] // 2
        y = SCREEN // 2 + (half if row else -half - H)
        return math.floor(y - (self.left(i, column) + W - C) * (self.skew if skew is None else skew) + 0.5)

    def scale(self, i):
        return self.sizes[i][1] / self.design[1]

    def modes(self):
        """数字の並べ方。傾き2つと、筆の字。"""
        return [*self.slants] + (["Brush"] if "Nagare" in self.shapes else [])

    def cells(self, i, mode):
        if (i, mode) not in self.known:
            self.known[i, mode] = (brush_cells(self, i) if mode == "Brush"
                                   else block_cells(self, i, base.SLANTS[mode]))
        return self.known[i, mode]

    def area(self, i, rows=2):
        """どの並べ方でも数字を全部覆う長方形 (x0, y0, x1, y1)。rows=1なら時だけ。"""
        boxes = [self.cells(i, mode).box(rows) for mode in self.modes()]
        return tuple(f(b[k] for b in boxes) for k, f in enumerate((min, min, max, max)))


class Cells:
    """4つの数字の、画像の大きさと置き場所。受け持つ範囲は、どの数字も同じ形の平行四辺形。

    左右の境は x + y * lean、上下の境は y + x * tilt が一定の線。x, y は、数字を置く点 places からの
    座標で、columns と rows がその範囲。reach だけ広げて黒く塗り、隣との間に隙間を作らない。
    """

    def __init__(self, places, lean, tilt, columns, rows, reach, blits, distance):
        self.lean, self.tilt, self.columns, self.rows, self.reach = lean, tilt, columns, rows, reach
        self.blits = blits  # 画面に写す長方形
        self.distance = distance  # 画面の中央から、日付と電池の中心まで
        corners = [self.cross(a, b) for a in columns for b in rows]
        # 点の並びが細かい字でも、枠の外に出ない
        self.corner = [math.floor(min(p[k] for p in corners)) - 3 for k in (0, 1)]
        self.size = [math.ceil(max(p[k] for p in corners)) + 3 - self.corner[k] for k in (0, 1)]
        self.points = places
        self.hour_only = False  # 真なら、分の範囲も黒く塗る。分は別の画像を重ねる
        self.places = [(x + self.corner[0], y + self.corner[1]) for x, y in places]

    def cross(self, a, b):
        x = (a - b * self.lean) / (1 - self.lean * self.tilt)
        return x, b - x * self.tilt

    def mask(self):
        """受け持つ範囲。"""
        y, x = np.mgrid[:self.size[1], :self.size[0]] + 0.5
        x, y = x + self.corner[0], y + self.corner[1]
        across, down = x + y * self.lean, y + x * self.tilt
        side, end = self.reach
        inside = ((across > self.columns[0] - side) & (across < self.columns[1] + side)
                  & (down > self.rows[0] - end) & (down < self.rows[1] + end))
        return Image.fromarray((inside * 255).astype(np.uint8))

    def box(self, rows=2):
        places = self.places[:rows * 2]
        return (min(x for x, _ in places), min(y for _, y in places),
                max(x for x, _ in places) + self.size[0], max(y for _, y in places) + self.size[1])

    def borders(self):
        """時の上、時と分の間、分の下の境。y + x * tilt の値。"""
        hour, minute = ([y + x * self.tilt for x, y in self.points[k:k + 2]] for k in (0, 2))
        middle = (np.mean(hour) + self.rows[1] + np.mean(minute) + self.rows[0]) / 2
        return max(hour) + self.rows[0], middle, min(minute) + self.rows[1]

    def polygons(self):
        """分の範囲と、黒く塗る範囲の並び。座標は box の左上から。"""
        x0, y0, _, _ = self.box()
        far = 420

        def quad(*points):
            return [round(v - (y0 if k % 2 else x0)) for k, v in enumerate(v for p in points for v in p)]

        def level(b, x):
            return x, b - x * self.tilt
        top, middle, bottom = self.borders()
        white = quad(level(middle, -30), level(middle, far), (far, far), (-30, far))
        black = []
        if self.tilt:
            black.append(quad(level(top, -30), level(top, far), (far, -60), (-30, -60)))
            black.append(quad(level(bottom, -30), level(bottom, far), (far, far + 60), (-30, far + 60)))
        if self.hour_only:
            black.append(quad(level(middle, -30), level(middle, far), (far, far + 60), (-30, far + 60)))
        if self.lean:
            # 上下の端は延ばして重ねる。角で合わせるだけだと、点を整数に丸めたずれで隙間ができる
            for row, (b0, b1) in enumerate(((top - 8, middle), (middle, bottom + 8))):
                for side in (0, 1):
                    x, y = self.points[row * 2 + side]
                    a = x + y * self.lean + self.columns[side]
                    edge = far if side else -30
                    black.append(quad(self.cross(a, b0), self.cross(a, b1), level(b1, edge), level(b0, edge)))
        return white, black


def block_cells(face, i, skew):
    W, H = face.sizes[i]
    gap, row_gap = face.gap[i], face.row_gap[i]
    places = [(face.left(i, column), face.top(i, row, column, skew)) for row in (0, 1) for column in (0, 1)]
    height = H + math.ceil(W * skew)
    blits = []
    for column in (0, 1):
        x0, x1 = (places[0][0] - 1, SCREEN // 2) if column == 0 else (SCREEN // 2, places[1][0] + W + 1)
        top, bottom = places[column][1] - 1, places[column + 2][1] + height + 1
        blits.append([x0, top, x1 - x0, bottom - top])
    if not skew:
        blits = [[blits[0][0], blits[0][1], blits[0][2] + blits[1][2], blits[0][3]]]
    # 傾いていると、日付や電池の幅の中でも数字の端の高さが変わる
    distance = row_gap // 2 + H + 20 + round(40 * skew)
    return Cells(places, 0, skew, (-gap / 2, W + gap / 2), (W * skew - row_gap / 2, W * skew + H + row_gap / 2),
                 (2, 2), blits, distance)


BRUSH_LEAN, BRUSH_TILT = math.tan(math.radians(29)), math.tan(math.radians(5))
BRUSH_BANDS = 8


def brush_ink(face, n, i, weight, line=False):
    ink = base.draw_brush(n, SIZES[i], weight, line)
    if face.brush != 1:
        ink = ink.resize([round(v * face.brush) for v in ink.size], Image.LANCZOS)
    return ink


def brush_cells(face, i):
    """筆の字は、どの数字とも重ならない斜めの境が引ける所に置く。上下の間は、足りない分だけ広げる。"""
    inks = [np.asarray(brush_ink(face, n, i, weight)) > 40 for n in range(10) for weight in WEIGHTS]
    y, x = np.nonzero(np.any(inks, 0))
    x, y = x + 0.5, y + 0.5
    across, down = x + y * BRUSH_LEAN, y + x * BRUSH_TILT
    _, places, _ = base.brush_layout(SIZES[i])
    places = [[round(C + (v - C) * face.brush) for v in place] for place in places]
    step = [places[1][k] - places[0][k] for k in (0, 1)]
    pitch = step[0] + step[1] * BRUSH_LEAN
    slack = pitch - (across.max() - across.min())
    assert slack > -1, "左右の字が重なる"
    rows = (down.min() - 1.5, down.max() + 1.5)
    level = [np.mean([b + a * BRUSH_TILT for a, b in places[k:k + 2]]) for k in (0, 2)]
    short = rows[1] - rows[0] - 1 - (level[1] - level[0])
    if short > 0:
        for place, way in zip(places, (-1, -1, 1, 1)):
            place[1] += way * math.ceil(short / 2)
    # 角が外周の絵を隠さないよう、字のある所だけを高さごとに写す
    xs = np.concatenate([x + p[0] for p in places])
    ys = np.concatenate([y + p[1] for p in places])
    top, bottom = math.floor(ys.min()) - 1, math.ceil(ys.max()) + 1
    cuts = [top + (bottom - top) * k // BRUSH_BANDS for k in range(BRUSH_BANDS + 1)]
    blits = []
    for y0, y1 in zip(cuts, cuts[1:]):
        band = xs[(ys > y0) & (ys < y1)]
        x0, x1 = math.floor(band.min()) - 1, math.ceil(band.max()) + 1
        blits.append([x0, y0, x1 - x0, y1 - y0])
    near = np.abs(ys[np.abs(xs - C) < 48] - C).max()
    return Cells([tuple(p) for p in places], BRUSH_LEAN, BRUSH_TILT,
                 (across.min() - slack / 2, across.min() - slack / 2 + pitch), rows, (1, 1), blits,
                 math.ceil(near) + 17)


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

# 圧縮すると、表示するときに時計のアプリが止まる輪郭。SDK 9.3.1 のシミュレーターで、全部の輪郭を1枚ずつ表示して見つけた。
# 輪郭の形や大きさを変えたときは、確かめ直す
RAW_LINES = {("solstice", "LineHalftoneUprightRegularLarge5")}


class Output:
    def __init__(self, folder):
        self.folder = os.path.join(ROOT, folder)
        self.images = os.path.join(self.folder, "resources", "digits")
        shutil.rmtree(self.images, ignore_errors=True)
        os.makedirs(self.images)
        self.names = []
        self.code = []
        self.data = []

    def save(self, name, image, small=False):
        image.save(os.path.join(self.images, name + ".png"), optimize=True)
        # 透明度のない画像は、読み込みが最も速い形式にする。この形式は透明度を持てない。
        # ただし圧縮が効かないので、枚数の多い絵はsmallでpngにする
        how = 'packingFormat="png"' if small or image.mode == "RGBA" else 'packingFormat="default" dithering="none"'
        self.names.append((name, how))
        return name

    def text(self, name, value):
        """文字のデータ。JSONと違い、読み込みの途中で余分なメモリーを使わない。"""
        self.data.append((name, value))
        return name

    def line(self, name, alpha):
        """常時表示の輪郭。"""
        base.line_image(alpha).save(os.path.join(self.images, name + ".png"), optimize=True)
        raw = (os.path.basename(self.folder), name) in RAW_LINES
        self.names.append((name, base.LINE_FORMAT.replace(' compress="true"', "") if raw else base.LINE_FORMAT))
        return name

    def white(self, name, alpha, color=255):
        return self.save(name, tint(alpha, "#%02x%02x%02x" % ((color,) * 3)))

    def const(self, name, value, kind, note):
        self.code.append(f"    // {note}\n    const {name} = {value}{kind};\n")

    def table(self, name, rows, note):
        body = "".join("        [" + ", ".join(str(v) for v in row) + "],\n" for row in rows)
        self.code.append(f"    // {note}\n    const {name} = [\n{body}    ] as Array<Array<Number>>;\n")

    def chooser(self, function, rows, kind, note):
        """番号から表の1行を選ぶ関数。使う行だけを作る。"""
        cases = "".join(f"            case {i}: return {json.dumps(row)}{kind};\n" for i, row in enumerate(rows[:-1]))
        self.code.append(f"    // {note}\n    function {function}(i as Number) {kind.strip()} {{\n        switch (i) {{\n"
                         f"{cases}            default: return {json.dumps(rows[-1])}{kind};\n        }}\n    }}\n")

    def picker(self, function, names, note, kind="Drawables"):
        """番号から画像を選ぶ関数。起動を遅くしないよう、一覧は全部を一度に作らない。

        名前を毎回 Rez から書くと、画像1つにつき16バイトほどコードが増え、アプリのメモリーを使う。
        """
        out = [f"    // {note}\n    function {function}(i as Number) as ResourceId {{\n        var all = Rez.{kind};\n"
               "        switch (i / 10) {\n"]
        for k in range(0, len(names), 10):
            row = ",\n                        ".join(
                ", ".join(f"all.{n}" for n in names[j:j + 5]) for j in range(k, min(k + 10, len(names)), 5))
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
        if self.data:
            with open(os.path.join(self.images, "data.xml"), "w") as f:
                f.write("<!-- tools/make_faces.py が書き出す。直接は編集しない -->\n<strings>\n")
                for name, value in self.data:
                    value = escape(value.replace("\\", "\\\\"))
                    f.write(f'    <string id="{name}">{value}</string>\n')
                f.write("</strings>\n")
        with open(os.path.join(self.folder, "source", "Digits.mc"), "w") as f:
            f.write("// tools/make_faces.py が書き出す。直接は編集しない\nimport Toybox.Lang;\n\nmodule Digits {\n")
            f.write("\n".join(self.code) + "}\n")


def share(work, count):
    """番号ごとの仕事を、CPUの数の手分けで済ませる。drawのような関数の中の関数を渡せるよう、forkを使う。"""
    context = multiprocessing.get_context("fork")
    parts = os.cpu_count()
    queue = context.Queue()
    workers = [context.Process(target=work, args=(part, parts, queue)) for part in range(parts)]
    for worker in workers:
        worker.start()
    results = {}
    for _ in workers:
        results.update(queue.get())
    for worker in workers:
        worker.join()
    return [results[k] for k in range(count)]


def share_all(function, count):
    def work(part, parts, queue):
        queue.put({k: function(k) for k in range(part, count, parts)})
    return share(work, count)


def draw_sheets(face, draw, plate, style, numbered, weight, kind, counts=PER_IMAGE):
    """1組の数字を、決まった数ずつ横に並べた濃淡にする。"""
    (shape, slant), (i, _) = style, numbered
    brush = shape == "Nagare"
    cells = face.cells(i, "Brush" if brush else slant)
    mask, count, line = cells.mask(), counts[kind], kind == "Line"
    sheets = []
    for first in range(0, 10, count):
        sheet = Image.new("L", (cells.size[0] * count, cells.size[1]))
        for k in range(count):
            if brush:
                ink, pad = brush_ink(face, first + k, i, weight, line), 0
            else:
                ink, pad = draw(first + k, i, weight, line, shape, base.SLANTS[slant]), PAD
            one = Image.new("L", cells.size)
            one.paste(ink, (-cells.corner[0] - pad, -cells.corner[1] - pad))
            if kind == "Plate" and plate:
                one = ImageChops.darker(ImageChops.invert(one), mask)
            sheet.paste(one, (k * cells.size[0], 0))
        sheets.append(sheet)
    return sheets


def write_sheets(out, face, draw, plate=True, coarse=False, counts=PER_IMAGE, prefix=""):
    """数字の画像だけを書き出し、名前を返す。"""
    sets = [(shape, slant) for shape in face.shapes if shape != "Nagare" for slant in face.slants]
    if "Nagare" in face.shapes:
        sets.append(("Nagare", "Slanted"))
    jobs = list(itertools.product(sets, enumerate(SIZES), WEIGHTS, counts))
    for i, mode in itertools.product(range(3), face.modes()):
        face.cells(i, mode)  # 分担する前に作っておく

    def work(part, parts, queue):
        queue.put({k: draw_sheets(face, draw, plate, *jobs[k], counts) for k in range(part, len(jobs), parts)})
    names = []
    for (((shape, slant), (_, size), weight, kind), sheets) in zip(jobs, share(work, len(jobs))):
        color = 0 if plate else 255
        for k, sheet in enumerate(sheets):
            if coarse:
                sheet = sheet.point(lambda v: round(v / 17) * 17)
            name = f"{prefix}{kind}{shape}{slant}{weight}{size}{k * counts[kind]}"
            names.append(out.line(name, sheet) if kind == "Line" else out.white(name, sheet, color))
    return names


def write_digits(out, face, draw, plate=True, colored=False, coarse=False, counts=PER_IMAGE):
    """数字の画像と寸法。draw(n, 大きさの番号, 太さ, 輪郭か, 形, 傾き) は、周りに PAD の付いた濃淡を返す。

    plate を偽にすると、板ではなく白い数字にする。colored は、分にも色を付けるか。
    coarse を付けると、濃淡を16段に減らしてファイルを小さくする。
    """
    names = write_sheets(out, face, draw, plate, coarse, counts)
    layouts = [face.cells(i, mode) for mode in face.modes() for i in range(3)]
    numbers = " as Array<Number>"
    out.const("LAST_SHAPE", len(face.shapes) - 1, "", "選べる最後の数字の形。DigitSettings.Shape の番号")
    out.const("HAS_SLANTS", "true" if len(face.slants) > 1 else "false", "", "数字の傾きを選べるか")
    slant = "SLANTED" if face.skew else "UPRIGHT"
    out.const("SLANT", f"DigitSettings.{slant}", "", "選ぶ前の傾き")
    out.const("MINUTE_COLORED", "true" if colored else "false", "", "分にも色を付けるか")
    out.const("PLATES", counts["Plate"], "", "1つの画像に並ぶ、板の数")
    out.const("LINES", counts["Line"], "", "1つの画像に並ぶ、常時表示の輪郭の数")
    out.picker("digit", names, f"((((形 * 傾きの数 + 傾き) * 3 + 大きさ) * 3 + 太さ) * {10 // counts['Plate'] + 10 // counts['Line']} "
                               f"+ 板なら 数字 / {counts['Plate']}、輪郭なら {10 // counts['Plate']} + 数字 / 5。ナガレは傾き0だけ")
    note = "並べ方(傾きの順、続けてナガレ) * 3 + 大きさ"
    out.chooser("cells", [[*c.size, *itertools.chain(*c.places)] for c in layouts], numbers,
                f"1文字の幅と高さ、続けて、時の十の位、一の位、分の十の位、一の位の左上。{note}")
    out.chooser("block", [[b[0], b[1], b[2] - b[0], b[3] - b[1]] for b in (c.box() for c in layouts)], numbers,
                f"4つの数字を覆う長方形の、左上と大きさ。{note}")
    out.chooser("blits", [c.blits for c in layouts], " as Array<Array<Number>>", f"画面に写す長方形。{note}")
    out.chooser("minuteArea", [c.polygons()[0] for c in layouts], numbers,
                f"分の範囲。block の左上からの座標で、xとyを並べる。{note}")
    out.chooser("outside", [c.polygons()[1] for c in layouts], " as Array<Array<Number>>",
                f"どの板も覆わない、黒くする範囲。{note}")
    out.const("DATA_DISTANCES", [c.distance for c in layouts], numbers, f"画面の中央から、日付と電池の中心まで。{note}")


def block_digit(face, lanes=False):
    def draw(n, i, weight, line, shape, skew):
        base.SKEW, base.WEIGHTS = skew, face.weights
        W, H = face.sizes[i]
        if lanes and not line:
            return lane_digit(n, W, H, weight, face.scale(i), shape)
        return base.draw_digit(n, W, H, weight, line, shape, skew)
    return draw


STRIP = 16  # 色の帯の幅。点の混ぜ方がつながるよう、4の倍数にする


def write_colors(out, face, rows, variants, colors, paint, palette_variants=1, lean=0):
    """数字の下に敷く色の帯。

    paint(y, variant, colors) は元の絵の大きさの座標で色を返す。variants は元の色での種類の数、
    colors はその色(種類の番号を渡すと返す関数でもよい)。そのあとに、選べる配色の分を
    palette_variants 種類ずつ足す。lean を付けると、帯を右へ1つ進むごとに、その分だけ上にずらす。
    """
    names, corners = [], []
    for i, size in enumerate(SIZES):
        x0, y0, x1, y1 = face.area(i, rows)
        f = face.scale(i)
        count = math.ceil((x1 - x0) / STRIP)
        corners.append([x0, y0, count])

        def save(name, v, stops):
            def inside(x, y):
                return paint((y + (x - x0) * lean / STRIP - C) / f + C, v, stops)
            box = (x0, y0, x0 + STRIP, y1 + (count - 1) * lean)
            names.append(out.save(name, render(box, inside)))
        for v in range(variants):
            save(f"Color{size}{v}", v, colors(v) if callable(colors) else colors)
        for palette, (stops, _) in PALETTES.items():
            for v in range(palette_variants):
                save(f"Color{palette}{size}{v}", v, stops)
    out.const("COLORS", len(names) // 3, "", "1つの大きさの、色の帯の数")
    out.const("OWN_COLORS", variants, "", "そのうち、元の色の数。残りは選べる配色で、1つにつき PALETTE_VARIANTS 枚")
    out.const("PALETTE_VARIANTS", palette_variants, "", "選べる配色1つの、色の帯の数")
    out.const("STRIP", STRIP, "", "色の帯の幅")
    out.const("STRIP_LEAN", lean, "", "右へ1つ進むごとに、帯を上にずらす量")
    out.table("COLOR_AT", corners, "色の帯を並べ始める左上と、並べる数。大きさの順")
    out.picker("color", names, "大きさ * COLORS + 種類")


def write_overlay(out, face, rows, name, picture, variants=1):
    """色の帯に重ねる、配色によらない絵。picture(x, y, variant) は、元の絵の大きさの座標で (明るさ, 濃さ) を返す。"""
    names, places = [], []
    for i, size in enumerate(SIZES):
        x0, y0, x1, y1 = face.area(i, rows)
        f, fine = face.scale(i), 4
        for v in range(variants):
            xs = x0 + (np.arange((x1 - x0) * fine) + 0.5) / fine
            ys = y0 + (np.arange((y1 - y0) * fine) + 0.5) / fine
            x, y = np.meshgrid((xs - C) / f + C, (ys - C) / f + C)
            light, alpha = (np.broadcast_to(np.asarray(p, float), x.shape) for p in picture(x, y, v))
            mean = [p.reshape(y1 - y0, fine, x1 - x0, fine).mean((1, 3)) for p in (light * alpha, alpha)]
            shade = np.where(mean[1] > 0, mean[0] / np.maximum(mean[1], 1e-6), 0)
            image = Image.fromarray(np.round(np.stack([shade] * 3 + [mean[1]], -1) * 255).astype(np.uint8))
            names.append(out.save(f"{name}{size}{v}", image))
            places.append((x0, y0))
    out.table(f"{name.upper()}_AT", places[::variants], "色の帯に重ねる絵の左上。大きさの順")
    out.picker(name.lower(), names, "色の帯に重ねる絵。大きさごと")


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
    # 数字が波を避けて動くので、筆の字は少し小さくする
    face = Face(((66, 80), (80, 96), (90, 108)), (80, 96), (0.105, 29 / 80), brush=0.88)
    colors = ("#ff4b3a", "#ff8a4c", "#ffe3b8")
    out = Output(folder)
    write_digits(out, face, block_digit(face))
    write_colors(out, face, 1, 1, colors, lambda y, v, c: gradient(c, (y - 95) / 96))

    def ticks(box, marks):
        """(番号, 頂点からの近さ, 濃さ) の目盛りを描いた濃淡。"""
        image = np.zeros((box[3] - box[1], box[2] - box[0]))
        for i, e, strength in marks:
            ends = (*polar(i * 6, 191), *polar(i * 6, 184 - 34 * e))
            mask = np.asarray(shape(box, lambda x, y: segment(x, y, *ends, 2 + 3 * e)), float)
            image = np.maximum(image, mask * strength)
        return Image.fromarray(np.round(image).astype(np.uint8))

    flat = ticks((0, 0, SCREEN, SCREEN), [(i, 0, 1) for i in range(60)])
    ring = Image.new("RGB", flat.size)
    ring.paste(Image.new("RGB", flat.size, "#8d8a86"), (0, 0), flat)
    write_ring(out, ring)
    # 波の色は、頂点から離れるほどグラデーションを下へ進む。3枚を下の色から順に重ねて作る。
    # どの配色でも同じ画像を使い、時計が色を付ける
    names, places = [], []
    for minute in range(60):
        waves = [(minute + k, math.exp(-(k / 4.2) ** 2)) for k in range(-9, 10)]
        waves = [(i, e, (1 - e) * 0.8 * 2) for i, e in waves if e > 0.04]
        for layer in range(3):
            marks = [(i, e, min(max((2, 2, 1)[layer] - t, 0), 1) if layer else 1) for i, e, t in waves]
            marks = [mark for mark in marks if mark[2] > 0]
            points = [polar(i * 6, r) for i, e, _ in marks for r in (194, 180 - 34 * e)]
            box = [max(0, math.floor(min(p[k] for p in points))) for k in (0, 1)]
            box += [min(SCREEN, math.ceil(max(p[k] for p in points))) for k in (0, 1)]
            names.append(out.white(f"Wave{minute}x{layer}", ticks(box, marks)))
            places.append(box[:2])
    # 番号ごとの位置は配列にすると重いので、1つの数にまとめて文字列で持つ
    out.const("WAVE_AT", '"' + "".join(f"{x:03d}{y:03d}" for x, y in places) + '"', "",
              "波の絵の左上。xとyを3桁ずつ並べる")
    out.picker("wave", names, "波の絵。分 * 3 + 重ねる順")
    rows = [colors, *(stops for stops, _ in PALETTES.values())]
    out.table("WAVE_COLORS", [["0x" + c[1:].upper() for c in stops[::-1]] for stops in rows],
              "波の色。重ねる順。元の色、続けて配色の順")
    out.close()
    write_launcher(folder, face, colors, colors[0])


def afterglow(folder):
    """数字に斜めの切れ目が走り、外周は分に合わせて1周する。"""
    face = Face((*BIG, (94, 112)), (94, 112), (15 / 112, 33 / 94), SLANT)
    colors = ("#ffd34d", "#ff7a3c", "#f0386b", "#8b2fc9")

    def cuts(x, y, v):
        flat = y + (x - C) * SLANT
        return 0, np.any([np.abs(flat - 112 - i * 19.5) < (1 + i * 0.12) / 2 for i in range(-2, 13)], 0)

    out = Output(folder)
    write_digits(out, face, block_digit(face), colored=True)
    write_colors(out, face, 2, 1, colors, lambda y, v, c: gradient(c, (y - 75) / 240))
    write_overlay(out, face, 2, "Cuts", cuts)

    def arc(x, y, sector, a0, a1, width):
        angle, radius = turn(x, y)
        angle = (angle - sector * 30 + 180) % 360 - 180
        return (angle >= a0) & (angle < a1) & (np.abs(radius - 189) <= width / 2)
    boxes = []
    for sector in range(12):
        points = [polar(sector * 30 + a, r) for a in range(-1, 32) for r in (185, 193)]
        boxes.append([math.floor(min(p[k] for p in points)) for k in (0, 1)]
                     + [math.ceil(max(p[k] for p in points)) for k in (0, 1)])
    names = []
    # 隣の絵との境目に隙間が見えないよう、両端を少し延ばす
    for palette in ("", *PALETTES):
        stops = PALETTES[palette][0] if palette else colors
        for sector, box in enumerate(boxes):
            lit = shape(box, lambda x, y: arc(x, y, sector, -0.3, 30.3, 7))
            row = gradient(stops, (np.arange(box[1], box[3]) + 0.5 - 75) / 240)[:, None]
            image = Image.fromarray(np.round(np.repeat(row, box[2] - box[0], 1)).astype(np.uint8)).convert("RGBA")
            image.putalpha(lit)
            names.append(out.save(f"Sector{palette}{sector}", image))
    out.table("SECTOR_AT", [box[:2] for box in boxes], "外周を12に分けた絵の左上")
    out.picker("sector", names, "塗った外周の絵。配色 * 12 + 何番目か")
    names = []
    for sector, box in enumerate(boxes):
        for filled in range(5):  # 塗った所を残し、先を黒と細い線で隠す
            start = filled * 6 - (0.3 if filled == 0 else 0)
            track = np.asarray(shape(box, lambda x, y: arc(x, y, sector, start, 30.3, 3)), float)[..., None] / 255
            cover = shape(box, lambda x, y: arc(x, y, sector, start, 30.3, 9))
            image = Image.fromarray(np.round(track * rgb("#3a3a3d")).astype(np.uint8)).convert("RGBA")
            image.putalpha(cover)
            names.append(out.save(f"Track{sector}x{filled}", image))
    out.picker("track", names, "まだ塗っていない外周の絵。塗った絵に重ねる。何番目か * 5 + 塗った分の数")
    out.close()
    write_launcher(folder, face, colors, colors[2])


TILE = (152, 160)  # 光の絵を分ける大きさ。点の混ぜ方がつながるよう4の倍数にする


def luminous(folder):
    """分の位置から光が広がり、数字を照らす。"""
    face = Face((*BIG, (96, 112)), (96, 112), (0.105, 35 / 96))
    colors = ("#f4fff0", "#7df5c0", "#1fa7c4", "#3558d8", "#4a35b0")
    out = Output(folder)
    write_digits(out, face, block_digit(face), colored=True)
    x0, y0, x1, y1 = face.area(2)
    # 光の中心は半径176の円を回る。中心から見た数字の範囲を全部覆う1枚を作り、分けて持つ
    half = (177 + max(C - x0, x1 - C), 177 + max(C - y0, y1 - C))
    half = tuple(math.ceil(v) for v in half)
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
    face = Face((*BIG, (98, 114)), (98, 114), (17 / 114, 34 / 98))
    colors = ("#d9f27a", "#3ecf8e", "#138a9c", "#2a4fb8")
    out = Output(folder)
    write_digits(out, face, block_digit(face), colored=True)
    # 斜めのグラデーション。帯を右へ1つ(16画素)進むごとに12画素ずらす。大きさによって、始まりの高さを合わせる
    start = 80 + (110 - face.area(2)[0]) * 0.75
    write_colors(out, face, 2, 1, colors, lambda y, v, c: gradient(
        c if c is colors else c[::-1], (y - start) / 356), lean=12)
    box = face.area(2)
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


def lane_digit(n, W, H, weight, scale, shape):
    """縁に沿って内側へ並ぶ、トラックのレーンのような線で描いた数字。"""
    margin = 4
    size = (W + 2 * margin, H + math.ceil(W * base.SKEW) + 2 * margin)
    solid = base.solid_digit(n, W, H, weight, shape, base.SKEW, margin)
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
    face = Face((*BIG, (94, 112)), (94, 112), (12 / 112, 33 / 94), SLANT,
                shapes=("Standard", "Chamfer"))  # ほかの形は線が細いか、中に別の線があり、レーンを引けない
    colors = ("#ff9f45", "#ff5d6c", "#c04bd6")
    out = Output(folder)
    write_digits(out, face, block_digit(face, lanes=True), colored=True)
    write_colors(out, face, 2, 1, colors, lambda y, v, c: gradient(c, (y - 80) / 230))
    out.close()
    write_launcher(folder, face, colors, colors[1])


ECHOES = (9, 19, 31, 45, 61)  # 数字から輪郭線までの距離


def distances(face, i, n, fine=2):
    """数字nの外側の、数字までの距離。穴の中は0。左上は数字の枠から余白Mだけ外。

    どの形、どの太さでも同じ輪郭線を使えるように、全部を重ねた形から測る。
    """
    M = 92
    W, H = face.sizes[i]
    ss = 8
    base.WEIGHTS = face.weights
    image = None
    for shape, weight in itertools.product(face.shapes, WEIGHTS):
        one = base.solid_digit(n, W, H, weight, shape, face.skew, 4)
        image = one if image is None else ImageChops.lighter(image, one)
    image = image.resize([v * ss // SS for v in image.size], Image.NEAREST)
    ImageDraw.floodfill(image, (0, 0), 128)
    solid = np.asarray(image) != 128
    edge = solid & ~(np.roll(solid, 1, 0) & np.roll(solid, -1, 0) & np.roll(solid, 1, 1) & np.roll(solid, -1, 1))
    ey, ex = np.nonzero(edge)
    ex, ey = (ex + 0.5) / ss - 4 + PAD, (ey + 0.5) / ss - 4 + PAD
    w, h = (W + 2 * PAD + 2 * M) * fine, (H + math.ceil(W * face.skew) + 2 * PAD + 2 * M) * fine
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
        x, y = (face.left(i, k % 2) - PAD - M) * fine, (face.top(i, k // 2, k % 2) - PAD - M) * fine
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
    face = Face(((66, 80), (78, 94), (88, 106)), (78, 94), (0.105, 29 / 78), SLANT,
                shapes=base.SHAPES, slants=("Slanted",))
    colors = ("#4cc9ff", "#8fe3ff", "#fff4d6")
    out = Output(folder)
    write_digits(out, face, block_digit(face))
    write_colors(out, face, 1, 1, colors, lambda y, v, c: gradient(c, (y - 85) / 110))
    names, places = [], []
    for i, size in enumerate(SIZES):
        # 線の枚数が多いので、数字の形や太さごとには持たず、どれでも同じものを使う
        fields = share_all(lambda n: distances(face, i, n), 10)
        boxes = echo_boxes(face, i)
        cases = [(f"Top{v}", 0, (v // 10, v % 10, 0, 0)) for v in range(24)]
        cases += [(f"Bottom{v}", 1, (0, 0, v // 10, v % 10)) for v in range(60)]
        cases += [(f"Left{h}{m}", 2, (h, 0, m, 0)) for h in range(3) for m in range(6)]
        cases += [(f"Right{h}{m}", 3, (0, h, 0, m)) for h in range(10) for m in range(10)]
        lines = share_all(lambda k: echoes(face, i, fields, cases[k][2]), len(cases))
        for (name, side, digits), (alpha, fade) in zip(cases, lines):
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

    def ground(x, y, v):
        below = (y - HORIZONS[v] + (x - C) * HORIZON_TILT) * math.cos(math.radians(6))
        return below >= 3, below > -3

    out = Output(folder)
    write_digits(out, face, block_digit(face))
    write_colors(out, face, 1, 8, lambda v: SKIES[v // 2],
                 lambda y, v, c: gradient(c, (y - 74) / (HORIZONS[v % 2] + 5 - 74)), 2)
    write_overlay(out, face, 1, "Ground", ground, 2)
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

    def hills(x, y, v):
        """1枚目は山並み全体で、時計が空の一番上の色にする。2枚目は、手前の山ほど白くする。"""
        heights = [y >= np.interp(x, xs, ys) for xs, ys in ridges]
        if v == 0:
            return 1, np.any(heights, 0)
        return 1, np.where(heights[2], 0.62, np.where(heights[1], 0.3, 0))

    out = Output(folder)
    write_digits(out, face, block_digit(face))
    write_colors(out, face, 1, 4, lambda v: SKIES[v], lambda y, v, c: gradient(c, (y - 75) / 75))
    write_overlay(out, face, 1, "Hills", hills, 2)
    tops = ", ".join("0x" + stops[0][1:].upper() for stops in (*SKIES, *(stops for stops, _ in PALETTES.values())))
    out.const("HILL_COLORS", f"[{tops}]", " as Array<Number>", "山並みの色。空の順、続けて配色の順")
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


def stroke_digit(face, strokes, corner, fixed=False, round_ends=False, shear=0.0):
    """1本の線で書く数字。strokesは元の絵での線の太さ、corner(大きさの番号, 線の半分)は線の中心の角の丸み。

    「標準」以外の形は make_digits.py のものを使う。
    fixedなら、線の中心の位置をどの太さでも太字に合わせる。round_endsは線の端を丸める。
    shearは横に倒す量で、画像の幅は左右に shear_pad ずつ広がる。
    """
    def other(n, i, weight, line, shape, skew):
        W, H = face.sizes[i]
        base.WEIGHTS = SHAPE_WEIGHTS
        if not shear:
            return base.draw_digit(n, W, H, weight, line, shape, skew)
        margin, side = 4, shear_pad(H, shear)
        solid = base.solid_digit(n, W, H, weight, shape, skew, margin)
        size = (W + 2 * (margin + side), solid.height // SS)
        image = Image.new("L", (size[0] * SS, solid.height))
        image.paste(solid, (side * SS, 0))
        image = lean(image, shear)
        image = base.smooth(base.outline(image) if line else image, size, shape in base.CRISP)
        cut = margin - PAD
        return image.crop((cut, cut, size[0] - cut, size[1] - cut))

    def draw(n, i, weight, line, shape, skew):
        if shape != "Standard":
            return other(n, i, weight, line, shape, skew)
        W, H = face.sizes[i]
        width = strokes[weight] * face.scale(i)
        margin = 4
        side = shear_pad(H, shear)
        size = (W + 2 * (margin + side), H + 2 * margin)
        image = Image.new("L", (size[0] * SS, size[1] * SS))
        pen = ImageDraw.Draw(image)
        half = width / 2
        inset = strokes["Bold"] * face.scale(i) / 2 if fixed else half
        paths = skeleton(n, margin + side + inset, margin + inset, W - 2 * inset, H - 2 * inset, corner(i, half))
        def dot(px, py):
            pen.ellipse([(px - half) * SS - 0.5, (py - half) * SS - 0.5,
                         (px + half) * SS - 0.5, (py + half) * SS - 0.5], fill=255)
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
            elif round_ends:
                dot(*points[0])
                dot(*points[-1])
            for (ax, ay), (px, py), (bx, by) in corners:
                a0, a1 = math.atan2(py - ay, px - ax), math.atan2(by - py, bx - px)
                if abs((a1 - a0 + math.pi) % math.tau - math.pi) > 0.4:
                    dot(px, py)
                    continue
                # 曲線の途中は、線の隙間だけを埋める。円を置くと、線の端から丸くはみ出す
                for side_ in (half, -half):
                    pen.polygon([(vx * SS - 0.5, vy * SS - 0.5) for vx, vy in (
                        (px, py), (px + side_ * math.sin(a0), py - side_ * math.cos(a0)),
                        (px + side_ * math.sin(a1), py - side_ * math.cos(a1)))], fill=255)
        if shear:
            image = lean(image, shear)
        # 継ぎ目に残る細い隙間を塞ぐ。残すと、常時表示の輪郭に余計な線が出る
        image = image.filter(ImageFilter.MaxFilter(5)).filter(ImageFilter.MinFilter(5))
        if line:
            image = base.outline(image)
        image = base.smooth(image, size)
        cut = margin - PAD
        return image.crop((cut, cut, size[0] - cut, size[1] - cut))
    return draw


def lean(image, shear):
    """高さの中央を軸に、横に倒す。"""
    return image.transform(image.size, Image.AFFINE, (1, shear, -shear * image.height / 2, 0, 1, 0), Image.BILINEAR)


def shear_pad(H, shear):
    return math.ceil(H * shear / 2)


def solstice(folder):
    """日の出と日の入りを結ぶ線より上が昼。線をまたぐ数字は、色が入れ替わる。"""
    face = Face(((78, 109), (92, 129), (106, 148)), (106, 148), REGULAR, gap=(6, 8, 8), row_gap=(12, 14, 16),
                slants=("Upright",))  # 傾けると、上下の端が丸い画面からはみ出す
    write = stroke_digit(face, STROKES, lambda i, half: 37 * face.scale(i) - half)
    out = Output(folder)
    write_digits(out, face, write, plate=False)
    out.close()
    write_launcher(folder, Face(BIG, (84, 100), (0.105, 31 / 84)), ("#ffb000", "#ffb000"), "#ffb000")


PULSE_STROKES = {"Light": 7, "Regular": 13, "Bold": 22}


def pulse(folder):
    """60本の目盛りが、今の分を頂点に大きく波打つ。今の分の1本だけ色が違う。"""
    face = Face(((63, 86), (73, 99), (84, 114)), (84, 114), REGULAR, gap=(8, 8, 10), row_gap=(12, 14, 16),
                slants=("Upright",), brush=0.86)  # 傾けると、波を避けて動いた数字が反対側の目盛りに当たる
    out = Output(folder)
    write_digits(out, face, stroke_digit(face, PULSE_STROKES, lambda i, half: 16 * face.scale(i), fixed=True),
                 plate=False, coarse=True)

    def ticks(box, marks):
        """(番号, 頂点からの近さ, 濃さ) の目盛りを描いた濃淡。近さが1の、今の分は太い。"""
        image = np.zeros((box[3] - box[1], box[2] - box[0]))
        for i, e, strength in marks:
            ends = (*polar(i * 6, 190), *polar(i * 6, 180 - 68 * e))
            width = 2 + 1.2 * e + (1.4 if e == 1 else 0)
            image = np.maximum(image, np.asarray(shape(box, lambda x, y: segment(x, y, *ends, width)), float) * strength)
        return Image.fromarray(np.round(image).astype(np.uint8))

    flat = ticks((0, 0, SCREEN, SCREEN), [(i, 0, 1) for i in range(60)])
    ring = Image.new("RGB", flat.size)
    ring.paste(Image.new("RGB", flat.size, "#f2f2f2"), (0, 0), flat)
    write_ring(out, ring)

    # 波の色は、頂点に近いほど白から配色の濃い色へ進む。4枚を順に重ねて作り、最後に今の分を置く。
    # どの配色でも同じ画像を使い、時計が色を付ける
    def wave(k):
        minute, layer = divmod(k, 5)
        marks = [((minute + d) % 60, math.exp(-(d / 4.4) ** 2)) for d in range(-10, 11)]
        if layer == 4:
            marks = [(minute, 1, 1)]
        else:
            marks = [(i, e, 1 if layer == 0 else min(max(3 * e - layer + 1, 0), 1)) for i, e in marks if e < 1]
            marks = [mark for mark in marks if mark[2] > 0.02]
        points = [polar(i * 6, r) for i, e, _ in marks for r in (194, 176 - 68 * e)]
        box = [max(0, math.floor(min(p[k] for p in points)) - 3) for k in (0, 1)]
        box += [min(SCREEN, math.ceil(max(p[k] for p in points)) + 3) for k in (0, 1)]
        return ticks(box, marks), box[:2]
    waves = share_all(wave, 300)
    names = [out.white(f"Wave{k // 5}x{k % 5}", image) for k, (image, _) in enumerate(waves)]
    out.const("WAVE_AT", '"' + "".join(f"{x:03d}{y:03d}" for _, (x, y) in waves) + '"', "",
              "波の絵の左上。xとyを3桁ずつ並べる")
    out.picker("wave", names, "波の絵。分 * 5 + 重ねる順。最後は今の分の目盛り")
    rows = [["0xF2F2F2"] * 4 + ["0xFF5A32"]]
    rows += [["0xF2F2F2", *("0x" + c[1:].upper() for c in stops[::-1]), "0xFFFFFF"] for stops, _ in PALETTES.values()]
    out.table("WAVE_COLORS", rows, "波の色。重ねる順。元の色、続けて配色の順")
    out.close()
    write_launcher(folder, Face(BIG, (84, 100), (0.105, 31 / 84)), ("#ffffff", "#ffffff"), "#ff5a32")


# 等高線の、数字の縁から線の内側までの距離と、線の太さ。4本に1本は太い
ISOLINES = ((8, 2), (13, 2), (18, 2), (24, 3), (33, 2), (43, 2), (54, 2), (66, 3), (80, 2), (95, 2), (111, 2))
ISO_STROKES = {"Light": (4, 5, 6), "Regular": (7, 8, 9), "Bold": (10, 11, 13)}  # 線の太さの半分。大きさの順
ISO_MARGIN = 122  # 数字の枠の外側に、等高線のために取る余白


def spread(mask, limit):
    """maskが真の所からの距離。行ごとに調べた横の距離に、縦の距離を合わせる。"""
    H, W = mask.shape
    xs = np.arange(W)
    left = np.maximum.accumulate(np.where(mask, xs, -10 ** 6), 1)
    right = np.minimum.accumulate(np.where(mask, xs, 10 ** 6)[:, ::-1], 1)[:, ::-1]
    flat = np.minimum(np.minimum(xs - left, right - xs), 10 ** 4).astype(np.float64) ** 2
    best = flat.copy()
    for d in range(1, limit + 1):
        best[d:] = np.minimum(best[d:], flat[:-d] + d * d)
        best[:-d] = np.minimum(best[:-d], flat[d:] + d * d)
    return np.sqrt(best)


def trace(field, level):
    """fieldがlevelになる線を、閉じた折れ線の組にする。低い側を左に見て進む。"""
    high = field >= level
    code = high[:-1, :-1] * 1 + high[:-1, 1:] * 2 + high[1:, 1:] * 4 + high[1:, :-1] * 8
    # 升目の辺は 0が上、1が右、2が下、3が左
    steps = {1: ((0, 3),), 2: ((1, 0),), 4: ((2, 1),), 8: ((3, 2),), 3: ((1, 3),), 6: ((2, 0),), 12: ((3, 1),),
             9: ((0, 2),), 14: ((3, 0),), 13: ((0, 1),), 11: ((1, 2),), 7: ((2, 3),),
             5: ((0, 1), (2, 3)), 10: ((1, 2), (3, 0))}

    def cross(y, x, side):
        ends = {0: ((y, x), (y, x + 1)), 1: ((y, x + 1), (y + 1, x + 1)),
                2: ((y + 1, x), (y + 1, x + 1)), 3: ((y, x), (y + 1, x))}[side]
        a, b = (field[p] for p in ends)
        t = (level - a) / (b - a)
        return ends[0][1] + t * (ends[1][1] - ends[0][1]), ends[0][0] + t * (ends[1][0] - ends[0][0])

    def key(y, x, side):
        return {0: (y, x, 0), 1: (y, x + 1, 1), 2: (y + 1, x, 0), 3: (y, x, 1)}[side]
    after = {}
    for y, x in zip(*np.nonzero((code > 0) & (code < 15))):
        for a, b in steps[int(code[y, x])]:
            after[key(y, x, a)] = (key(y, x, b), cross(y, x, a))
    loops = []
    while after:
        first = here = next(iter(after))
        loop = []
        while here in after:
            here, point = after.pop(here)
            loop.append(point)
        if here == first and len(loop) > 8:
            loops.append(loop)
    return loops


def simplify(loop, tolerance):
    """閉じた折れ線から、形がtolerance以上変わらない範囲で点を減らす。"""
    points = np.array(loop)
    # 始まりは、必ず残る所にする
    start = int(np.argmax(points @ (1.0, 0.37)))
    points = np.roll(points, -start, 0)
    points = np.vstack([points, points[:1]])
    keep = {0, len(points) - 1}
    ranges = [(0, len(points) - 1)]
    while ranges:
        a, b = ranges.pop()
        if b - a < 2:
            continue
        line = points[b] - points[a]
        rest = points[a + 1:b] - points[a]
        length = math.hypot(*line)
        gaps = (np.hypot(*rest.T) if length < 1e-6 else abs(rest[:, 0] * line[1] - rest[:, 1] * line[0]) / length)
        k = int(np.argmax(gaps))
        if gaps[k] > tolerance:
            keep.add(a + 1 + k)
            ranges += [(a, a + 1 + k), (a + 1 + k, b)]
    return points[sorted(keep)[:-1]]


def pack_point(x, y, dx, dy):
    """点を4文字にする。数の並びで持つより、ファイルも時計のメモリーも少なくて済む。"""
    x, y, dx, dy = x + 128, y + 128, dx + 7, dy + 7
    assert 0 <= x < 640 and 0 <= y < 450
    value = ((x * 450 + y) * 15 + dx) * 15 + dy
    return "".join(chr(35 + value // 90 ** k % 90) for k in (3, 2, 1, 0))


def iso_loops(alpha, margin, gap=0):
    """数字の絵から、等高線を多角形で取り出して、1つの文字列にする。

    内側から順に外側の線を並べ、そのあとに囲みの中の線を並べる。どの線も ~ で終わる。
    囲みの中の線は、頭の1文字が何本目の線かを表す。0が内側。

    gap は、線を引く前に塞ぐ隙間の幅の半分。点の並びや中の線を無視して、外側の形に沿わせる。
    1本は文字列で、4文字が1つの点。線の数字に近い側の位置と、遠い側までのずれを pack_point で詰める。
    線ではなく塗りつぶす多角形は、頭に ! を付ける。時計が描ける多角形は64点まで
    """
    fine = 2
    W, H = alpha.size
    canvas = Image.new("L", (W + 2 * margin, H + 2 * margin))
    canvas.paste(alpha, (margin, margin))
    canvas = canvas.resize((canvas.width * fine, canvas.height * fine), Image.BICUBIC)
    solid = np.asarray(canvas) >= 128
    if gap:  # 広げてから縮めて、字の中の細い隙間を塞ぐ
        solid = spread(solid, math.ceil(gap * fine)) > gap * fine
        solid = spread(solid, math.ceil(gap * fine)) > gap * fine
    field = spread(solid, margin * fine) / fine

    def pack(loop, width, solid=False):
        points = simplify([((x + 0.5) / fine - margin, (y + 0.5) / fine - margin) for x, y in loop], ISO_TOLERANCE)
        tolerance = ISO_TOLERANCE
        while len(points) > 64:
            tolerance += 0.1
            points = simplify(points, tolerance)
        packed = []
        for (ax, ay), (x, y), (bx, by) in zip(np.roll(points, 1, 0), points, np.roll(points, -1, 0)):
            a, b = math.hypot(x - ax, y - ay), math.hypot(bx - x, by - y)
            # 進む向きの右が、数字から遠い側
            n = np.array(((ay - y) / a + (y - by) / b, (x - ax) / a + (bx - x) / b))
            n *= 2 / max(n @ n, 0.8)
            near = [int(round(v)) for v in (x - n[0] * width / 2, y - n[1] * width / 2)]
            far = [int(round(v)) for v in (x + n[0] * width / 2, y + n[1] * width / 2)]
            packed.append(pack_point(*near, *(max(-7, min(7, f - v)) for f, v in zip(far, near))))
        return ("!" if solid else "") + "".join(packed)

    outer, inner = [], []
    for level, (distance, width) in enumerate(ISOLINES):
        loops = trace(field, distance + width / 2)

        def area(loop):
            x, y = np.array(loop).T
            return abs(np.sum(x * np.roll(y, -1) - np.roll(x, -1) * y))
        loops.sort(key=area, reverse=True)
        outer.append(pack(loops[0], width))
        # 線の内側に隙間が残らない狭い所は、ずれを0にして、塗りつぶす印にする
        for loop in loops[1:]:
            x0, y0 = (int(v) for v in np.min(loop, 0))
            x1, y1 = (int(v) + 2 for v in np.max(loop, 0))
            inner.append(str(level) + pack(loop, width, field[y0:y1, x0:x1].max() < distance + width + 0.75))
    return "".join(line + "~" for line in outer + inner)


def join_digits(values):
    """5つの数字の等高線を1つにする。頭に、数字ごとの長さを4桁ずつ並べる。"""
    assert len(values) == 5 and max(map(len, values)) < 10000
    return "".join(f"{len(v):04}" for v in values) + "".join(values)


ISO_GAPS = {"Standard": 0, "Nagare": 4}  # ほかの形は6
# 点を減らすときに許すずれ。小さくすると点が増え、1分の絵を1度に描くときに時計の制限を超えて止まる
ISO_TOLERANCE = 0.75


def isoline(folder):
    """数字の周りに、縁から同じ距離の線が画面いっぱいに広がる。"""
    face = Face(((76, 88), (86, 102), (100, 118)), (100, 118), REGULAR, gap=(10, 10, 12), row_gap=(12, 14, 16))
    out = Output(folder)
    widths = {w: [2 * h / face.scale(i) for i, h in enumerate(v)] for w, v in ISO_STROKES.items()}

    def draw(n, i, weight, line, shape, skew):
        strokes = {w: v[i] for w, v in widths.items()}
        return stroke_digit(face, strokes, lambda i, half: 16 * face.scale(i), fixed=True, round_ends=True)(
            n, i, weight, line, shape, skew)
    write_digits(out, face, draw, plate=False, coarse=True)

    styles = [(shape, slant) for shape in face.shapes[:-1] for slant in face.slants] + [("Nagare", "Slanted")]
    jobs = list(itertools.product(styles, range(3), WEIGHTS, range(10)))

    def loops(k):
        (shape, slant), i, weight, n = jobs[k]
        # 時計が数字の画像を置くのと同じ位置を原点にする
        style, numbered = (shape, slant), (i, SIZES[i])
        sheet = draw_sheets(face, draw, False, style, numbered, weight, "Plate")[n // PER_IMAGE["Plate"]]
        width = sheet.width // PER_IMAGE["Plate"]
        left = n % PER_IMAGE["Plate"] * width
        return iso_loops(sheet.crop((left, 0, left + width, sheet.height)), ISO_MARGIN, ISO_GAPS.get(shape, 6))
    values = share_all(loops, len(jobs))
    # 番号の一覧がメモリーを使うので、数字5つずつを1つのファイルにする
    names = [out.text(f"Lines{shape}{slant}{SIZES[i]}{weight}{n}", join_digits(values[k:k + 5]))
             for k, ((shape, slant), i, weight, n) in enumerate(jobs) if n % 5 == 0]
    out.picker("isolines", names, "等高線の多角形。数字5つずつ。(((形 * 2 + 傾き) * 3 + 大きさ) * 3 + 太さ) * 2 + 数字 / 5。"
                                  "ナガレは傾き0だけ", "Strings")
    out.const("ISOLINES", len(ISOLINES), "", "等高線の数")
    rows = [["0xFF8A1F"] * len(ISOLINES)]
    for stops, _ in PALETTES.values():
        colors = gradient(stops[::-1], np.linspace(0, 1, len(ISOLINES)))
        rows.append(["0x%02X%02X%02X" % tuple(int(round(v)) for v in c) for c in colors])
    out.table("LINE_COLORS", rows, "線の色。元の色と、選べる配色ごと。内側から")
    out.close()
    write_launcher(folder, Face(BIG, (84, 100), (0.105, 31 / 84)), ("#ffffff", "#ffffff"), "#ff8a1f")


STRIDE_STROKES = {"Light": 11, "Regular": 20, "Bold": 31}
# 筋のアイコン。上の筋から順。中心が0,0で、一辺20の枠に収まる。重なった所は抜ける
STREAK_ICONS = {
    "Battery": "M-9 -6H6.5V-2.5H9V2.5H6.5V6H-9ZM-6.5 -3.5V3.5H4V-3.5Z",
    "Stress": "M-10 -1H-5.5L-3 -9H-.5L2.8 3.5L4.5 -1H10V2H6.5L4 9H1.5L-1.7 -3.5L-3.4 2H-10Z",
    "Heart": base.HEART,
    "Floors": "M-9 9V4H-4V-1H1V-6H9V9Z",
    "Active": "M-2.5 -10H2.5V-7.6H-2.5ZM0 -6.5C4.42 -6.5 8 -2.92 8 1.5C8 5.92 4.42 9.5 0 9.5C-4.42 9.5 -8 5.92 -8 1.5"
              "C-8 -2.92 -4.42 -6.5 0 -6.5ZM-1.2 -3.5V2.7H4.5V.3H1.2V-3.5Z",
    "Steps": base.STEPS,
    "Body": "M2 -10L-7 2H-1L-3 10L7 -3H1Z",
}


def path_icon(path, scale):
    """パスを塗った絵。scaleは、一辺20の枠を縮める割合。"""
    size = 2 * math.ceil(10 * scale + 1)
    solid = np.zeros((size * SS, size * SS), bool)
    points = []
    for command, rest in re.findall(r"([MCLHVZ])([^MCLHVZ]*)", path):
        v = [float(t) for t in re.findall(r"-?(?:\d+\.\d+|\d+|\.\d+)", rest)]
        if command in "ML":
            points.append((v[0], v[1]))
        elif command == "H":
            points.append((v[0], points[-1][1]))
        elif command == "V":
            points.append((points[-1][0], v[0]))
        elif command == "C":
            for i in range(0, len(v), 6):
                p = [points[-1], *zip(v[i:i + 6:2], v[i + 1:i + 6:2])]
                for t in np.arange(1, 13) / 12:
                    w = ((1 - t) ** 3, 3 * t * (1 - t) ** 2, 3 * t * t * (1 - t), t ** 3)
                    points.append(tuple(sum(a * q[j] for a, q in zip(w, p)) for j in (0, 1)))
        else:
            part = Image.new("L", (size * SS, size * SS))
            ImageDraw.Draw(part).polygon([((x * scale + size / 2) * SS - 0.5, (y * scale + size / 2) * SS - 0.5)
                                          for x, y in points], fill=255)
            solid ^= np.asarray(part) > 0
            points = []
    return base.smooth(Image.fromarray(solid.astype(np.uint8) * 255), (size, size))


class LeaningFace(Face):
    """文字を横に倒す文字盤。4つの数字の境も、同じだけ倒れる。"""

    def cells(self, i, mode):
        if mode == "Brush":
            return super().cells(i, mode)
        if (i, mode) not in self.known:
            W, H = self.sizes[i]
            gap, row_gap, side = self.gap[i], self.row_gap[i], shear_pad(H, SLANT)
            places = [(self.left(i, column) - side, self.top(i, row, column, 0)) for row in (0, 1) for column in (0, 1)]
            shift = side + H * SLANT / 2
            x0, x1 = places[0][0], places[1][0] + W + 2 * side
            y0, y1 = places[0][1], places[2][1] + H
            self.known[i, mode] = Cells(places, SLANT, 0, (shift - gap / 2, shift + W + gap / 2),
                                        (-row_gap / 2, H + row_gap / 2), (2, 2), [[x0, y0, x1 - x0, y1 - y0]],
                                        row_gap // 2 + H + 20)
        return self.known[i, mode]


def stride(folder):
    """横に倒した数字の左に、1本ごとに違う値の筋が伸びる。筋は時計が描く。"""
    face = LeaningFace(((66, 97), (77, 112), (88, 129)), (88, 129), REGULAR, gap=(8, 10, 11), row_gap=(6, 6, 7),
                       slants=("Upright",), brush=1.0)  # どの形も、この文字盤の角度に倒しておく
    out = Output(folder)
    write_digits(out, face, stroke_digit(face, STRIDE_STROKES, lambda i, half: 20 * face.scale(i),
                                         fixed=True, shear=SLANT), plate=False, coarse=True)
    names = [out.white(f"Streak{name}{size}", path_icon(path, 0.66 * face.scale(i)))
             for i, size in enumerate(SIZES) for name, path in STREAK_ICONS.items()]
    out.picker("streakIcon", names, "筋のアイコン。大きさ * 筋の数 + 筋")
    out.const("SCALES", [round(face.scale(i), 3) for i in range(3)], " as Array<Float>", "「大」を1とした数字の大きさ")
    # 角の丸くない形は、左下が丸い画面からはみ出さないよう控える。ナガレはもともと段がずれている
    out.table("ROW_SHIFTS", [[round(d * face.scale(i)) for d in shifts]
                             for shifts in ((33, -43), (33, -33), (17, 0)) for i in range(3)],
              "時と分を左右にずらす量。(標準、ほかの形、ナガレ) * 3 + 大きさ")
    out.close()
    write_launcher(folder, Face(BIG, (84, 100), (0.105, 31 / 84)), ("#c8f31d", "#c8f31d"), "#c8f31d")


# ---- 今の天気を見せる文字盤。模様、値、グラデーションは時計が描く。共通のコードは common/weather にある ----

FIVES = {"Plate": 5, "Line": 5}  # 画像の数を抑える。数字は1分に1度しか読まない
# 常時表示で光る画素を画面の1割未満に抑えるため、輪郭の線が多い形は、線を細くして縁の薄い画素を捨てる。
# 値は、捨てる濃さの上限
THIN_LINE = 1.0
THIN_SHAPES = {"Pixel": 70, "Inline": 70, "Shadow": 70, "Halftone": 100}
WEATHER_LAUNCHER = ("#ff8a2b", "#8be85a", "#38b2ff")


def thin_lines(draw):
    """draw と同じ数字。ただし THIN_SHAPES の輪郭は細くする。"""
    def thin(n, i, weight, line, shape, skew):
        if not line or shape not in THIN_SHAPES:
            return draw(n, i, weight, line, shape, skew)
        usual, base.OUTLINE = base.OUTLINE, THIN_LINE
        try:
            image = draw(n, i, weight, line, shape, skew)
        finally:
            base.OUTLINE = usual
        return image.point(lambda v: v if v >= THIN_SHAPES[shape] else 0)
    return thin


def write_stops(out):
    out.table("PALETTE_STOPS", [["0x" + c[1:].upper() for c in stops] for stops, _ in PALETTES.values()],
              "選べる配色ごとの、グラデーションの上、中、下の色")


def moved(cells, dx, dy):
    """並べ方はそのままで、全体をずらす。"""
    return Cells([(x + dx, y + dy) for x, y in cells.points], cells.lean, cells.tilt, cells.columns, cells.rows,
                 cells.reach, [[x + dx, y + dy, w, h] for x, y, w, h in cells.blits], cells.distance)


def write_zones(out, face):
    """時の数字が占める高さ。模様とグラデーションを合わせるのに使う。"""
    rows = []
    for mode in face.modes():
        for i in range(3):
            cells = face.cells(i, mode)
            inset = 1.5 if mode == "Brush" else face.row_gap[i] / 2
            top, _, _ = cells.borders()
            hour = [y + x * cells.tilt for x, y in cells.points[:2]]
            bottom = min(hour) + cells.rows[1]
            rows.append([round(top + inset - C * cells.tilt), round(bottom - inset - C * cells.tilt),
                         round(cells.tilt * 1000)])
    out.table("HOUR_ZONES", rows, "時の数字の、画面の中央での上端と下端、右へ1画素進むごとに上がる量の1000倍。"
                                  "並べ方 * 3 + 大きさ")


class SquallFace(Face):
    """時の方が分より高い。row が0なら時、1なら分の数字を作る。4つの置き場所は、どちらも同じ位置を返す。"""

    HEIGHTS = ((86, 75), (102, 88), (120, 104))
    MIDDLE = 188  # 数字全体の中央の高さ

    def __init__(self, row):
        sizes = [(W, h[row]) for W, h in zip((68, 80, 94), self.HEIGHTS)]
        super().__init__(sizes, (94, 120), (0.105, 0.37), gap=(6, 7, 8), brush=0.92)
        self.row = row

    def cells(self, i, mode):
        if (i, mode) in self.known:
            return self.known[i, mode]
        if mode == "Brush":
            cells = moved(brush_cells(self, i), 0, self.MIDDLE - SCREEN // 2)
        else:
            skew = base.SLANTS[mode]
            W, H = self.sizes[i]
            gap, heights = self.gap[i], self.HEIGHTS[i]
            top = self.MIDDLE - (sum(heights) + gap) // 2
            places = []
            for y in (top, top + heights[0] + gap):
                places += [(self.left(i, column), math.floor(y - (self.left(i, column) + W - C) * skew + 0.5))
                           for column in (0, 1)]
            bottom = heights[1] + math.ceil(W * skew) + 1
            x0, x1 = places[0][0] - 1, places[1][0] + W + 1
            blits = [[a, places[k][1] - 1, b - a, places[k + 2][1] + bottom - places[k][1] + 1]
                     for k, (a, b) in enumerate(((x0, SCREEN // 2), (SCREEN // 2, x1)))]
            cells = Cells(places, 0, skew, (-gap / 2, W + gap / 2),
                          (W * skew - gap / 2, W * skew + H + gap / 2), (2, 2), blits, 0)
        cells.hour_only = True
        self.known[i, mode] = cells
        return cells


def scatter(count):
    """雪の粒の中心と半径。前から順に使えば、いくつでも散らばって見える。"""
    r, found = random.Random(5), []
    while len(found) < count:
        for _ in range(4000):
            p, size = (r.uniform(100, 290), r.uniform(80, 158)), r.choice((2.2, 3, 3.9))
            if all(math.dist(p, q) > 13 for q, _ in found):
                found.append((p, size))
                break
        else:
            break
    return found


def squall(folder):
    """時の数字の中に、今の天気が見える。"""
    hour, minute = SquallFace(0), SquallFace(1)
    out = Output(folder)
    write_digits(out, hour, thin_lines(block_digit(hour)), colored=True, counts=FIVES)
    names = write_sheets(out, minute, thin_lines(block_digit(minute)), plate=False, coarse=True, counts=FIVES, prefix="Minute")
    out.picker("minuteDigit", names, "分の数字。白い字と、常時表示の輪郭。digit と同じ並び")
    layouts = [minute.cells(i, mode) for mode in minute.modes() for i in range(3)]
    out.chooser("minuteCells", [[*c.size, *itertools.chain(*c.places)] for c in layouts], " as Array<Number>",
                "cells と同じ並びで、分の数字の分。時の置き場所は使わない")
    write_zones(out, hour)
    flakes = scatter(62)
    out.const("FLAKES", '"' + "".join(f"{x:03.0f}{y:03.0f}{size * 10:02.0f}" for (x, y), size in flakes) + '"', "",
              "雪の粒。中心のx、yを3桁ずつ、半径の10倍を2桁で並べる")
    write_stops(out)
    out.close()
    write_launcher(folder, Face(BIG, (84, 100), (0.105, 31 / 84)), WEATHER_LAUNCHER, "#4db4ff")


def okta(folder):
    """縁に8つの目盛りを並べ、値を1つずつ見せる。"""
    face = Face(((52, 66), (62, 78), (72, 91)), (72, 91), (0.105, 0.37), gap=(6, 7, 8), brush=0.7)
    out = Output(folder)
    write_digits(out, face, thin_lines(block_digit(face)), counts=FIVES)
    write_zones(out, face)
    write_stops(out)
    out.close()
    write_launcher(folder, Face(BIG, (84, 100), (0.105, 31 / 84)), WEATHER_LAUNCHER, "#ffd53a")


class RowFace(Face):
    """数字を1段に並べる。傾けるときは横に倒す。lefts は大きさごとの、それぞれの字の左端。"""

    def __init__(self, sizes, tops, lefts, brush, brush_step):
        super().__init__(sizes, sizes[2], (0.105, 0.37), brush=brush)
        self.tops, self.lefts, self.brush_step = tops, lefts, brush_step

    def cells(self, i, mode):
        if (i, mode) in self.known:
            return self.known[i, mode]
        W, H = self.sizes[i]
        side = shear_pad(H, SLANT) if mode == "Slanted" else 0
        columns, rows = (-side, W + side), (0, H)
        places = [(x - side, self.tops[i]) for x in self.lefts[i]]
        if mode == "Slanted":
            columns = (0, W + 2 * side)
        if mode == "Brush":
            ink = np.any([np.asarray(brush_ink(self, n, i, weight)) > 40 for n in range(10) for weight in WEIGHTS], 0)
            y, x = np.nonzero(ink)
            columns, rows = (x.min(), x.max() + 1), (y.min(), y.max() + 1)
            # 字の枠は隣と重なるほど広いので、字の中央を、標準の字の中央に合わせる
            middle = (columns[0] + columns[1]) / 2
            places = [(round(C + (a + W / 2 - C) * self.brush_step - middle),
                       round(self.tops[i] + H / 2 - (rows[0] + rows[1]) / 2)) for a in self.lefts[i]]
        cells = Cells(places, 0, 0, columns, rows, (2, 2), [], 0)
        cells.blits = [[0, 0, 1, 1]]  # 使わない
        self.known[i, mode] = cells
        return cells


def row_digit(face):
    """横に倒した数字。両側に shear_pad ずつ広い画像を返す。"""
    upright = block_digit(face)

    def draw(n, i, weight, line, shape, skew):
        if not skew:
            return upright(n, i, weight, line, shape, 0)
        W, H = face.sizes[i]
        base.WEIGHTS = face.weights
        margin, side = 4, shear_pad(H, SLANT)
        solid = base.solid_digit(n, W, H, weight, shape, 0, margin)
        size = (W + 2 * (margin + side), solid.height // SS)
        image = Image.new("L", (size[0] * SS, solid.height))
        image.paste(solid, (side * SS, 0))
        image = lean(image, SLANT)
        image = base.smooth(base.outline(image) if line else image, size, shape in base.CRISP)
        cut = margin - PAD
        return image.crop((cut, cut, size[0] - cut, size[1] - cut))
    return draw


def celsius(folder):
    """時刻を1段に並べ、その下に気温を同じくらい大きく置く。"""
    middle = 181  # 時刻と気温を合わせた中央の高さ。小さくするときの軸
    sizes, tops, lefts = ((45, 61), (53, 72), (62, 84)), [], []
    for (W, H), f in zip(sizes, (0.73, 0.86, 1)):
        gap, half = round(7 * f), round(12 * f)
        tops.append(round(middle - 65 * f - H / 2))
        lefts.append([195 - half - gap // 2 - gap % 2 - 2 * W + (W + gap) * k if k < 2
                      else 195 + half + gap // 2 + (W + gap) * (k - 2) for k in range(4)])
    time = RowFace(sizes, tops, lefts, 0.7, 1.0)
    out = Output(folder)
    write_digits(out, time, thin_lines(row_digit(time)), plate=False, coarse=True, counts=FIVES)
    out.table("COLONS", [[round(middle - 65 * f - 84 * f / 2 + y * f) for y in (22, 53)] + [round(8 * f), round(9 * f)]
                         for f in (0.73, 0.86, 1)], "時と分の間の点の、上の2つの端と、幅、高さ。大きさの順")
    sizes = ((54, 82), (64, 96), (74, 112))
    temp = RowFace(sizes, (0, 0, 0), [[0]] * 3, 0.9, 1.0)
    names = write_sheets(out, temp, row_digit(temp), plate=False, coarse=True, counts={"Plate": 5}, prefix="Temp")
    out.picker("tempDigit", names, "気温の数字。(((形 * 2 + 傾き) * 3 + 大きさ) * 3 + 太さ) * 2 + 数字 / 5。ナガレは傾き0だけ")
    rows = []
    for mode in temp.modes():
        for i, (W, H) in enumerate(sizes):
            cells = temp.cells(i, mode)
            x, y = cells.places[0]
            rows.append([*cells.size, x, y, W, H])
    out.table("TEMP_CELLS", rows, "気温の1文字の画像の幅と高さ、字の左上から見た画像の左上、字の幅と高さ。"
                                  "並べ方 * 3 + 大きさ")
    out.const("TEMP_MIDDLES", [round(middle + 51 * f) for f in (0.73, 0.86, 1)], " as Array<Number>",
              "気温の中央の高さ。大きさの順")
    write_stops(out)
    out.close()
    write_launcher(folder, Face(BIG, (84, 100), (0.105, 31 / 84)), WEATHER_LAUNCHER, "#ff8a2b")


FACES = (heartbeat, afterglow, luminous, contour, tracklane, ridgeline, horizon, summit, solstice,
         pulse, isoline, stride, squall, okta, celsius)

if __name__ == "__main__":
    for make in FACES:
        if len(sys.argv) < 2 or make.__name__ in sys.argv[1:]:
            os.makedirs(os.path.join(ROOT, make.__name__, "source"), exist_ok=True)
            make(make.__name__)
            print(make.__name__)
