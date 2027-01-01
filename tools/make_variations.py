"""README の最初の画像 docs/images/variations.png を作る。

時計に載せる画像と、Digits.mc の表をそのまま読み、時計のコードと同じ順に重ねる。
見せる組み合わせは、下の ROWS を書き換えて変える。文字盤、配色、数字の形が増えたときも、
ここに1行足して実行し直す。

    python3 tools/make_variations.py

Pillow が要る。値の文字は、時計の Roboto Condensed Bold の代わりに Arial Narrow Bold で書く。
"""

import ast
import math
import re
from functools import lru_cache
from pathlib import Path
from xml.etree import ElementTree

from PIL import Image, ImageChops, ImageDraw, ImageFont

from palettes import PALETTES

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / "docs/images/variations.png"
FONT = "/System/Library/Fonts/Supplemental/Arial Narrow Bold.ttf"

SHAPES = ["Standard", "Chamfer", "Pixel", "Inline", "Shadow", "Halftone", "Nagare"]
SIZES = ["Small", "Medium", "Large"]
WEIGHTS = {"Light": (0, 0), "Regular": (1, 1), "Bold": (2, 2), "Bold hour": (2, 0)}
WEIGHT_NAMES = ["Light", "Regular", "Bold"]
ALL = ("heart", "steps", "date", "battery", "weather")
SIDES = ("heart", "steps")

# 見せる文字盤。段ごとに、(フォルダー, 時刻, 配色, 大きさ, 太さ, 出す値, 形, 傾き)。
# 配色の None は、その文字盤の元の色。
# 形と傾きは省ける。省くと、標準の形と、その文字盤の元の傾きになる。
# フォルダーだけなら、docs/images/faces にあるシミュレーターの画面を使う
ROWS = [
    [
        ("afterglow", "18:42", None, "Large", "Regular", SIDES),
        ("day", "10:08", "Sakura", "Large", "Bold", (), "Nagare"),
        ("contour", "07:36", "Forest", "Large", "Bold", ()),
        ("day", "05:52", None, "Medium", "Bold hour", ALL),
        ("luminous", "23:19", "Aurora", "Large", "Bold", (), "Inline"),
        ("okta",),
    ],
    [
        ("stride", "20:26", None, "Large", "Bold", ("date",)),
        ("summit", "17:45", None, "Large", "Bold", ()),
        ("squall",),
        ("isoline", "13:07", "TealGreen", "Large", "Bold", ("date",)),
        ("solstice", "14:30", None, "Large", "Bold", SIDES),
        ("ridgeline", "09:24", "Ocean", "Medium", "Bold hour", ()),
        ("pulse", "11:48", None, "Large", "Bold hour", ("date",)),
    ],
    [
        ("celsius",),
        ("tracklane", "06:58", "RedPink", "Large", "Regular", (), "Chamfer"),
        ("heartbeat", "12:40", "Black", "Medium", "Bold", ALL, "Shadow"),
        ("day", "16:03", "Ocean", "Large", "Bold", (), "Halftone", "Upright"),
        ("horizon", "21:57", None, "Large", "Light", SIDES),
        ("day", "08:15", "Flame", "Medium", "Bold", ("date", "weather"), "Pixel", "Upright"),
    ],
]
VALUES = {"heart": "62", "steps": "8,214", "date": "5/24", "battery": "78%"}
FORECAST = ("Partly", "24°", "15°", "30%")  # アイコン、最高気温、最低気温、降水確率
WEEKDAY = "Monday"
SUNRISE, SUNSET = 6.0, 18.0

SCREEN = 390
CENTER = 195
PAD = 1
BLACK, WHITE = 0x000000, 0xFFFFFF
BACKGROUND = (29, 32, 38)
RIM = (74, 80, 92)
GAP = 26
MARGIN = 44


# ---- 時計の描画の代わり ----


def rgb(color):
    return (color >> 16 & 255, color >> 8 & 255, color & 255)


@lru_cache(maxsize=None)
def picture(path):
    return Image.open(path).convert("RGBA")


def tinted(image, color):
    return ImageChops.multiply(image, Image.new("RGBA", image.size, rgb(color) + (255,)))


