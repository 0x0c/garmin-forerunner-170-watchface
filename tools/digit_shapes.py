"""「標準」以外の数字の形。Akiraが2027-01-01に選んだ5つ。

mask(shape, n, W, H, weight, margin) が、傾けていない1文字を SS 倍の大きさの白黒画像で返す。
weightは "Light"、"Regular"、"Bold"。周りに margin 画素の余白が付く。
"""
import math

import numpy as np
from PIL import Image, ImageDraw

SS = 16  # make_digits.py と同じ倍率


class Canvas:
    """W x H の枠に多角形を足したり引いたりする。座標は1画素単位。"""

    def __init__(self, W, H, margin):
        self.W, self.H, self.margin = W, H, margin
        self.image = Image.new("L", ((W + 2 * margin) * SS, (H + 2 * margin) * SS))
        self.pen = ImageDraw.Draw(self.image)

    def polygon(self, points, add=True):
        # Pillowは端の画素まで塗るので、半画素ずらして太りを打ち消す
        m = self.margin
        self.pen.polygon([((x + m) * SS - 0.5, (y + m) * SS - 0.5) for x, y in points],
                         fill=255 if add else 0)

    def box(self, x0, y0, x1, y1, add=True):
        self.polygon([(x0, y0), (x1, y0), (x1, y1), (x0, y1)], add)

    def ellipse(self, x, y, rx, ry, add=True):
        self.polygon([(x + rx * math.cos(a * math.tau / 72), y + ry * math.sin(a * math.tau / 72))
                      for a in range(72)], add)

    def clip(self):
        """枠からはみ出したところを消す。"""
        m = self.margin * SS
        inside = self.image.crop((m, m, m + self.W * SS, m + self.H * SS))
        self.image.paste(0, (0, 0) + self.image.size)
        self.image.paste(inside, (m, m))
        return self


# ---- 線をつないだ形 ----

def cut_corners(points, r, rounded):
    """折れ線の角を、45度に落とすか丸める。"""
    closed = points[0] == points[-1]
    corners = points[:-1] if closed else points
    out = []
    for i, c in enumerate(corners):
        if not closed and i in (0, len(corners) - 1):
            out.append(c)
            continue
        ends = []
        for z in (corners[i - 1], corners[(i + 1) % len(corners)]):
            d = math.dist(c, z)
            t = min(r, d * 0.499) / d
            ends.append((c[0] + (z[0] - c[0]) * t, c[1] + (z[1] - c[1]) * t))
        if rounded:
            for k in range(13):
                t = k / 12
                out.append(tuple((1 - t) ** 2 * ends[0][j] + 2 * t * (1 - t) * c[j] + t * t * ends[1][j]
                                 for j in (0, 1)))
        else:
            out += ends
    return out + [out[0]] if closed else out


def stroke(canvas, paths, tv, th, r, rounded, add=True, width=None, cap=0.0):
    """縦の線の幅がtv、横の線の高さがthになるように折れ線を描く。

    縦にtv/th倍した座標で同じ太さの線を引き、縦を元に戻す。
    """
    k = tv / th
    half = (width or tv) / 2
    for path in paths:
        points = cut_corners([(x, y * k) for x, y in path], r, rounded)
        closed = points[0] == points[-1]
        n = len(points) - 1
        ways = []
        for a, b in zip(points, points[1:]):
            d = math.dist(a, b)
            ways.append(((b[0] - a[0]) / d, (b[1] - a[1]) / d))
        for i in range(n):
            ux, uy = ways[i]
            quad = []
            for end, other in ((i, i - 1), (i + 1, i + 1)):
                x, y = points[end]
                joined = closed or 0 <= other < n
                lean = 0.0
                if not joined:
                    x += ux * cap * (1 if end > i else -1)
                    y += uy * cap * (1 if end > i else -1)
                elif not rounded:
                    # 隣の線と合わさる斜めの切り口
                    vx, vy = ways[other % n]
                    turn = math.atan2(ux * vy - uy * vx, ux * vx + uy * vy)
                    lean = math.tan(turn / 2) * (-1 if end > i else -1)
                side = [(x - uy * half * s + ux * half * s * lean,
                         (y + ux * half * s + uy * half * s * lean) / k) for s in (1, -1)]
                quad += side if end == i else side[::-1]
            canvas.polygon(quad, add)
        if rounded:
            for x, y in points if closed else points[1:-1]:
                canvas.ellipse(x, y / k, half, half / k, add)


