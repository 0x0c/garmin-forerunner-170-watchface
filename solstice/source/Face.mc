import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

// ソルスティス。日の出と日の入りを結ぶ線より上が昼。線をまたぐ数字と値は、色が入れ替わる
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD;
    const DATA = [true, true, false, false] as Array<Boolean>;

    class View extends FaceView {
        private const DAY_COLOR = 0xFFB000;
        private const HEART_X = 47;
        private const STEPS_X = 342;
        private const DATA_Y = 238;
        private const UPPER_Y = 179; // 日付と電池の高さ
        private const DATA_HALF = 32; // 値の幅の半分
        private const STRIP = 8; // 線をまたぐ値を塗り分ける、縦の帯の幅

        private var _sun as [Float, Float] = [Sun.DEFAULT_RISE, Sun.DEFAULT_SET];
        private var _canvas as BufferedBitmap?; // 今の分の数字。数字を覆う範囲だけを持つ
        private var _left as Number = 0; // その範囲の左上
        private var _top as Number = 0;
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
            paint();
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

        // 黒地に白い数字の絵に、昼の色に黒い数字の絵を、線より上だけ重ねる。
        // 画面全体の大きさで作ると画像用のメモリを使いすぎるので、数字を覆う範囲だけにする
        private function paint() as Void {
            _canvas = null;
            _left = digitLeft(0) - 1;
            _top = digitTop(HOUR, 0);
            _dx = -_left;
            _dy = -_top;

            var canvas = newBlock();
            var dc = canvas.getDc();
            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
            dc.clear();
            drawPlain(dc);

            var day = newBlock();
            var dayDc = day.getDc();
            dayDc.setColor(accent(DAY_COLOR), accent(DAY_COLOR));
            dayDc.clear();
            _tint = Graphics.COLOR_BLACK;
            drawPlain(dayDc);
            _tint = null;
            _dx = 0;
            _dy = 0;

            var right = canvas.getWidth();
            var texture = new Graphics.BitmapTexture({:bitmap => day, :offsetX => 0, :offsetY => 0});
            dc.setAntiAlias(true);
            dc.setFill(texture);
            dc.fillPolygon([[0, 0], [right, 0], [right, lineY(_left + right) - _top],
                            [0, lineY(_left) - _top]]);
            _canvas = canvas;
        }

        private function newBlock() as BufferedBitmap {
            return Graphics.createBufferedBitmap({
                :width => 2 * (CENTER - _left),
                :height => 2 * (CENTER - _top)
            }).get() as BufferedBitmap;
        }

        protected function drawBack(dc as Dc) as Void {
            dc.setAntiAlias(true);
            dc.setColor(accent(DAY_COLOR), Graphics.COLOR_TRANSPARENT);
            dc.fillPolygon([[0, 0], [2 * CENTER, 0], [2 * CENTER, _rightY], [0, _leftY]]);
        }

        protected function drawDigits(dc as Dc) as Void {
            dc.drawBitmap(_left, _top, _canvas as BufferedBitmap);
        }

        protected function drawFront(dc as Dc) as Void {
            dc.setAntiAlias(true);
            dc.setColor(_isDay ? Graphics.COLOR_BLACK : Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
            dc.fillCircle(_dotX, _dotY, 8);
            // 数字が画面の上下まで届くので、4つとも左右に置く
            drawSplit(dc, DataSettings.HEART, HEART_X, DATA_Y);
            drawSplit(dc, DataSettings.STEPS, STEPS_X, DATA_Y);
            drawSplit(dc, DataSettings.DATE, HEART_X, UPPER_Y);
            drawSplit(dc, DataSettings.BATTERY, STEPS_X, UPPER_Y);
        }

        // 値も、線より上は黒、下は昼の色と白にする。線をまたぐときは、細い帯に分けて両方で描く
        private function drawSplit(dc as Dc, item as Number, x as Number, middle as Number) as Void {
            if (!_data.isShown(item)) {
                return;
            }
            var top = middle - 26;
            var bottom = middle + 28;
            var y = lineY(x);
            if (y <= top - 4) {
                drawSide(dc, item, x, middle, false);
                return;
            }
            if (y >= bottom + 4) {
                drawSide(dc, item, x, middle, true);
                return;
            }
            for (var left = x - DATA_HALF; left < x + DATA_HALF; left += STRIP) {
                var border = Math.round(lineY(left + STRIP / 2)).toNumber();
                border = border < top ? top : border > bottom ? bottom : border;
                if (border > top) {
                    dc.setClip(left, top, STRIP, border - top);
                    drawSide(dc, item, x, middle, true);
                }
                if (border < bottom) {
                    dc.setClip(left, border, STRIP, bottom - border);
                    drawSide(dc, item, x, middle, false);
                }
            }
            dc.clearClip();
        }

        private function drawSide(dc as Dc, item as Number, x as Number, y as Number,
                                  inDay as Boolean) as Void {
            _data.draw(dc, item, x, y, inDay ? Graphics.COLOR_BLACK : accent(DAY_COLOR),
                       inDay ? Graphics.COLOR_BLACK : Graphics.COLOR_WHITE);
        }
    }
}