class Canvas:
    """時計の Dc のうち、文字盤が使うもの。clip は (左, 上, 幅, 高さ)。"""

    def __init__(self, color=BLACK, size=(SCREEN, SCREEN)):
        self.image = Image.new("RGBA", size, rgb(color) + (255,))
        self.clip = None

    def put(self, image, x, y, tint=None):
        layer = Image.new("RGBA", self.image.size)
        layer.paste(image if tint is None else tinted(image, tint), (x, y))
        self.merge(layer)

    def merge(self, layer):
        if self.clip:
            x, y, w, h = self.clip
            shown = Image.new("RGBA", self.image.size)
            box = (x, y, x + w, y + h)
            shown.paste(layer.crop(box), box)
            layer = shown
        self.image.alpha_composite(layer)

    def draw(self, paint, color):
        """paint(ImageDraw, 倍率) を4倍で描き、縮めて重ねる。"""
        mask = Image.new("L", (self.image.width * 4, self.image.height * 4))
        paint(ImageDraw.Draw(mask), 4)
        layer = Image.new("RGBA", self.image.size, rgb(color) + (0,))
        layer.putalpha(mask.resize(self.image.size, Image.LANCZOS))
        self.merge(layer)

    def polygon(self, points, color):
        self.draw(lambda d, k: d.polygon([(x * k, y * k) for x, y in points], fill=255), color)

    def circle(self, x, y, r, color):
        self.draw(lambda d, k: d.ellipse([(x - r) * k, (y - r) * k, (x + r) * k, (y + r) * k],
                                         fill=255), color)


# ---- 文字盤のコードと画像を読む ----


class Digits:
    """文字盤の Digits.mc。定数は名前で、画像は images(関数名) で取り出す。"""

    def __init__(self, folder):
        self.folder = ROOT / folder / "resources"
        self.text = (ROOT / folder / "source/Digits.mc").read_text()

    @lru_cache(maxsize=None)
    def __getattr__(self, name):
        found = re.search(rf"const {name} = (.*?)(?: as [\w<>]+)?;", self.text, re.S)
        if not found:
            raise AttributeError(name)
        value = found.group(1)
        if "Rez." in value:
            value = re.sub(r"Rez\.Drawables\.(\w+)", r"'\1'", value)
        return ast.literal_eval({"true": "True", "false": "False"}.get(value, value))

    def body(self, function):
        return re.search(rf"function {function}\(.*?\n    }}\n", self.text, re.S).group(0)

    @lru_cache(maxsize=None)
    def names(self, function):
        return re.findall(r"Rez\.Drawables\.(\w+)", self.body(function))

    @lru_cache(maxsize=None)
    def rows(self, function):
        """番号から1行を選ぶ関数の、全部の行。"""
        return [ast.literal_eval(row) for row in re.findall(r"return (\[.*\]) as", self.body(function))]

    def image(self, function, i):
        return self.load(self.names(function)[i])

    def load(self, name):
        return picture(self.folder / "digits" / f"{name}.png")


def source_number(path, name):
    """Face.mc などにある、色の定数。"""
    return ast.literal_eval(re.search(rf"const {name} = (\[.*?\]|[\w.]+)", path.read_text()).group(1))


SKY_COLORS = source_number(ROOT / "common/sun/Sun.mc", "SKY_COLORS")


def sky_at(now):
    """Sun.sky と同じ。0が日の出、1が昼、2が日の入り、3が夜。"""
    if SUNRISE - 1.35 <= now < SUNRISE + 1.35:
        return 0
    if SUNSET - 1.0 <= now < SUNSET + 1.4:
        return 2
    return 1 if SUNRISE <= now < SUNSET else 3


def day_angle(hour):
    return (hour - 12) * math.pi / 12


# ---- 心拍数、歩数、日付、電池、天気 ----


def data_icon(item):
    name = {"heart": "Heart", "steps": "Steps", "battery": "Battery", "date": WEEKDAY}[item]
    return picture(ROOT / f"common/resources/data/Data{name}.png")


def data_text(canvas, x, y, text, color, anchor):
    font = ImageFont.truetype(FONT, 22 * 4)
    canvas.draw(lambda d, k: d.text((x * k, y * k), text, font=font, fill=255, anchor=anchor), color)


