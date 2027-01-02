import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// サミット。時の数字の中に空と山並みが見える。空の色は日の出と日の入りに合わせて変わる
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD;
    const DATA = [false, false, false, false, false] as Array<Boolean>;
    const ROOMS = [2, 2, 2, 2] as Array<Number>; // 左、右、上、下に置ける数

    class View extends ColorFaceView {
        private var _sun as [Float, Float] = [Sun.DEFAULT_RISE, Sun.DEFAULT_SET];
        private var _sky as Number = 0;

        function initialize() {
            ColorFaceView.initialize();
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            if (newHour) {
                _sun = Sun.times();
            }
            _sky = Sun.sky((hour + minute / 60.0).toFloat(), _sun[0], _sun[1]);
            ColorFaceView.onMinute(hour, minute, newHour);
        }

        protected function colorVariant() as Number {
            return _sky;
        }

        // 山並み全体を空の一番上の色で置き、手前の山を白で薄める
        protected function drawColor(dc as Dc, dx as Number, dy as Number) as Void {
            ColorFaceView.drawColor(dc, dx, dy);
            var color = Digits.HILL_COLORS[_palette == DigitSettings.ORIGINAL ? _sky
                                                                              : Sun.SKY_COLORS.size() + _palette - 1];
            drawOnColor(dc, Digits.hills(_size * 2), Digits.HILLS_AT[_size], dx, dy, color);
            drawOnColor(dc, Digits.hills(_size * 2 + 1), Digits.HILLS_AT[_size], dx, dy, Graphics.COLOR_WHITE);
        }

        protected function drawFront(dc as Dc) as Void {
            drawData(dc, CENTER, CENTER, accent(Sun.SKY_COLORS[_sky]));
        }
    }
}
