import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

// ストライド。横に倒した数字の左に、1本ごとに違う値を示すアイコンと筋が並ぶ
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD;
    const DATA = [false, false, true, false, false] as Array<Boolean>;
    const ROOMS = [0, 2, 2, 2] as Array<Number>; // 左、右、上、下に置ける数

    class View extends FaceView {
        private const COLOR = 0xC8F31D;
        private const TRACK_COLOR = 0x1C1D1A;
        private const NONE_COLOR = 0x8D9190; // 値がわからないとき
        private const DARKEST = 0.45; // 値が0のときの、筋の明るさ

        // 寸法は、大きさが「大」のときのもの。画面の中央を軸に縮める
        private const SLANT = 0.2126; // 数字の倒れ方。1画素下がると左へ進む量
        private const LENGTH = 59.8; // いっぱいに伸びた筋の長さ
        private const SHORTEST = 6;
        private const ICON_DISTANCE = 6.6; // 数字の側の端から、アイコンの中心まで
        private const START = 18.2; // 同じ端から、筋の始まりまで

        private const SIDE_X = 330; // 分の右に出す値の位置
        private const SIDE_Y = 254;
        private const INTERVAL = 900; // 値を調べ直す間隔(ミリ秒)
        private const LATEST = 120000; // 復帰の1枚めにそのまま使う、前の値の古さの上限(ミリ秒)

        private var _values as Array<Float?> = [];
        private var _body as Number?;
        private var _time as Number?; // 最後に値を調べた時刻
        private var _icons as Array<BitmapType> = [];
        private var _iconSize as Number = -1; // 読んであるアイコンの大きさ
        private var _labelFont as FontType = Graphics.FONT_XTINY;
        private var _valueFont as FontType = Graphics.FONT_TINY;

        function initialize() {
            FaceView.initialize();
            var label = Graphics.getVectorFont({:face => "RobotoCondensedBold", :size => 19});
            var value = Graphics.getVectorFont({:face => "RobotoCondensedBold", :size => 34});
            if (label != null && value != null) {
                _labelFont = label;
                _valueFont = value;
            }
        }

        protected function frameUse() as FrameUse {
            return FROM_SECOND;
        }

        protected function rowShift(row as Number) as Number {
            var kind = _shape == DigitSettings.STANDARD ? 0 : _shape == DigitSettings.NAGARE ? 2 : 1;
            return Digits.ROW_SHIFTS[kind * 3 + _size][row];
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            if (_iconSize != _size) {
                _iconSize = _size;
                _icons = [];
                for (var i = 0; i < Streaks.COUNT; i++) {
                    _icons.add(WatchUi.loadResource(Digits.streakIcon(_size * Streaks.COUNT + i)) as BitmapType);
                }
            }
        }

        // 筋は、値が変わったときだけ描き直す。復帰を待たせないよう、最初の1枚では、新しければ前の値のままにする
        protected function check() as Void {
            var now = System.getTimer();
            var last = _time;
            if (last != null && now >= last && now - last < (_isWaking ? LATEST : INTERVAL)) {
                return;
            }
            _time = now;
            _body = Streaks.bodyBattery();
            var values = Streaks.read(_body);
            if (!isSame(values, _values)) {
                _values = values;
                repaint();
            }
        }

        protected function drawBack(dc as Dc) as Void {
            var scale = Digits.SCALES[_size];
            var color = accent(COLOR);
            dc.setAntiAlias(true);
            for (var i = 0; i < _values.size(); i++) {
                var middle = 66 + 18.6 * i;
                var y = Math.round(CENTER + (middle - CENTER) * scale).toNumber();
                var edge = CENTER + (124 - SLANT * (middle - 125) - CENTER) * scale; // 数字の側の端
                var right = edge - START * scale;
                var thick = Math.round((4 + 0.75 * i) * scale).toNumber();
                var value = _values[i];
                if (value == null) {
                    drawStreak(dc, right, y, thick, SHORTEST, NONE_COLOR);
                } else {
                    drawStreak(dc, right, y, thick, LENGTH * scale, TRACK_COLOR);
                    if (value > 0) {
                        var length = LENGTH * scale * value;
                        drawStreak(dc, right, y, thick, length < SHORTEST ? SHORTEST : length,
                                   dimmed(color, value));
                    }
                }
                var icon = _icons[i];
                var x = Math.round(edge - ICON_DISTANCE * scale).toNumber();
                dc.drawBitmap2(x - icon.getWidth() / 2, y - icon.getHeight() / 2, icon,
                               {:tintColor => value == null ? NONE_COLOR : Graphics.COLOR_WHITE});
            }
        }

        // 右の端は、数字の傾きに合わせて斜めに切る
        private function drawStreak(dc as Dc, right as Float, middle as Number, thick as Number,
                                    length as Numeric, color as Number) as Void {
            var top = middle - thick / 2;
            dc.setColor(color, Graphics.COLOR_TRANSPARENT);
            dc.fillPolygon([[right - length, top], [right, top], [right - SLANT * thick, top + thick],
                            [right - length, top + thick]]);
        }

        // 値が小さいほど暗くし、いっぱいで元の色にする
        private function dimmed(color as Number, value as Float) as Number {
            var k = DARKEST + (1 - DARKEST) * value;
            var red = Math.round((color >> 16 & 0xFF) * k).toNumber();
            var green = Math.round((color >> 8 & 0xFF) * k).toNumber();
            var blue = Math.round((color & 0xFF) * k).toNumber();
            return red << 16 | green << 8 | blue;
        }

        protected function drawDigits(dc as Dc) as Void {
            drawPair(dc, HOUR, _hourPair, 0, 0, accent(COLOR));
            drawPair(dc, MINUTE, _minutePair, 0, 0, null);
        }

        protected function paintDigits() as Void {
        }

        // 分の右はボディバッテリー。心拍数か歩数を出す設定なら、代わりにそれを置く。日付は上、電池は下
        protected function drawFront(dc as Dc) as Void {
            var color = accent(COLOR);
            var white = Graphics.COLOR_WHITE;
            _data.drawSide(dc, DataSettings.RIGHT, SIDE_X, SIDE_Y, SIDE_Y, color, white);
            if (_data.itemsAt(DataSettings.RIGHT).size() == 0) {
                var body = _body;
                drawText(dc, SIDE_Y - 28, _labelFont, "BODY", NONE_COLOR);
                drawText(dc, SIDE_Y - 3, _valueFont, body == null ? "--" : body.toString(), white);
                drawText(dc, SIDE_Y + 22, _labelFont, "BATTERY", NONE_COLOR);
            }
            drawDataRows(dc, color);
        }

        private function drawText(dc as Dc, y as Number, font as FontType, text as String,
                                  color as Number) as Void {
            dc.setColor(color, Graphics.COLOR_TRANSPARENT);
            dc.drawText(SIDE_X, y, font, text,
                        Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER);
        }
    }
}