def data_below(canvas, item, x, y, color, text_color=WHITE):
    icon = data_icon(item)
    canvas.put(icon, x - icon.width // 2, y - 25, color)
    data_text(canvas, x, y + 12, VALUES[item], text_color, "mm")


def data_row(canvas, parts, x, y):
    """parts を横に並べ、全体の中心を x に置く。(画像か文字, 前の空き, 色) の並び。"""
    font = ImageFont.truetype(FONT, 22)
    widths = [round(font.getlength(part)) if isinstance(part, str) else part.width for part, _, _ in parts]
    left = x - (sum(widths) + sum(gap for _, gap, _ in parts)) // 2
    for (part, gap, color), width in zip(parts, widths):
        left += gap
        if isinstance(part, str):
            data_text(canvas, left, y, part, color, "lm")
        else:
            canvas.put(part, left, y - part.height // 2, color)
        left += width


def data_rows(canvas, shown, x, y, distance, color, is_slanted):
    """FaceData の drawUpper と drawLower。天気を出すときは、電池を日付の隣に移す。"""
    battery = [(data_icon("battery"), 0, color), (VALUES["battery"], 5, WHITE)] if "battery" in shown else []
    upper = [(VALUES["date"], 0, WHITE), (data_icon("date"), 5, color)] if "date" in shown else []
    lower = battery
    shift = 0
    if "weather" in shown:
        if battery:
            upper += [(battery[0][0], 12 if upper else 0, color), battery[1]]
        icon, high, low, rain = FORECAST
        folder = ROOT / "common/resources/data"
        low_color = source_number(ROOT / "common/data/Forecast.mc", "LOW_COLOR")
        lower = [(picture(folder / f"Weather{icon}.png"), 0, color), (high, 5, WHITE), (low, 6, low_color),
                 (picture(folder / "WeatherDrop.png"), 10, color), (rain, 4, WHITE)]
        shift = 8 if is_slanted else 0
    data_row(canvas, upper, x, y - distance)
    data_row(canvas, lower, x + shift, y + distance)


# ---- 2段の文字盤 ----


class Face:
    """FaceView と ColorFaceView。違うところは、下の各文字盤が上書きする。"""

    def __init__(self, folder, time, palette, size, weight, shown, shape="Standard", slant=None):
        self.digits = Digits(folder)
        self.source = ROOT / folder / "source/Face.mc"
        self.hour, self.minute = (int(part) for part in time.split(":"))
        self.now = self.hour + self.minute / 60
        self.palette = 0 if palette is None else list(PALETTES).index(palette) + 1
        self.size = SIZES.index(size)
        self.weight = WEIGHTS[weight]
        self.shown = shown
        self.dx = self.dy = 0
        self.canvas = Canvas()
        d = self.digits
        self.shape = SHAPES.index(shape)
        assert self.shape <= d.LAST_SHAPE, f"{folder} に {shape} は無い"
        own = "Slanted" if "SLANT = DigitSettings.SLANTED" in d.text else "Upright"
        assert slant in (None, own) or d.HAS_SLANTS, f"{folder} の傾きは選べない"
        self.slants = 2 if d.HAS_SLANTS else 1
        self.slant = int((slant or own) == "Upright") if d.HAS_SLANTS else 0
        if shape == "Nagare":
            self.slant = 0
        self.is_slanted = shape != "Nagare" and (slant or own) == "Slanted"
        mode = self.slants if shape == "Nagare" else self.slant
        self.layout = mode * 3 + self.size
        self.cells = d.rows("cells")[self.layout]
        self.block = d.rows("block")[self.layout]

    def draw(self):
        self.back()
        self.draw_digits()
        self.canvas.clip = None
        self.front()
        return self.canvas.image

    def back(self):
        pass

    def front(self):
        self.data(CENTER, self.accent())

    def pick(self, colors, original):
        return colors[self.palette - 1] if self.palette else original

    def accent(self, name="ICON_COLOR"):
        return self.pick(self.digits.PALETTE_COLORS, None if self.palette else self.original(name))

    def original(self, name):
        return source_number(self.source, name)

    # 数字

    def draw_digits(self):
        """数字の範囲を1枚の絵に作り、数字のある所だけを写す。"""
        d = self.digits
        x0, y0, width, height = self.block
        digits = Canvas(size=(width, height))
        self.color(digits, -x0, -y0)
        areas = [(area, BLACK) for area in d.rows("outside")[self.layout]]
        if not d.MINUTE_COLORED:
            areas.insert(0, (d.rows("minuteArea")[self.layout], WHITE))
        pen = ImageDraw.Draw(digits.image)
        for area, color in areas:
            pen.polygon(list(zip(area[::2], area[1::2])), fill=rgb(color) + (255,))
        self.plain(digits, -x0, -y0)
        for x, y, w, h in d.rows("blits")[self.layout]:
            self.canvas.clip = (x + self.dx, y + self.dy, w, h)
            self.canvas.put(digits.image, x0 + self.dx, y0 + self.dy)
        self.canvas.clip = None

    def plain(self, canvas, dx=0, dy=0, tint=None, rows=(0, 1)):
        d = self.digits
        width, height = self.cells[:2]
        for row in rows:
            value = self.minute if row else self.hour
            for column, n in enumerate((value // 10, value % 10)):
                x, y = self.cells[2 + (row * 2 + column) * 2:][:2]
                i = (((self.shape * self.slants + self.slant) * 3 + self.size) * 3 + self.weight[row]) * 7
                left = n % d.PLATES * width
                canvas.put(d.image("digit", i + n // d.PLATES).crop((left, 0, left + width, height)),
                           x + dx, y + dy, tint)

    # 色の画像

    def color_variant(self):
        return 0

    def palette_variant(self):
        return 0

    def color(self, canvas, dx, dy):
        d = self.digits
        variant = (d.OWN_COLORS + (self.palette - 1) * d.PALETTE_VARIANTS + self.palette_variant()
                   if self.palette else self.color_variant())
        x, y, count = d.COLOR_AT[self.size]
        for i in range(count):
            canvas.put(d.image("color", self.size * d.COLORS + variant),
                       x + dx + i * d.STRIP, y + dy - i * d.STRIP_LEAN)

    def over(self, canvas, dx, dy, function, places, variant=0, variants=1, tint=None):
        """色に重ねる絵。"""
        x, y = places[self.size]
        canvas.put(self.digits.image(function, self.size * variants + variant), x + dx, y + dy, tint)

    def ring(self):
        for i, (x, y) in enumerate(self.digits.RING_AT):
            self.canvas.put(self.digits.image("ring", i), x, y)

    # 値

    def data(self, side_y, color):
        for item, x in (("heart", 46), ("steps", 344)):
            if item in self.shown:
                data_below(self.canvas, item, x, side_y, color)
        self.date_and_battery(color)

    def date_and_battery(self, color):
        data_rows(self.canvas, self.shown, CENTER + self.dx, CENTER + self.dy,
                  self.digits.DATA_DISTANCES[self.layout], color, self.is_slanted)


class Heartbeat(Face):
    def back(self):
        side = -1 if 0 < self.minute < 30 else 1
        angle = math.radians(self.minute * 6)
        self.dx = round(-12 * math.sin(angle) - side * 10)
        self.dy = round(12 * math.cos(angle))
        self.data_x = CENTER + self.dx + side * 127
        self.ring()
        d = self.digits
        for i, color in enumerate(d.WAVE_COLORS[self.palette]):
            k = self.minute * 3 + i
            at = d.WAVE_AT[k * 6:k * 6 + 6]
            self.canvas.put(d.image("wave", k), int(at[:3]), int(at[3:]), color)

    def front(self):
        both = "heart" in self.shown and "steps" in self.shown
        for item, dy in (("heart", -28), ("steps", 30)):
            if item in self.shown:
                data_below(self.canvas, item, self.data_x, CENTER + self.dy + (dy if both else 0),
                           self.accent())
        self.date_and_battery(self.accent())


class Afterglow(Face):
    def back(self):
        for i, (x, y) in enumerate(self.digits.SECTOR_AT):
            filled = min(max(self.minute - i * 5, 0), 5)
            self.canvas.put(self.digits.image("sector", self.palette * 12 + i), x, y)
            if filled < 5:
                self.canvas.put(self.digits.image("track", i * 5 + filled), x, y)

    def color(self, canvas, dx, dy):
        super().color(canvas, dx, dy)
        self.over(canvas, dx, dy, "cuts", self.digits.CUTS_AT)


class Luminous(Face):
    def back(self):
        self.ring()
        self.canvas.put(self.digits.image("beam", self.minute), *self.digits.BEAM_AT[self.minute],
                        self.pick(self.digits.PALETTE_LIGHTS, self.original("BEAM_COLOR")))

    def color(self, canvas, dx, dy):
        d = self.digits
        angle = math.radians(self.minute * 6)
        radius = self.original("LIGHT_RADIUS")
        x = round(CENTER + radius * math.sin(angle)) - d.GLOW_CENTER[0]
        y = round(CENTER - radius * math.cos(angle)) - d.GLOW_CENTER[1]
        for row in range(d.GLOW_ROWS):
            for column in range(d.GLOW_COLUMNS):
                i = (self.palette * d.GLOW_ROWS + row) * d.GLOW_COLUMNS + column
                canvas.put(d.image("glow", i), x + dx + column * d.GLOW_TILE[0],
                           y + dy + row * d.GLOW_TILE[1])


class Contour(Face):
    def color(self, canvas, dx, dy):
        super().color(canvas, dx, dy)
        x, y = self.digits.TERRAIN_AT
        canvas.put(self.digits.image("terrain", self.hour), x + dx, y + dy)


class Ridgeline(Face):
    def front(self):
        d = self.digits
        parts = (self.hour, self.minute, self.hour // 10 * 6 + self.minute // 10,
                 self.hour % 10 * 10 + self.minute % 10)
        for start, part in zip(d.ECHO_START, parts):
            i = self.size * d.ECHO_SET + start + part
            x, y = int(d.ECHO_AT[i * 6:i * 6 + 3]), int(d.ECHO_AT[i * 6 + 3:i * 6 + 6])
            self.canvas.put(d.image("echo", i), x, y, self.accent("LINE_COLOR"))
        # 時計では値の下の線を隠すが、ここでは省いてある。値を見せるときは足す
        assert not self.shown


class Horizon(Face):
    def thin(self):
        return int(self.weight[0] != 2)

    def color_variant(self):
        return sky_at(self.now) * 2 + self.thin()

    def palette_variant(self):
        return self.thin()

    def color(self, canvas, dx, dy):
        super().color(canvas, dx, dy)
        self.over(canvas, dx, dy, "ground", self.digits.GROUND_AT, self.thin(), 2)

    def front(self):
        d, sky = self.digits, sky_at(self.now)
        level = d.LEVELS[self.size][self.thin()]
        line = self.pick(d.PALETTE_LINES, self.original("LINE_COLORS")[sky])
        for i in (self.size * 2, self.size * 2 + 1):
            self.canvas.put(d.image("edge", i), d.EDGE_AT[i][0], d.EDGE_AT[i][1] + level, line)
        self.data(level + 65, self.pick(d.PALETTE_COLORS, SKY_COLORS[sky]))


class Summit(Face):
    def color_variant(self):
        return sky_at(self.now)

    def color(self, canvas, dx, dy):
        super().color(canvas, dx, dy)
        d = self.digits
        i = len(SKY_COLORS) + self.palette - 1 if self.palette else sky_at(self.now)
        self.over(canvas, dx, dy, "hills", d.HILLS_AT, 0, 2, d.HILL_COLORS[i])
        self.over(canvas, dx, dy, "hills", d.HILLS_AT, 1, 2)

    def front(self):
        self.data(CENTER, self.pick(self.digits.PALETTE_COLORS, SKY_COLORS[sky_at(self.now)]))


class Solstice(Face):
    def draw(self):
        """昼と夜を、それぞれ全体に描いてから、線で切り替える。"""
        color = self.accent("DAY_COLOR")
        night, day = Canvas(), Canvas(color)
        self.plain(night)
        self.plain(day, tint=BLACK)
        for canvas, icon, text in ((night, color, WHITE), (day, BLACK, BLACK)):
            for item, x, y in (("heart", 47, 238), ("steps", 342, 238), ("date", 47, 179),
                               ("battery", 342, 179)):
                if item in self.shown:
                    data_below(canvas, item, x, y, icon, text)
        points = [(CENTER + CENTER * math.sin(day_angle(at)), CENTER - CENTER * math.cos(day_angle(at)))
                  for at in (SUNRISE, SUNSET)]
        (x0, y0), (x1, y1) = points
        slope = (y1 - y0) / (x1 - x0)
        above = Canvas()
        above.polygon([(0, 0), (SCREEN, 0), (SCREEN, y0 + slope * (SCREEN - x0)),
                       (0, y0 - slope * x0)], WHITE)
        night.image.paste(day.image, (0, 0), above.image.convert("L"))
        angle = day_angle(self.now)
        night.circle(CENTER + 183 * math.sin(angle), CENTER - 183 * math.cos(angle), 8,
                     BLACK if SUNRISE <= self.now <= SUNSET else WHITE)
        return night.image


class Pulse(Face):
    LAYERS = 5

    def back(self):
        angle = math.radians(self.minute * 6)
        shift = self.original("SHIFT")
        self.dx, self.dy = round(-shift * math.sin(angle)), round(shift * math.cos(angle))
        self.ring()
        d = self.digits
        for layer in range(self.LAYERS) if self.palette else (0, self.LAYERS - 1):
            k = self.minute * self.LAYERS + layer
            self.canvas.put(d.image("wave", k), int(d.WAVE_AT[k * 6:k * 6 + 3]), int(d.WAVE_AT[k * 6 + 3:k * 6 + 6]),
                            d.WAVE_COLORS[self.palette][layer])

    def draw_digits(self):
        self.plain(self.canvas, self.dx, self.dy)

    def front(self):
        # 日付だけを、波の反対側に置く。ほかの値を見せるときは足す
        assert set(self.shown) <= {"date"}
        if self.shown:
            side = -1 if 0 < self.minute < 30 else 1
            data_below(self.canvas, "date", CENTER + side * 146, CENTER, self.accent())


class Isoline(Face):
    def unpack(self, digit, line):
        """Isolines.unpack と同じ。線の近い側と遠い側の多角形。"""
        codes = list(line.encode())
        solid = codes[0] == ord("!")
        codes = codes[1:] if solid else codes
        left, top = (v - 128 for v in self.cells[2 + 2 * digit:4 + 2 * digit])
        near, far = [], []
        for i in range(0, len(codes), 4):
            value = 0
            for code in codes[i:i + 4]:
                value = value * 90 + code - 35
            x, y = left + value // 101250, top + value // 225 % 450
            near.append((x, y))
            far.append((x + value // 15 % 15 - 7, y + value % 15 - 7))
        return (near,) if solid else (near, far)

    def back(self):
        names = re.findall(r"Rez\.Strings\.(\w+)", self.digits.body("isolines"))
        colors = self.digits.LINE_COLORS[self.palette]
        packed = {text.get("id"): text.text for text in ElementTree.parse(self.digits.folder / "digits/data.xml").iter("string")}
        lines = []
        for k, value in enumerate((self.hour // 10, self.hour % 10, self.minute // 10, self.minute % 10)):
            i = (((self.shape * 2 + self.slant) * 3 + self.size) * 3 + self.weight[k // 2]) * 2 + value // 5
            five = packed[names[i]].replace("\\\\", "\\")
            lengths = [int(five[at:at + 4]) for at in range(0, 20, 4)]
            start = 20 + sum(lengths[:value % 5])
            lines.append(five[start:start + lengths[value % 5] - 1].split("~"))
        for level in reversed(range(len(colors))):
            sides = [self.unpack(k, line[level]) for k, line in enumerate(lines)]
            for side, color in ((1, colors[level]), (0, BLACK)):
                for polygons in sides:
                    self.canvas.polygon(polygons[side], color)
        for k, line in enumerate(lines):
            for hole in line[len(colors):]:
                for polygon, paint in zip(self.unpack(k, hole[1:]), (colors[int(hole[0])], BLACK)):
                    self.canvas.polygon(polygon, paint)

    def draw_digits(self):
        self.plain(self.canvas)

    def front(self):
        # 日付の下の線を隠す。ほかの値を見せるときは足す
        assert set(self.shown) <= {"date"}
        if self.shown:
            y = CENTER - self.digits.DATA_DISTANCES[self.layout]
            self.canvas.draw(lambda d, k: d.rounded_rectangle(
                [(CENTER - 44) * k, (y - 15) * k, (CENTER + 44) * k, (y + 15) * k], 6 * k, fill=255), BLACK)
        super().front()


class Stride(Face):
    STREAKS = (0.78, 0.35, 0.3, 0.6, 0.85, 0.7, 0.64)  # 見本の値。上の筋から順
    BODY = "64"

    def streak(self, right, middle, thick, length, color):
        top = middle - thick // 2
        self.canvas.polygon([(right - length, top), (right, top), (right - self.original("SLANT") * thick, top + thick),
                             (right - length, top + thick)], color)

    def back(self):
        d = self.digits
        scale = d.SCALES[self.size]
        slant, full = self.original("SLANT"), self.original("LENGTH") * scale
        darkest = self.original("DARKEST")
        for i, value in enumerate(self.STREAKS):
            middle = 66 + 18.6 * i
            y = round(CENTER + (middle - CENTER) * scale)
            edge = CENTER + (124 - slant * (middle - 125) - CENTER) * scale
            right = edge - self.original("START") * scale
            thick = round((4 + 0.75 * i) * scale)
            self.streak(right, y, thick, full, self.original("TRACK_COLOR"))
            k = darkest + (1 - darkest) * value
            r, g, b = (round(v * k) for v in rgb(self.accent("COLOR")))
            self.streak(right, y, thick, full * value, r << 16 | g << 8 | b)
            icon = d.image("streakIcon", self.size * len(self.STREAKS) + i)
            self.canvas.put(icon, round(edge - self.original("ICON_DISTANCE") * scale) - icon.width // 2,
                            y - icon.height // 2)

    def draw_digits(self):
        kind = {"Standard": 0, "Nagare": 2}.get(SHAPES[self.shape], 1)
        shifts = self.digits.ROW_SHIFTS[kind * 3 + self.size]
        for row, color in enumerate((self.accent("COLOR"), WHITE)):
            self.plain(self.canvas, shifts[row], 0, color, (row,))

    def front(self):
        # 分の右はボディバッテリー。心拍数か歩数を見せるときは足す
        assert set(self.shown) <= {"date", "battery"}
        x, y = self.original("SIDE_X"), self.original("SIDE_Y")
        for dy, size, text, color in ((-28, 19, "BODY", 0x8D9190), (-3, 34, self.BODY, WHITE),
                                      (22, 19, "BATTERY", 0x8D9190)):
            font = ImageFont.truetype(FONT, size * 4)
            self.canvas.draw(lambda d, k: d.text((x * k, (y + dy) * k), text, font=font, fill=255, anchor="mm"), color)
        self.date_and_battery(self.accent("COLOR"))


# ---- デイブレイク ----


class Day:
    """DayView。"""

    WIDTHS, HEIGHTS, GAPS = (68, 84, 96), (81, 100, 114), (6, 8, 8)
    SKY_HEIGHTS = (89, 110, 125)
    HEART_X, STEPS_X = (63, 63, 56), (328, 328, 336)
    DISTANCES, BRUSH_DISTANCES = (130, 140, 148), (130, 140, 152)

    def __init__(self, folder, time, palette, size, weight, shown, shape="Standard", slant="Slanted"):
        self.digits = Digits(folder)
        self.hour, self.minute = (int(part) for part in time.split(":"))
        self.now = self.hour + self.minute / 60
        self.size, self.weight, self.shown = SIZES.index(size), WEIGHTS[weight], shown
        self.shape, self.slant = shape, slant
        self.skew = 0.21256 if slant == "Slanted" else 0.0
        self.brush = shape == "Nagare"
        self.sky = sky_at(self.now) if palette is None else 4 + list(PALETTES).index(palette)
        self.color = SKY_COLORS[self.sky] if palette is None else self.digits.PALETTE_COLORS[self.sky - 4]
        self.canvas = Canvas()

    def cell(self, row, column):
        """1文字の左、上、幅、高さ。"""
        i = self.size
        if self.brush:
            at = self.digits.BRUSH[i]
            return (*at[2 + (row * 2 + column) * 2:][:2], *at[:2])
        half = self.GAPS[i] // 2
        left = CENTER + half if column else CENTER - half - self.WIDTHS[i]
        top = CENTER + half if row else CENTER - half - self.HEIGHTS[i]
        return (left - PAD, round(top - (left + self.WIDTHS[i] - CENTER) * self.skew) - PAD,
                self.WIDTHS[i] + 2 * PAD,
                self.HEIGHTS[i] + math.ceil(self.WIDTHS[i] * self.skew) + 2 * PAD)

    def digit(self, row, column):
        value = (self.minute if row else self.hour) // (1 if column else 10) % 10
        kind = "Ink" if self.brush else "Plate"
        image = self.digits.load(f"{self.shape}{self.slant}{SIZES[self.size]}"
                                 f"{WEIGHT_NAMES[self.weight[row]]}{kind}{value // 2 * 2}")
        width = self.cell(row, column)[2]
        return image.crop((value % 2 * width, 0, (value % 2 + 1) * width, image.height))

    def ring(self):
        borders = [round(CENTER - math.cos(day_angle((math.ceil(at * 4) - 0.5) / 4)) * 185)
                   for at in (SUNRISE, SUNSET)]
        for side, border in enumerate(borders):
            for i, band in enumerate(self.digits.RING_BANDS):
                for night, clip in ((0, (0, 0, SCREEN, border)),
                                    (1, (0, border, SCREEN, SCREEN - border))):
                    self.canvas.clip = clip
                    self.canvas.put(self.digits.load(self.digits.RINGS[side * 2 + night][i]),
                                    band[2 + side], band[0])
        self.canvas.clip = None

    def brush_hour(self):
        """白い字に、画面の中央までのグラデーションを付ける。"""
        top = self.cell(0, 1)[1]
        stops = [rgb(color) for color in self.digits.SKY_STOPS[self.sky]]
        for column in range(2):
            x, y, width, height = self.cell(0, column)
            tint = Image.new("RGBA", (width, height))
            for row in range(height):
                t = min((y + row - top) / (CENTER - top) * 2, 2)
                i = int(t >= 1)
                color = tuple(round(a + (b - a) * (t - i)) for a, b in zip(stops[i], stops[i + 1]))
                tint.paste(color + (255,), (0, row, width, row + 1))
            self.canvas.put(ImageChops.multiply(self.digit(0, column).crop((0, 0, width, height)),
                                                tint), x, y)

    def draw(self):
        canvas = self.canvas
        self.ring()
        if self.brush:
            self.brush_hour()
            for column in range(2):
                canvas.put(self.digit(1, column), *self.cell(1, column)[:2])
        else:
            sky = self.digits.load(self.digits.SKIES[self.size][self.sky])
            for column in range(2):
                x, y, width, height = canvas.clip = self.cell(0, column)
                canvas.put(sky, x, CENTER - self.SKY_HEIGHTS[self.size] - 20)
                canvas.put(self.digit(0, column), x, y)
            strips = 5 if self.skew else 1
            for column in range(2):
                x, y, width, height = self.cell(1, column)
                for i in range(strips):
                    left, right = width * i // strips, width * (i + 1) // strips
                    skip = math.floor((width - right) * self.skew)
                    canvas.clip = (x + left, y + skip, right - left, height - skip)
                    canvas.put(Image.new("RGBA", (width, height), "white"), x, y)
                    canvas.put(self.digit(1, column), x, y)
            canvas.clip = None
        angle = day_angle(self.now)
        canvas.circle(CENTER + math.sin(angle) * 183, CENTER - math.cos(angle) * 183, 7, WHITE)
        for item, x in (("heart", self.HEART_X), ("steps", self.STEPS_X)):
            if item in self.shown:
                data_below(canvas, item, x[self.size], CENTER, self.color)
        distance = (self.BRUSH_DISTANCES if self.brush else self.DISTANCES)[self.size]
        data_rows(canvas, self.shown, CENTER, CENTER, distance, self.color, self.skew > 0)
        return canvas.image


class Screenshot:
    """撮ってある画面。今の天気を見せる文字盤は、ここでは描けないので、これを使う。"""

    def __init__(self, folder):
        self.image = picture(ROOT / f"docs/images/faces/{folder}.png")

    def draw(self):
        shown = Image.new("RGBA", self.image.size, rgb(BLACK) + (255,))
        shown.alpha_composite(self.image)
        return shown.resize((SCREEN, SCREEN), Image.LANCZOS)


FACES = {
    "day": Day, "heartbeat": Heartbeat, "afterglow": Afterglow, "luminous": Luminous,
    "contour": Contour, "tracklane": Face, "ridgeline": Ridgeline, "horizon": Horizon,
    "summit": Summit, "solstice": Solstice, "pulse": Pulse, "isoline": Isoline, "stride": Stride,
    "squall": Screenshot, "okta": Screenshot, "celsius": Screenshot,
}


def main():
    pitch = SCREEN + GAP
    row_pitch = round(pitch * math.sqrt(3) / 2)  # 上の段の間に、下の段がはまる高さ
    width = max(len(row) for row in ROWS) * pitch - GAP + 2 * MARGIN
    height = (len(ROWS) - 1) * row_pitch + SCREEN + 2 * MARGIN
    sheet = Image.new("RGB", (width, height), BACKGROUND)

    big = Image.new("L", (SCREEN * 4, SCREEN * 4))
    ImageDraw.Draw(big).ellipse([0, 0, SCREEN * 4 - 1, SCREEN * 4 - 1], fill=255)
    disc = big.resize((SCREEN, SCREEN), Image.LANCZOS)
    rim = big.resize((SCREEN + 6, SCREEN + 6), Image.LANCZOS)

    for r, row in enumerate(ROWS):
        left = (width - (len(row) * pitch - GAP)) // 2
        for c, tile in enumerate(row):
            at = (left + c * pitch, MARGIN + r * row_pitch)
            sheet.paste(RIM, (at[0] - 3, at[1] - 3), rim)
            sheet.paste(FACES[tile[0]](*tile).draw().convert("RGB"), at, disc)

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    sheet.save(OUTPUT, optimize=True)
    print(f"{OUTPUT.relative_to(ROOT)} {sheet.width}x{sheet.height}")


if __name__ == "__main__":
    main()