def skeleton(n, W, H, tv, th):
    a, b, y0, y1, m = tv / 2, W - tv / 2, th / 2, H - th / 2, H / 2
    return {
        0: [[(a, y0), (b, y0), (b, y1), (a, y1), (a, y0)]],
        2: [[(0, y0), (b, y0), (b, m), (a, m), (a, y1), (W, y1)]],
        3: [[(0, y0), (b, y0), (b, y1), (0, y1)], [(W * 0.12, m), (b, m)]],
        4: [[(a, 0), (a, H * 0.66), (W, H * 0.66)], [(b, 0), (b, H)]],
        5: [[(W, y0), (a, y0), (a, m), (b, m), (b, y1), (0, y1)]],
        6: [[(W, y0), (a, y0), (a, y1), (b, y1), (b, m), (a, m)]],
        8: [[(a, y0), (b, y0), (b, y1), (a, y1), (a, y0)], [(a, m), (b, m)]],
        9: [[(0, y1), (b, y1), (b, y0), (a, y0), (a, m), (b, m)]],
    }.get(n)


def chamfer(n, W, H, weight, margin):
    """角を45度で落とす。"""
    tv, th = {"Bold": (0.345 * W, 0.235 * H), "Regular": (0.235 * W, 0.165 * H),
              "Light": (0.125 * W, 0.1 * H)}[weight]
    c = Canvas(W, H, margin)
    path = skeleton(n, W, H, tv, th)
    if n == 1:
        path = [[(W * 0.53, 0), (W * 0.53, H)]]
        x, x0 = W * 0.53 - tv / 2, W * 0.06
        y0, q = (x + 1 - x0) * 0.8, th * 1.2
        c.polygon([(x + 1, 0), (x + 1, q), (x0, y0 + q), (x0, y0)])
        c.box(W * 0.08, H - th, W * 0.98, H)
    if n == 7:
        path = [[(0, th / 2), (W - tv / 2, th / 2), (W - tv / 2, H * 0.32), (W * 0.44, H * 0.66),
                 (W * 0.44, H)]]
    stroke(c, path, tv, th, W * (0.17 if weight == "Bold" else 0.2), False)
    return c.clip().image


def inline(n, W, H, weight, margin):
    """線の中心に細い溝を彫る。"""
    tv, th = {"Bold": (0.36 * W, 0.26 * H), "Regular": (0.28 * W, 0.215 * H),
              "Light": (0.2 * W, 0.165 * H)}[weight]
    groove = W * (0.055 if weight == "Light" else 0.05)
    path = skeleton(n, W, H, tv, th)
    if n == 1:
        path = [[(W * 0.12, th / 2), (W * 0.56, th / 2), (W * 0.56, H)]]
    if n == 7:
        path = [[(0, th / 2), (W - tv / 2, th / 2), (W - tv / 2, H * 0.36), (W * 0.44, H * 0.66),
                 (W * 0.44, H)]]
    c = Canvas(W, H, margin)
    stroke(c, path, tv, th, W * 0.14, True)
    c.clip()
    stroke(c, path, tv, th, W * 0.14, True, add=False, width=groove, cap=groove / 2)
    return c.image


# ---- 四角い塊をくり抜いた形 ----

def slab(x0, y0, x1, y1, corners=(None,) * 4):
    """角を丸めた四角形。cornersは左上、右上、右下、左下の (横の半径, 縦の半径) か None。"""
    points = []
    places = ((x0, y0, 1, 1), (x1, y0, -1, 1), (x1, y1, -1, -1), (x0, y1, 1, -1))
    for i, ((cx, cy, sx, sy), corner) in enumerate(zip(places, corners)):
        if not corner:
            points.append((cx, cy))
            continue
        rx, ry = corner
        z = min(1, (x1 - x0) * (0.499 if corners[i ^ 1] else 0.96) / rx,
                (y1 - y0) * (0.499 if corners[3 - i] else 0.96) / ry)
        turn = [(cx + sx * rx * z * (1 - math.cos(math.radians(a))),
                 cy + sy * ry * z * (1 - math.sin(math.radians(a)))) for a in range(0, 91, 6)]
        points += turn if sx == sy else turn[::-1]
    return points


# 上と下のくり抜きが開く側。-1は左、1は右、0は閉じる
OPENINGS = {2: (-1, 1), 3: (-1, -1), 5: (1, -1), 6: (1, 0), 8: (0, 0), 9: (0, -1)}
# 丸める外側の角。左上、右上、右下、左下の順
ROUNDED = {0: "1111", 2: "0101", 3: "0110", 4: "0001", 5: "0010", 6: "1011", 7: "0100", 8: "1111", 9: "1110"}


