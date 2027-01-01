"""README の、時計の色と文字盤を並べた画像 docs/images/watch-colors.png を作る。

    python3 tools/make_watch_colors.py

時計は、製品写真から採った色で描く略図。文字盤は make_variations.py と同じく、時計に載せる画像から作る。
"""
from PIL import Image, ImageDraw, ImageFont

from make_variations import FACES, ROOT
from palettes import PALETTES

OUTPUT = ROOT / "docs/images/watch-colors.png"
FONT = "/System/Library/Fonts/Supplemental/Arial%s.ttf"
BACKGROUND = "#d3d5d8"

# 配色、名前、バンドの裏の色の名前、本体、画面の縁、バンドの裏、売られているモデル
WATCHES = [
    ("Black", "Black", "Amp Yellow", "#393939", "#2b2b2b", "#f5fb76", ""),
    ("Whitestone", "Whitestone", "Cloud Blue", "#e5e8eb", "#838383", "#c9d3d7", ""),
    ("TealGreen", "Teal Green", "Citron", "#326868", "#1a3843", "#ecf1bb", "170 Music only"),
    ("RedPink", "Red Pink", "Mango", "#b96459", "#402430", "#f2b84c", "170 Music only"),
]
TILES = [("heartbeat", "Medium", "Bold hour"), ("afterglow", "Large", "Regular"), ("summit", "Large", "Bold")]


def disc():
    big = Image.new("L", (1560, 1560))
    ImageDraw.Draw(big).ellipse((0, 0, 1559, 1559), fill=255)
    return big.resize((390, 390), Image.LANCZOS)


def face(folder, size, weight, palette):
    return FACES[folder](folder, "10:26", palette, size, weight, ()).draw().convert("RGB")


def watch(palette, body, bezel, band):
    image = Image.new("RGB", (560 * 3, 600 * 3), BACKGROUND)
    pen = ImageDraw.Draw(image)
    pen.rounded_rectangle((450, -180, 1230, 1980), 90, fill=body)
    for y in (18, 44, 540, 566):
        pen.rounded_rectangle((675, y * 3, 1005, y * 3 + 39), 18, fill=band)
    pen.ellipse((195, 255, 1485, 1545), fill=bezel)
    image = image.resize((560, 600), Image.LANCZOS)
    image.paste(face("day", "Medium", "Bold hour", palette), (85, 105), disc())
    return image


def main():
    title, text = ImageFont.truetype(FONT % " Bold", 36), ImageFont.truetype(FONT % "", 25)
    sheet = Image.new("RGB", (2020, len(WATCHES) * 620 + 20), BACKGROUND)
    pen = ImageDraw.Draw(sheet)
    for row, (palette, name, accent, body, bezel, band, note) in enumerate(WATCHES):
        top = row * 620 + 20
        sheet.paste(watch(palette, body, bezel, band), (20, top))
        pen.text((620, top + 36), name, font=title, fill="#111")
        pen.text((620, top + 86), f"with {accent}" + (f"   {note}" if note else ""), font=text, fill="#333")
        for x, label, colors in ((1230, "Watch", (body, band)), (1570, "Digits", PALETTES[palette][0])):
            pen.text((x + 90, top + 75), label, font=text, fill="#333", anchor="rm")
            for i, color in enumerate(colors):
                pen.rectangle((x + 106 + i * 62, top + 48, x + 162 + i * 62, top + 100), fill=color)
        for i, tile in enumerate(TILES):
            sheet.paste(face(*tile, palette), (610 + i * 455, top + 150), disc())
    sheet.resize((1212, sheet.height * 1212 // sheet.width), Image.LANCZOS).save(OUTPUT, optimize=True)
    print(OUTPUT.relative_to(ROOT))


if __name__ == "__main__":
    main()
