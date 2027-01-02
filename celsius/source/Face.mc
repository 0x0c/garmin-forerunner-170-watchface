import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

// セルシウス。時刻と同じくらい大きく、今の気温を見せる
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気予報の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD;
    const DATA = [false, false, false, false, false] as Array<Boolean>;
    const ROOMS = [0, 0, 0, 0] as Array<Number>; // 左、右、上、下に置ける数

    class View extends WeatherFaceView {
        private const BAND = 4; // 気温の色を変える高さの刻み
        private const DIGIT_GAP = 8;
        private const LEAN = 0.21256; // 横に倒した数字の、1画素上がるごとに右へ進む量
        private const ASLEEP_COLOR = 0x9A9A9A;

        private var _highFont as FontType;

        function initialize() {
            _highFont = font(24);
            WeatherFaceView.initialize(21);
            _asleepY = 230;
        }

        protected function paintBack(dc as Dc) as Void {
            if (isShown(NowSettings.CONDITION)) {
                drawCondition(dc, CENTER, 44, WHITE);
            }
            drawColumn(dc, [NowSettings.FEELS, NowSettings.HUMIDITY, NowSettings.RAIN], 27, 196, 37);
            drawColumn(dc, [NowSettings.WIND, NowSettings.PRESSURE, NowSettings.UV], 317, 196, 37);
            drawHighAndLow(dc, 322, _highFont);
            if (isShown(NowSettings.TEMP)) {
                drawTemperature(dc);
            }
        }

        protected function paintDigits() as Void {
        }

        // 時刻の数字は透けた画像なので、前の分のものを消してから描く。ナガレの字は気温と
        // 高さが重なり、時刻だけを消せないので、全部を描き直す
        protected function isBackSame() as Boolean {
            return _shape != DigitSettings.NAGARE && WeatherFaceView.isBackSame();
        }

        protected function drawDigits(dc as Dc) as Void {
            if (_shape != DigitSettings.NAGARE) {
                dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
                dc.fillRectangle(0, 70, 2 * CENTER, 98);
            }
            drawPlain(dc, 0, 0, null);
            drawColon(dc, 0, 0, WHITE);
        }

        protected function drawFront(dc as Dc) as Void {
            drawInFree(dc);
            drawRows(dc, 322, 312, 338);
        }

        protected function drawAsleepMore(dc as Dc, dx as Number, dy as Number) as Void {
            drawColon(dc, dx, dy, ASLEEP_COLOR);
            WeatherFaceView.drawAsleepMore(dc, dx, dy);
        }

        // 傾いた数字では、点も同じだけずらす
        private function drawColon(dc as Dc, dx as Number, dy as Number, color as Number) as Void {
            var spec = Digits.COLONS[_size];
            var lean = _slant == DigitSettings.SLANTED || _shape == DigitSettings.NAGARE ? LEAN : 0;
            var shift = Math.round((spec[1] - spec[0]) / 2.0 * lean).toNumber();
            dc.setColor(color, Graphics.COLOR_TRANSPARENT);
            dc.setPenWidth(1);
            for (var i = 0; i < 2; i++) {
                var x = CENTER - spec[2] / 2 + dx + (i == 0 ? shift : -shift);
                if (_asleep && color == ASLEEP_COLOR) {
                    dc.drawRectangle(x, spec[i] + dy, spec[2], spec[3]);
                } else {
                    dc.fillRectangle(x, spec[i] + dy, spec[2], spec[3]);
                }
            }
        }

        // ---- 気温 ----

        // 幅が左右の値に届かないよう、3文字になるときは小さい数字を使う
        private function tempSize(text as String, isNegative as Boolean) as Number {
            if (text.length() > 2) {
                return DigitSettings.SMALL;
            }
            return isNegative && text.length() == 2 && _size == DigitSettings.LARGE ? DigitSettings.MEDIUM : _size;
        }

        private function drawTemperature(dc as Dc) as Void {
            var middle = Digits.TEMP_MIDDLES[_size];
            var degrees = _now.shownDegrees(_now.temp);
            if (degrees == null) {
                dc.setColor(TempColor.UNKNOWN, Graphics.COLOR_TRANSPARENT);
                dc.fillRectangle(140, middle - 7, 46, 14);
                dc.fillRectangle(204, middle - 7, 46, 14);
                return;
            }
            var isNegative = degrees < 0;
            var text = degrees.abs().toString();
            var size = tempSize(text, isNegative);
            var mode = _layout / 3;
            var cell = Digits.TEMP_CELLS[mode * 3 + size];
            var width = cell[4];
            var height = cell[5];
            var step = width + DIGIT_GAP;
            var whole = text.length() * step - DIGIT_GAP;
            var isBrush = _shape == DigitSettings.NAGARE;
            var isLeaning = _slant == DigitSettings.SLANTED || isBrush;
            // 度の丸が右の風の矢印に触れないよう、幅を取る字は左へ寄せる
            var x = CENTER - whole / 2 + (isNegative ? 8 : -4) - (isBrush ? 11 : isLeaning ? 9 : 0)
                - (text.length() > 2 ? 5 : 0);
            var top = middle - height / 2;
            var colors = gradientColors();

            // ナガレは傾き0の所にだけ入っている
            var slant = isBrush ? 0 : _slant;
            var first = (((_shape * 2 + slant) * 3 + size) * 3 + weightOf(HOUR)) * 2;
            for (var i = 0; i < text.length(); i++) {
                var digit = (text.substring(i, i + 1) as String).toNumber() as Number;
                var image = WatchUi.loadResource(Digits.tempDigit(first + digit / 5)) as BitmapType;
                drawBanded(dc, image, x + i * step + cell[2], top + cell[3], cell[0], cell[1], digit % 5 * cell[0],
                           colors, top, height);
            }
            var shift = isLeaning ? (height / 2 * LEAN).toNumber() : 0;
            var right = x + whole + shift;
            dc.setColor(Sun.mix(colors, 0.1), Graphics.COLOR_TRANSPARENT);
            dc.setPenWidth(5);
            dc.drawCircle(right + (isBrush ? 21 : 15), top + 11, 7); // ナガレの字は、幅より右へはみ出す
            if (isNegative) {
                dc.setColor(Sun.mix(colors, 0.5), Graphics.COLOR_TRANSPARENT);
                dc.fillRectangle(x - 28, middle - 7, 22, 14);
            }
        }

        // 白い数字を細い帯に分けて、上から順に色を付ける
        private function drawBanded(dc as Dc, image as BitmapType, x as Number, y as Number, width as Number,
                                    rows as Number, offset as Number, colors as Array<Number>, top as Number,
                                    height as Number) as Void {
            for (var at = 0; at < rows; at += BAND) {
                dc.setClip(x, y + at, width, BAND);
                dc.drawBitmap2(x - offset, y, image,
                               {:tintColor => Sun.mix(colors, (y + at + BAND / 2.0 - top) / height)});
            }
            dc.clearClip();
        }
    }
}