def frame(c, n, W, H, s, top, middle, bottom, outer=None, seven=0.36):
    """縦の線の幅がs、横の線の高さがtop、middle、bottomの数字を描く。outerは外側の角の半径。"""
    my = H / 2
    corners = tuple(outer if mark == "1" else None for mark in ROUNDED.get(n, "0000"))

    if n == 0:
        c.polygon(slab(0, 0, W, H, corners))
        c.box(s, top, W - s, H - bottom, False)
    elif n == 1:
        x = W * 0.54 - s / 2
        c.box(x, 0, x + s, H)
        c.box(W * 0.1, 0, x + 1, top)
        c.box(W * 0.08, H - bottom, W * 0.98, H)
    elif n == 4:
        y = max(my, H * 0.62) + middle / 2
        c.polygon(slab(0, 0, W, y, corners))
        c.box(W - s, 0, W, H)
        c.box(s, -H, W - s, y - middle, False)
    elif n == 7:
        s, x, y = s * 1.08, W * seven, top * 1.02
        turn = outer and (min(outer[0], W * 0.12), min(outer[1], top * 0.6))
        c.polygon(slab(0, 0, W, top, (None, turn, None, None)))
        c.polygon([(W, top - 0.5), (W, y + H * 0.06), (x + s, H), (x, H), (W - s, y + H * 0.03),
                   (W - s, top - 0.5)])
    else:
        c.polygon(slab(0, 0, W, H, corners))
        for (y0, y1), side in zip(((top, my - middle / 2), (my + middle / 2, H - bottom)), OPENINGS[n]):
            c.box(-W if side < 0 else s, y0, 2 * W if side > 0 else W - s, y1, False)


def grow(mask, r):
    """白いところを、どの向きにもr画素(SS倍の画素)広げる。"""
    height, width = mask.shape
    total = np.cumsum(np.pad(mask.astype(np.int32), ((0, 0), (r + 1, r))), axis=1)
    out = np.zeros_like(mask)
    for dy in sorted({*range(-r, r + 1, 3), 0, r}):
        dx = int(math.sqrt(r * r - dy * dy))
        row = (total[:, r + 1 + dx:r + 1 + dx + width] - total[:, r - dx:r - dx + width]) > 0
        out[max(dy, 0):height + min(dy, 0)] |= row[max(-dy, 0):height + min(-dy, 0)]
    return out


def spread(mask, r):
    """白いところを上下左右にr画素(SS倍の画素)ずつ広げる。"""
    for axis in (0, 1):
        pad = [(0, 0), (0, 0)]
        pad[axis] = (r + 1, r)
        total = np.cumsum(np.pad(mask.astype(np.int32), pad), axis=axis)
        size = mask.shape[axis]
        mask = (np.take(total, range(2 * r + 1, 2 * r + 1 + size), axis=axis)
                - np.take(total, range(size), axis=axis)) > 0
    return mask


def shadow(n, W, H, weight, margin):
    """右下に、離れた影の縁を付ける。"""
    bold = weight == "Bold"
    d = W * (0.13 if bold else 0.1)
    w, h = W - d, H - d
    s, t = {"Bold": (0.34, 0.215), "Regular": (0.225, 0.15), "Light": (0.115, 0.09)}[weight]
    c = Canvas(W, H, margin)
    frame(c, n, w, h, w * s, h * t, h * t, h * t, (w * 0.16, w * 0.16))
    # 影をずらすときにはみ出さないよう、本体の枠で切る
    m = margin * SS
    body = np.zeros(np.asarray(c.image).shape, bool)
    edge = (slice(m, m + round(h * SS)), slice(m, m + round(w * SS)))
    body[edge] = np.asarray(c.image)[edge] > 0
    cast = np.zeros_like(body)
    steps = round(d * SS)
    for i in range(0, steps + 1, 2):
        cast[i:, i:] |= body[:body.shape[0] - i, :body.shape[1] - i]
    cast &= ~grow(body, round(W * (0.035 if bold else 0.03) * SS))
    # 細すぎる切れ端を消す
    r = round(0.7 * SS)
    cast = spread(~spread(~cast, r), r)
    return Image.fromarray(np.where(body | cast, 255, 0).astype(np.uint8))


# ---- 点で組む形 ----

BITMAPS = {
    "Bold": {
        0: ".####. ###### ##..## ##..## ##..## ##..## ###### .####.",
        1: ".####. #####. ..###. ..##.. ..##.. ..##.. ###### ######",
        2: "#####. ###### ....## .##### #####. ##.... ###### ######",
        3: "#####. ###### ....## .##### .##### ....## ###### #####.",
        4: "##..## ##..## ##..## ##..## ###### ###### ....## ....##",
        5: "###### ###### ##.... #####. .##### ....## ###### #####.",
        6: ".##### ###### ##.... #####. ###### ##..## ###### .####.",
        7: "###### ###### ....## ...### ..###. ..##.. ..##.. ..##..",
        8: ".####. ###### ##..## .####. ###### ##..## ###### .####.",
        9: ".####. ###### ##..## ###### .##### ....## ###### #####.",
    },
    "Light": {
        0: ".######. #......# #......# #......# #......# #......# #......# #......# .######.",
        1: "..###... .#..#... ....#... ....#... ....#... ....#... ....#... ....#... .#######",
        2: "#######. .......# .......# .......# .######. #....... #....... #....... ########",
        3: "#######. .......# .......# .......# .######. .......# .......# .......# #######.",
        4: "#......# #......# #......# #......# #......# ######## .......# .......# .......#",
        5: "######## #....... #....... #....... #######. .......# .......# .......# #######.",
        6: ".####### #....... #....... #....... #######. #......# #......# #......# .######.",
        7: "######## .......# ......#. .....#.. ....#... ....#... ....#... ....#... ....#...",
        8: ".######. #......# #......# #......# .######. #......# #......# #......# .######.",
        9: ".######. #......# #......# #......# .####### .......# .......# .......# #######.",
    },
}


