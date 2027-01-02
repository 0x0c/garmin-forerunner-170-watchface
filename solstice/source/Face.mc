import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

// ソルスティス。日の出と日の入りを結ぶ線より上が昼。線をまたぐ数字と値は、色が入れ替わる
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD;
    const DATA = [true, true, false, false, false] as Array<Boolean>;
    const ROOMS = [2, 2, 0, 0] as Array<Number>; // 左、右、上、下に置ける数

    class View extends FaceView {
        private const DAY_COLOR = 0xFFB000;
        private const LEFT_X = 47;
        private const RIGHT_X = 342;
        private const DATA_Y = 238;
        private const UPPER_Y = 179; // 上の段の高さ
        private const WEATHER_Y = 120;
        private const TEMPERATURE_X = 50;
        private const RAIN_X = 340;
        private const RAIN = 100; // 降水確率。天気は2つに分けて置くので、項目の番号とは別にする
        private const DATA_HALF = 32; // 値の幅の半分
        private const STRIP = 8; // 線をまたぐ値を塗り分ける、縦の帯の幅

        private var _sun as [Float, Float] = [Sun.DEFAULT_RISE, Sun.DEFAULT_SET];
        private var _leftY as Float = 0.0; // 昼と夜を分ける線の、画面の左端と右端での高さ
        private var _rightY as Float = 0.0;
        private var _isDay as Boolean = true;
        private var _dotX as Number = 0;
        private var _dotY as Number = 0;

        function initialize() {
            FaceView.initialize();
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            if (newHour) {
                _sun = Sun.times();
                placeLine();
            }
            var now = (hour + minute / 60.0).toFloat();
            _isDay = now >= _sun[0] && now <= _sun[1];
            var angle = angleOf(now);
            _dotX = Math.round(CENTER + 183 * Math.sin(angle)).toNumber();
            _dotY = Math.round(CENTER - 183 * Math.cos(angle)).toNumber();
        }

        // 外周を一日とし、正午を真上に置く。日の出と日の入りの点を通る線を求める
        private function placeLine() as Void {
            var rise = angleOf(_sun[0]);
            var set = angleOf(_sun[1]);
            var x0 = CENTER + CENTER * Math.sin(rise);
            var y0 = CENTER - CENTER * Math.cos(rise);
            var x1 = CENTER + CENTER * Math.sin(set);
            var y1 = CENTER - CENTER * Math.cos(set);
            var slope = (y1 - y0) / (x1 - x0);
            _leftY = (y0 - slope * x0).toFloat();
            _rightY = (y0 + slope * (2 * CENTER - x0)).toFloat();
        }

        private function lineY(x as Number) as Float {
            return _leftY + (_rightY - _leftY) * x / (2 * CENTER);
        }

        private function angleOf(hour as Float) as Float {
            return ((hour - 12) * Math.PI / 12).toFloat();
        }

        // 黒地に白い数字の絵に、昼の色に黒い数字の絵を、線より上だけ重ねる
        protected function paintDigits() as Void {
            var left = _block[0];
            var top = _block[1];
            if (_digits == null) {
                _digits = newBlock();
            }
            var canvas = _digits as BufferedBitmap;
            var dc = canvas.getDc();
            dc.setAntiAlias(false);
            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
            dc.clear();
            drawPlain(dc, -left, -top, null);

            var day = newBlock();
            var dayDc = day.getDc();
            dayDc.setColor(accent(DAY_COLOR), accent(DAY_COLOR));
            dayDc.clear();
            drawPlain(dayDc, -left, -top, Graphics.COLOR_BLACK);

            var right = canvas.getWidth();
            var texture = new Graphics.BitmapTexture({:bitmap => day, :offsetX => 0, :offsetY => 0});
            dc.setAntiAlias(true);
            dc.setFill(texture);
            dc.fillPolygon([[0, 0], [right, 0], [right, lineY(left + right) - top],
                            [0, lineY(left) - top]]);
        }

        protected function drawBack(dc as Dc) as Void {
            dc.setAntiAlias(true);
            dc.setColor(accent(DAY_COLOR), Graphics.COLOR_TRANSPARENT);
            dc.fillPolygon([[0, 0], [2 * CENTER, 0], [2 * CENTER, _rightY], [0, _leftY]]);
        }

        protected function drawOver(dc as Dc) as Void {
            dc.setAntiAlias(true);
            dc.setColor(_isDay ? Graphics.COLOR_BLACK : Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
            dc.fillCircle(_dotX, _dotY, 8);
        }

        protected function drawFront(dc as Dc) as Void {
            // 数字が画面の上下まで届くので、全部を左右に置く
            drawSide(dc, DataSettings.LEFT, LEFT_X);
            drawSide(dc, DataSettings.RIGHT, RIGHT_X);
            drawSplit(dc, DataSettings.WEATHER, TEMPERATURE_X, WEATHER_Y);
            drawSplit(dc, RAIN, RAIN_X, WEATHER_Y);
        }

        // 左か右の項目。2つなら、1つめを下、2つめを上に置く。1つのときは、日付と電池だけを上に置く
        private function drawSide(dc as Dc, place as Number, x as Number) as Void {
            var items = _data.itemsAt(place);
            Preview.setFrame(place, x, (UPPER_Y + DATA_Y) / 2, 68, 120);
            for (var i = 0; i < items.size(); i++) {
                var isUpper = items.size() == 1 ? items[i] >= DataSettings.DATE : i == 1;
                drawSplit(dc, items[i], x, isUpper ? UPPER_Y : DATA_Y);
            }
        }

        // 値も、線より上は黒、下は昼の色と白にする。線をまたぐときは、細い帯に分けて両方で描く
        private function drawSplit(dc as Dc, item as Number, x as Number, middle as Number) as Void {
            if (!_data.isShown(item == RAIN ? DataSettings.WEATHER : item)) {
                return;
            }
            var top = middle - 26;
            var bottom = middle + 28;
            var y = lineY(x);
            if (y <= top - 4) {
                drawItem(dc, item, x, middle, false);
                return;
            }
            if (y >= bottom + 4) {
                drawItem(dc, item, x, middle, true);
                return;
            }
            for (var left = x - DATA_HALF; left < x + DATA_HALF; left += STRIP) {
                var border = Math.round(lineY(left + STRIP / 2)).toNumber();
                border = border < top ? top : border > bottom ? bottom : border;
                if (border > top) {
                    dc.setClip(left, top, STRIP, border - top);
                    drawItem(dc, item, x, middle, true);
                }
                if (border < bottom) {
                    dc.setClip(left, border, STRIP, bottom - border);
                    drawItem(dc, item, x, middle, false);
                }
            }
            dc.clearClip();
        }

        private function drawItem(dc as Dc, item as Number, x as Number, y as Number,
                                  inDay as Boolean) as Void {
            var color = inDay ? Graphics.COLOR_BLACK : accent(DAY_COLOR);
            var textColor = inDay ? Graphics.COLOR_BLACK : Graphics.COLOR_WHITE;
            if (item == DataSettings.WEATHER) {
                _data.drawTemperatures(dc, x, y, color, textColor, inDay ? textColor : 0xB4B8BF);
            } else if (item == RAIN) {
                _data.drawRain(dc, x, y, color, textColor);
            } else {
                _data.draw(dc, item, x, y, color, textColor);
            }
        }
    }
}
