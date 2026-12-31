"""グラデーションの配色。全部の文字盤で使う。

並びは common/source/DigitSettings.mc の Palette と同じにする。その先頭の標準は、
文字盤ごとの元の色なので、ここには無い。
値は、グラデーションの上、中、下の色と、アイコンの色。
"""

PALETTES = {
    "Ocean": (("#2f5bea", "#18b6e8", "#a8f5e6"), "#4cc6f0"),
    "Aurora": (("#7a4be8", "#22b8c8", "#8dff9a"), "#4fd6b8"),
    "Forest": (("#0f9d6b", "#5fd35a", "#f0f27a"), "#6fd865"),
    "Flame": (("#e02f2f", "#ff7a1f", "#ffe04a"), "#ff8a33"),
    "Sakura": (("#c04bd8", "#ff7fb2", "#ffe0e6"), "#ff8fbc"),
    "Mono": (("#7d8694", "#c3c9d2", "#ffffff"), "#c3c9d2"),
}