def regular_bitmaps():
    """中字。9 x 12のます目で、線は2ます、角の1ますを欠く。"""
    W, H = 9, 12
    left, right = (0, 0, 2, H), (W - 2, 0, W, H)
    top, middle, bottom = (0, 0, W, 2), (0, 5, W, 7), (0, H - 2, W, H)
    upper = lambda r: (r[0], 0, r[2], 7)
    lower = lambda r: (r[0], 5, r[2], H)
    parts = {
        0: ([left, right, top, bottom], "1111", ()),
        1: ([(4, 0, 6, H), (2, 1, 4, 3), (1, H - 2, W, H)], "0000", ()),
        2: ([top, upper(right), middle, lower(left), bottom], "0100", ((8, 6), (0, 5))),
        3: ([top, right, (2, 5, W, 7), bottom], "0110", ()),
        4: ([(0, 0, 2, 8), (0, 6, W, 8), right], "0000", ()),
        5: ([top, upper(left), middle, lower(right), bottom], "0010", ((8, 5), (0, 6))),
        6: ([top, left, middle, lower(right), bottom], "1011", ((8, 5),)),
        7: ([top, (7, 0, 9, 4), (6, 4, 8, 6), (5, 6, 7, 8), (4, 8, 6, H)], "0000", ()),
        8: ([left, right, top, middle, bottom], "1111", ()),
        9: ([top, upper(left), middle, right, bottom], "1110", ((0, 6),)),
    }
    out = {}
    for n, (boxes, marks, more) in parts.items():
        corners = ((0, 0), (W - 1, 0), (W - 1, H - 1), (0, H - 1))
        missing = {p for p, mark in zip(corners, marks) if mark == "1"} | set(more)
        out[n] = " ".join("".join(
            "#" if (x, y) not in missing and any(a <= x < c and b <= y < d for a, b, c, d in boxes)
            else "." for x in range(W)) for y in range(H))
    return out


BITMAPS["Regular"] = regular_bitmaps()


def cells(n, weight):
    """点のあるます目の (列, 行) と、列と行の数。"""
    rows = BITMAPS[weight][n].split()
    return ([(x, y) for y, row in enumerate(rows) for x, mark in enumerate(row) if mark == "#"],
            len(rows[0]), len(rows))


def pixel(n, W, H, weight, margin):
    """四角いタイル。境目がにじまないよう、端を画素に合わせる。"""
    marks, columns, rows = cells(n, weight)
    c = Canvas(W, H, margin)
    X = [round(W * i / columns) for i in range(columns + 1)]
    Y = [round(H * i / rows) for i in range(rows + 1)]
    for x, y in marks:
        c.box(X[x] + 1, Y[y] + 1, X[x + 1] - 1, Y[y + 1] - 1)
    return c.image


def halftone(n, W, H, weight, margin):
    """丸い点。中字と太字は、下へ行くほど小さくなる。"""
    c = Canvas(W, H, margin)
    if weight == "Bold":
        columns, rows = 9, 12
        body = Canvas(W, H, 0)
        frame(body, n, W, H, W / 3, H / 4, H / 6, H / 4, seven=0.42)
        marks = [(x, y) for y in range(rows) for x in range(columns)
                 if body.image.getpixel((int((x + 0.5) * W / columns * SS), int((y + 0.5) * H / rows * SS)))]
    else:
        marks, columns, rows = cells(n, weight)
    pitch = min(W / columns, H / rows)
    for x, y in marks:
        r = {"Light": 0.42, "Regular": 0.6 - 0.22 * y / 11, "Bold": 0.66 - 0.33 * y / 11}[weight]
        c.ellipse((x + 0.5) * W / columns, (y + 0.5) * H / rows, pitch * r, pitch * r)
    return c.clip().image


SHAPES = {"Chamfer": chamfer, "Pixel": pixel, "Inline": inline, "Shadow": shadow, "Halftone": halftone}


def mask(shape, n, W, H, weight, margin):
    return SHAPES[shape](n, W, H, weight, margin)
