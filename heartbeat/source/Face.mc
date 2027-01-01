import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

// ハートビート。分の位置を頂点に、外周の目盛りが波打つ
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.MEDIUM;
    const WEIGHT = DigitSettings.BOLD_LIGHT;
    const DATA = [true, true, false, false, false] as Array<Boolean>;

    class View extends ColorFaceView {
        private const ICON_COLOR = 0xFF6A45;

        private var _ring as Ring?;
        private var _waves as Array<BitmapType> = []; // 重ねる順
        private var _minute as Number = 0;
        private var _dataX as Number = 0;
        private var _side as Number = 1; // 波の反対側。1が右、-1が左
        private var _near as Number = 0; // 分の位置が真上から何分離れているか。0から30

        function initialize() {
            ColorFaceView.initialize();
        }

        function onLayout(dc as Dc) as Void {
            _ring = new Ring();
        }

        // 数字は波から少し離し、心拍数と歩数は波の反対側に置く
        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            var side = minute > 0 && minute < 30 ? -1 : 1;
            _side = side;
            _near = minute < 30 ? minute : 60 - minute;
            var angle = Math.toRadians(minute * 6);
            _dx = Math.round(-12 * Math.sin(angle) - side * 10).toNumber();
            _dy = Math.round(12 * Math.cos(angle)).toNumber();
            _dataX = CENTER + _dx + side * 127;
            _minute = minute;
            _waves = [];
            for (var i = 0; i < 3; i++) {
                _waves.add(WatchUi.loadResource(Digits.wave(minute * 3 + i)) as BitmapType);
            }
            ColorFaceView.onMinute(hour, minute, newHour);
        }

        // 日付と電池、天気の行は幅が広く、波の長い目盛りに当たるので、近い間だけ離す
        protected function upperShift(dc as Dc) as Number {
            if (_near < 3 || _near > 8 || _data.upperWidth(dc) < 100) {
                return 0;
            }
            return _side * ([0, 12, 28] as Array<Number>)[_size];
        }

        protected function lowerShift(dc as Dc) as Number {
            if (_near < 21 || _near > 27 || !_data.isShown(DataSettings.WEATHER)) {
                return 0;
            }
            var isWide = _data.lowerWidth(dc) > 165;
            return _side * (isWide ? [0, 14, 28] as Array<Number> : [0, 0, 16] as Array<Number>)[_size];
        }

        protected function drawBack(dc as Dc) as Void {
            (_ring as Ring).draw(dc);
            for (var i = 0; i < _waves.size(); i++) {
                var at = (_minute * 3 + i) * 6;
                dc.drawBitmap2(place(at), place(at + 3), _waves[i], {:tintColor => Digits.WAVE_COLORS[_palette][i]});
            }
        }

        private function place(at as Number) as Number {
            return (Digits.WAVE_AT.substring(at, at + 3) as String).toNumber() as Number;
        }

        protected function drawFront(dc as Dc) as Void {
            var color = accent(ICON_COLOR);
            // 片方だけのときは、縦の中央に置く
            var both = _data.isShown(DataSettings.HEART) && _data.isShown(DataSettings.STEPS);
            _data.draw(dc, DataSettings.HEART, _dataX, CENTER + _dy - (both ? 28 : 0), color,
                       Graphics.COLOR_WHITE);
            _data.draw(dc, DataSettings.STEPS, _dataX, CENTER + _dy + (both ? 30 : 0), color,
                       Graphics.COLOR_WHITE);
            drawDateAndBattery(dc, color);
        }
    }
}
