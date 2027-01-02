"""グラデーションの配色。全部の文字盤で使う。

並びは common/source/DigitSettings.mc の Palette と同じにする。その先頭の標準は、
文字盤ごとの元の色なので、ここには無い。
値は、グラデーションの上、中、下の色と、アイコンの色。

時計は番号で保存しているので、足すときは必ず最後にする。

ブラックからレッドピンクまでの4つは、Forerunner 170の本体とバンドの色。Garminの製品写真から採った色の色味だけを使い、
鮮やかさと明るさは、元気に見えるところまで上げてある。上が本体、下がバンドの裏の色。
ティールグリーンとレッドピンクは、170 Musicだけにある。
写真: https://res.garmin.com/en_AU/products/010-03920-{00,01,12,13}/v/cf-xl.jpg
"""

PALETTES = {
    "Ocean": (("#2f5bea", "#18b6e8", "#a8f5e6"), "#4cc6f0"),
    "Aurora": (("#7a4be8", "#22b8c8", "#8dff9a"), "#4fd6b8"),
    "Forest": (("#0f9d6b", "#5fd35a", "#f0f27a"), "#6fd865"),
    "Flame": (("#e02f2f", "#ff7a1f", "#ffe04a"), "#ff8a33"),
    "Sakura": (("#c04bd8", "#ff7fb2", "#ffe0e6"), "#ff8fbc"),
    "Mono": (("#7d8694", "#c3c9d2", "#ffffff"), "#c3c9d2"),
    # 写真では #393939 と #f5fb76 (Black / Amp Yellow)。黒は画面の地の色に任せ、数字はバンドの黄色でそろえる
    "Black": (("#8ac400", "#d6f000", "#fbff45"), "#e0f500"),
    # 写真では #e5e8eb と #c9d3d7 (Whitestone / Cloud Blue)。バンドの水色を強めてある。
    # 上ほど暗い前提で描く文字盤があるので、これだけ本体の色を下にする
    "Whitestone": (("#1e9bff", "#7fd4ff", "#ffffff"), "#6cc8ff"),
    # 写真では #326868 と #ecf1bb (Teal Green / Citron)
    "TealGreen": (("#00b8c4", "#2fe6a6", "#eaff4d"), "#22dfae"),
    # 写真では #b96459 と #f2b84c (Red Pink / Mango)
    "RedPink": (("#ff2f6e", "#ff6a4a", "#ffc21f"), "#ff5a72"),
    # デイブレイクの日の出の空(make_digits.py の SKIES の Dawn)を、いつでも選べるようにしたもの
    "Sunrise": (("#5b4be0", "#ff6f7d", "#ffc65c"), "#ff6f7d"),
}
