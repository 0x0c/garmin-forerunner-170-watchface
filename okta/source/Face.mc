import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;

// オクタ。縁を8つに分けた目盛りが、今の天気の値を1つずつ示す
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気予報の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD_LIGHT;
    const DATA = [false, false, false, false, false] as Array<Boolean>;
    const ROOMS = [0, 0, 0, 0] as Array<Number>; // 左、右、上、下に置ける数

    // 真上から時計回り
    const ORDER = [NowSettings.CONDITION, NowSettings.TEMP, NowSettings.FEELS, NowSettings.UV,
                   NowSettings.PRESSURE, NowSettings.RAIN, NowSettings.HUMIDITY, NowSettings.WIND] as Array<Number>;

    class View extends WeatherFaceView {
        private const TRACK_COLOR = 0x2A2D31;
        private const RADIUS = 186;
        private const LENGTH = 39; // 1つの目盛りの角度
        private const TEXT_RADIUS = 146;

        function initialize() {
            WeatherFaceView.initialize(23);
        }

        protected function paintBack(dc as Dc) as Void {
            for (var i = 0; i < ORDER.size(); i++) {
                var value = ORDER[i];
                var angle = Math.toRadians(i * 45 + 22.5);
                var x = Math.round(CENTER + TEXT_RADIUS * Math.sin(angle)).toNumber();
                var y = Math.round(CENTER - TEXT_RADIUS * Math.cos(angle)).toNumber();
                // 傾いた大きい数字は左下の角が下がるので、その下の値を少し離す
                if (value == NowSettings.PRESSURE && skew() > 0 && _size == DigitSettings.LARGE) {
                    y += 5;
                }
                if (!isShown(value)) {
                    _free.add([x, y]);
                    continue;
                }
                drawGauge(dc, i * 45 + 3, LENGTH, TRACK_COLOR);
                var level = level(value);
                if (level != null && level > 0) {
                    var length = Math.round(LENGTH * (level > 1 ? 1 : level)).toNumber();
                    drawGauge(dc, i * 45 + 3, length < 1 ? 1 : length, valueColor(value));
                }
                if (value == NowSettings.CONDITION) {
                    drawCondition(dc, x, y, WHITE);
                } else {
                    drawGlyph(dc, value, x, y - 12);
                    write(dc, x, y + 12, _valueFont, _now.text(value), WHITE, Graphics.TEXT_JUSTIFY_CENTER);
                }
            }
        }

        // 真上が0度で時計回りの角度startから、lengthだけ
        private function drawGauge(dc as Dc, start as Number, length as Number, color as Number) as Void {
            dc.setColor(color, Graphics.COLOR_TRANSPARENT);
            dc.setPenWidth(10);
            dc.drawArc(CENTER, CENTER, RADIUS, Graphics.ARC_CLOCKWISE, (450 - start) % 360,
                       (450 - start - length) % 360);
        }

        // 目盛りのどこまで塗るか。0から1。1を超えることもある
        private function level(value as Number) as Float? {
            switch (value) {
                case NowSettings.CONDITION: return ratio(_now.cloud, 0, 100);
                case NowSettings.TEMP: return ratio(_now.temp, -20, 40);
                case NowSettings.FEELS: return ratio(_now.feels, -20, 40);
                case NowSettings.UV: return ratio(_now.uv, 0, 11);
                case NowSettings.PRESSURE: return ratio(_now.pressure, 970, 1040);
                case NowSettings.RAIN: return ratio(_now.rain, 0, 100);
                case NowSettings.HUMIDITY: return ratio(_now.humidity, 0, 100);
                default: return ratio(_now.wind, 0, 20);
            }
        }

        private function ratio(value as Float?, from as Number, to as Number) as Float? {
            return value == null ? null : (value - from) / (to - from);
        }

        // 隠した値の場所に、心拍数、歩数、日付、電池の順に置く。場所が足りない分は出さない
        protected function drawFront(dc as Dc) as Void {
            var next = 0;
            for (var i = 0; i < DataSettings.WEATHER && next < _free.size(); i++) {
                if (_data.isShown(i)) {
                    _data.draw(dc, i, _free[next][0], _free[next][1], dataColor(), WHITE);
                    next++;
                }
            }
        }

        protected function drawColor(dc as Dc, dx as Number, dy as Number) as Void {
            var zone = Digits.HOUR_ZONES[_layout];
            fillGradient(dc, 0, _block[2], zone[0] + dy, zone[1] + dy, 30);
        }
    }
}
